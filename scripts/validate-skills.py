#!/usr/bin/env python3
"""Validate canonical and runtime Agent Skill copies using only Python stdlib."""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
CANONICAL = ROOT / "skills"
RUNTIME_DIRS = [ROOT / ".agents" / "skills", ROOT / ".claude" / "skills"]
errors = []

def parse_frontmatter(path: Path):
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        errors.append(f"{path}: missing YAML frontmatter")
        return None
    parts = text.split("---", 2)
    if len(parts) < 3:
        errors.append(f"{path}: unterminated YAML frontmatter")
        return None
    header = parts[1]
    name = re.search(r"^name:\s*([a-z0-9-]+)\s*$", header, re.M)
    desc = re.search(r"^description:\s*(.+)$", header, re.M)
    if not name or not desc:
        errors.append(f"{path}: frontmatter must include name and description")
        return None
    return name.group(1)

if not CANONICAL.is_dir():
    errors.append("Missing skills/ directory")
else:
    canonical_names = set()
    for skill_dir in sorted(CANONICAL.iterdir()):
        if not skill_dir.is_dir():
            continue
        skill_file = skill_dir / "SKILL.md"
        if not skill_file.is_file():
            errors.append(f"{skill_dir}: missing SKILL.md")
            continue
        skill_name = parse_frontmatter(skill_file)
        if skill_name and skill_name != skill_dir.name:
            errors.append(f"{skill_file}: name '{skill_name}' does not match folder '{skill_dir.name}'")
        canonical_names.add(skill_dir.name)
        for runtime_root in RUNTIME_DIRS:
            runtime_file = runtime_root / skill_dir.name / "SKILL.md"
            if not runtime_file.is_file():
                errors.append(f"Missing runtime copy: {runtime_file}")
            elif runtime_file.read_bytes() != skill_file.read_bytes():
                errors.append(f"Runtime copy differs: {runtime_file}")

    for runtime_root in RUNTIME_DIRS:
        if runtime_root.is_dir():
            runtime_names = {p.name for p in runtime_root.iterdir() if p.is_dir()}
            extras = runtime_names - canonical_names
            if extras:
                errors.append(f"Unexpected runtime-only skill folders in {runtime_root}: {sorted(extras)}")

if errors:
    print("\n".join(f"ERROR: {e}" for e in errors))
    sys.exit(1)
print("OK: all canonical Skills have valid frontmatter and matching runtime copies.")
