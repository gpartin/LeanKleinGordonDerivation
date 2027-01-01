"""Build and kernel-audit the public Klein-Gordon release."""

from __future__ import annotations

import re
import subprocess
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
ALLOWED_AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
AXIOM_REPORT = re.compile(
    r"(?:depends on axioms:\s*\[([^\]]*)\]|does not depend on any axioms)"
)
FORBIDDEN_SOURCE = re.compile(
    r"\b(?:sorry|admit)\b|^\s*(?:axiom|constant)\b", re.MULTILINE
)


def run(*command: str) -> str:
    print("+", " ".join(command), flush=True)
    completed = subprocess.run(
        command,
        cwd=ROOT,
        check=False,
        text=True,
        encoding="utf-8",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
    )
    print(completed.stdout, end="", flush=True)
    completed.check_returncode()
    return completed.stdout


def check_axiom_reports(report: str, expected: int, label: str) -> None:
    matches = AXIOM_REPORT.findall(report)
    if len(matches) != expected:
        raise SystemExit(
            f"{label}: expected {expected} kernel axiom reports, "
            f"found {len(matches)}"
        )
    for raw_names in matches:
        if not raw_names:
            continue
        names = {name.strip() for name in raw_names.split(",") if name.strip()}
        unexpected = names - ALLOWED_AXIOMS
        if unexpected:
            raise SystemExit(
                "Unexpected kernel axiom dependencies: " + ", ".join(sorted(unexpected))
            )


def check_sources() -> None:
    paths = [ROOT / "KleinGordonFormal.lean"]
    paths.extend((ROOT / "KleinGordonFormal").rglob("*.lean"))
    paths.extend((ROOT / "scripts").glob("AuditStage*.lean"))
    for path in paths:
        match = FORBIDDEN_SOURCE.search(path.read_text(encoding="utf-8"))
        if match:
            raise SystemExit(
                f"Forbidden unfinished proof or declaration in {path}: "
                f"{match.group(0)!r}"
            )


def main() -> int:
    check_sources()
    run("lake", "build", "KleinGordonFormal")
    stage_reports = {
        "AuditStage001.lean": 3,
        "AuditStage002.lean": 3,
        "AuditStage003.lean": 3,
        "AuditStage004.lean": 5,
        "AuditStage005.lean": 3,
        "AuditStage006.lean": 4,
        "AuditStage007.lean": 2,
        "AuditStage008.lean": 3,
        "AuditStage009.lean": 3,
        "AuditStage010.lean": 3,
        "AuditStage011.lean": 3,
        "AuditStage012.lean": 3,
        "AuditStage013.lean": 6,
        "AuditStage014.lean": 4,
        "AuditStage015.lean": 3,
        "AuditStage016.lean": 5,
        "AuditStage017.lean": 11,
        "AuditStage018.lean": 4,
        "AuditStage019.lean": 7,
        "AuditStage020.lean": 6,
        "AuditStage021.lean": 9,
        "AuditStage022.lean": 10,
        "AuditStage023.lean": 6,
        "AuditStage024.lean": 7,
    }
    for filename, expected in stage_reports.items():
        report = run("lake", "env", "lean", f"scripts/{filename}")
        check_axiom_reports(report, expected, filename)
    report = run("lake", "env", "lean", "KleinGordonFormal/PublicationAudit.lean")
    check_axiom_reports(report, 9, "PublicationAudit.lean")
    print("V405_KG_SCHRODINGER_GENERAL_EVOLUTION_VERIFICATION_PASS")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
