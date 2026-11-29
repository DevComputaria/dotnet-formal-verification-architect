#!/usr/bin/env python3
"""Triagem textual de arquivos C# e auditoria de artefatos do projeto."""
import argparse
import json
import os
import re
import sys
from pathlib import Path

EXCLUDED = {".git", ".github", ".claude", ".lake", ".vs", "bin", "obj", "node_modules", "packages"}
PATTERNS = {
    "TLA_PLUS_DISTRIBUTED": r"\b(MassTransit|RabbitMQ|Kafka|ServiceBus|Outbox|Saga|Idempotency|RetryPolicy|Polly|RowVersion|HttpClient)\b",
    "COYOTE_CONCURRENCY": r"\b(async\s+Task|Task\.WhenAll|Task\.WhenAny|SemaphoreSlim|Channel|ConcurrentDictionary|Interlocked|CancellationToken|lock|BackgroundService|IHostedService)\b",
    "LEAN4_PURE_CORE": r"\b(readonly\s+record\s+struct|FormalCore|decimal|Fee|Rate|Interest|Ledger|Balance|Settlement|Transition)\b",
    "FSCHECK_PROPERTY": r"\b(JsonSerializer|XmlSerializer|Parse|TryParse|Span|ReadOnlySpan|ToDto|ToDomain|Mapper|Normalize|Validate)\b",
    "IO_SHELL": r"\b(DbContext|SqlConnection|NpgsqlConnection|ControllerBase|DbTransaction|IDbConnection|MapPost|MapGet|HttpClient)\b",
}
ADVICE = {
    "TLA_PLUS_DISTRIBUTED": "TLA+ para entrega, ordem de eventos e recuperação.",
    "COYOTE_CONCURRENCY": "Coyote para os pontos de disputa entre tarefas.",
    "LEAN4_PURE_CORE": "Lean 4 e FsCheck para regras e invariantes.",
    "FSCHECK_PROPERTY": "FsCheck para round-trip, parsing ou transformação.",
}
MARKER = re.compile(r"\[\s*FormalCore(?:Attribute)?\s*\]")
FLOAT = re.compile(r"\b(?:float|double)\b")


def fail(error):
    raise error


def files(root):
    if not root.is_dir():
        raise ValueError(f"Diretório ausente: {root}")
    for parent, dirs, names in os.walk(root, onerror=fail):
        dirs[:] = sorted(set(dirs) - EXCLUDED)
        for name in sorted(names):
            yield Path(parent, name)


def source(path):
    return path.read_text(encoding="utf-8-sig")


def scan(root):
    projects, entries = [], []
    for path in files(root):
        name = path.relative_to(root).as_posix()
        if path.suffix == ".csproj":
            projects.append(name)
        if path.suffix != ".cs":
            continue
        code = source(path)
        hits = {k: sorted(set(re.findall(v, code))) for k, v in PATTERNS.items()}
        hits = {k: v for k, v in hits.items() if v}
        if not hits:
            continue
        mixed = "IO_SHELL" in hits and "LEAN4_PURE_CORE" in hits
        advice = [msg for k, msg in ADVICE.items() if k in hits and
                  not (mixed and k == "LEAN4_PURE_CORE")]
        if mixed:
            advice.insert(0, "Revisar separação entre núcleo puro e I/O.")
        entries.append(dict(file=name, signals=hits, mixed_core_and_io=mixed,
                            forbidden_float_in_formal_core=bool(MARKER.search(code) and FLOAT.search(code)),
                            recommendations=advice))
    summary = dict(total_csproj=len(projects), analyzed_cs_with_signals=len(entries),
                   mixed_core_io_files=sum(e["mixed_core_and_io"] for e in entries),
                   float_violations=sum(e["forbidden_float_in_formal_core"] for e in entries))
    return dict(root=str(root.resolve()), summary=summary, projects=projects, files=entries)


def audit(formal, src):
    errors = []
    for path in files(formal / "lean"):
        if path.suffix == ".lean" and re.search(r"\b(sorry|admit)\b", source(path)):
            errors.append(f"{path}: prova incompleta")
    for path in files(formal / "tla"):
        if path.suffix == ".tla" and not path.with_suffix(".cfg").is_file():
            errors.append(f"{path}: configuração .cfg ausente")
    for path in files(src):
        if path.suffix == ".cs":
            code = source(path)
            if MARKER.search(code) and FLOAT.search(code):
                errors.append(f"{path}: float/double em arquivo com [FormalCore]")
    if errors:
        raise ValueError("\n".join(errors))
    print("Auditoria formal concluída.")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--root", type=Path, default=Path("."))
    parser.add_argument("--format", choices=["json", "markdown"], default="markdown")
    parser.add_argument("--audit", action="store_true")
    parser.add_argument("--formal-root", type=Path, default=Path("formal"))
    parser.add_argument("--source-root", type=Path, default=Path("src"))
    args = parser.parse_args()
    if args.audit:
        audit(args.formal_root, args.source_root)
        return
    report = scan(args.root)
    if args.format == "json":
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return
    print("# Triagem de arquitetura .NET\n")
    for key, count in report["summary"].items():
        print(f"- {key}: {count}")
    for entry in report["files"]:
        print(f"\n## {entry['file']}\n")
        for family, signals in entry["signals"].items():
            print(f"- {family}: {', '.join(signals)}")
        for recommendation in entry["recommendations"]:
            print(f"- {recommendation}")
        if entry["forbidden_float_in_formal_core"]:
            print("- Revisar uso de float/double no núcleo formal.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError) as exc:
        sys.exit(str(exc))
