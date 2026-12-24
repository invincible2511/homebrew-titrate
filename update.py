"""Move Formula/titrate.rb to the latest titrate-ai on PyPI; prints the new version, or nothing when already there."""

import json
import re
import sys
import urllib.request
from pathlib import Path

FORMULA = Path(__file__).resolve().parent / "Formula" / "titrate.rb"

with urllib.request.urlopen("https://pypi.org/pypi/titrate-ai/json", timeout=30) as response:
    release = json.load(response)
version = release["info"]["version"]
if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    sys.exit(f"not a release version: {version}")
sdist = next(f for f in release["urls"] if f["packagetype"] == "sdist")

text = FORMULA.read_text(encoding="utf-8")
if f"titrate_ai-{version}.tar.gz" in text:
    sys.exit(0)
text, urls = re.subn(r'^  url ".*"$', f'  url "{sdist["url"]}"', text, flags=re.M)
text, hashes = re.subn(r'^  sha256 ".*"$', f'  sha256 "{sdist["digests"]["sha256"]}"', text, flags=re.M)
if (urls, hashes) != (1, 1):
    sys.exit("the formula's url and sha256 lines were not found")
FORMULA.write_text(text, encoding="utf-8", newline="\n")
print(version)
