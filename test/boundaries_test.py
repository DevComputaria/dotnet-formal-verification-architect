"""Regressões da triagem em um projeto sem vocabulário de domínio."""
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

SKILL = Path(__file__).resolve().parents[1] / ".github/skills/dotnet-formal-verification-architect"
SCANNER = SKILL / "scripts/analyze_dotnet_boundaries.py"


class BoundariesTest(unittest.TestCase):
    def test_core_and_effects(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            (root / "Collection.cs").write_text("record Batch(int[] Items);")
            (root / "Reader.cs").write_text(
                "record Reader { int Count { get; set; } void Read() { "
                "Count++; File.ReadAllText(DateTime.UtcNow.ToString()); Random.Shared.Next(); } }"
            )
            report = json.loads(subprocess.check_output(
                [sys.executable, SCANNER, "--root", root, "--format", "json"]))
            pure, mixed = report["files"]
            self.assertFalse(pure["mixed_core_and_effects"])
            self.assertTrue(mixed["mixed_core_and_io"])
            self.assertTrue({"TIME_RANDOM", "IO_SHELL", "MUTABLE_STATE"} <= mixed["signals"].keys())

    def test_marked_file_gate(self):
        with tempfile.TemporaryDirectory() as temp:
            root = Path(temp)
            for directory in ["formal/lean", "formal/tla", "src"]:
                (root / directory).mkdir(parents=True)
            for expression, expected in [("1", 0), ("1.0 + (double)1", 1),
                                         ("File.ReadAllText(path)", 1), ("DateTime.Now", 1)]:
                (root / "src/Core.cs").write_text(
                    "[FormalCore] class Core { object Read() => " + expression + "; }")
                result = subprocess.run([sys.executable, SCANNER, "--audit", "--formal-root",
                                         root / "formal", "--source-root", root / "src"],
                                        capture_output=True)
                self.assertEqual(result.returncode, expected, result.stderr)


if __name__ == "__main__":
    unittest.main()
