#!/bin/bash
# Install, test and audit Formula/titrate.rb from a local tap, then use it. Run by both workflows.
set -euo pipefail
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew tap-new --no-git local/check
cp Formula/titrate.rb "$(brew --repository local/check)/Formula/"
brew install local/check/titrate
brew test local/check/titrate
brew audit --formula local/check/titrate
first=$(titrate route "write a rubric for my essay task" | head -1)
grep -q creating-assessment-rubrics <<< "$first"
