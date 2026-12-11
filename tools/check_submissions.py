"""List every submodule in .gitmodules and flag names that break the convention.

    python tools/check_submissions.py
"""
import re
import sys
from configparser import ConfigParser
from pathlib import Path

PATTERN = re.compile(r"^\d{4}-t\d-[a-z0-9]+-g\d{2}-[a-z0-9]+(-[a-z0-9]+)*$")
ORG = "https://github.com/iaac-maai/"

cfg = ConfigParser()
cfg.read(Path(__file__).resolve().parent.parent / ".gitmodules")
bad = 0
for section in cfg.sections():
    path, url = cfg[section].get("path"), cfg[section].get("url", "")
    name = url.removesuffix(".git").rsplit("/", 1)[-1]
    problems = []
    if not url.startswith(ORG):
        problems.append("not in iaac-maai")
    if not PATTERN.match(name):
        problems.append("name breaks convention")
    bad += bool(problems)
    print(f"{'✗' if problems else '✓'} {path:<40} {name}  {', '.join(problems)}")
print(f"\n{len(cfg.sections())} submissions, {bad} with problems")
sys.exit(1 if bad else 0)
