#!/bin/bash
# Fast check (Pi's settle-gate runs it when a run changed code; fine by hand): Biome CI and the shared + workspace type
# checks. The full CI-parity list in AGENTS.md (extractor types, client build, tests) stays the gate for "done".
set -uo pipefail
cd "$(git rev-parse --show-toplevel)" || exit 1
if [ ! -x workspace/node_modules/.bin/biome ]; then
  echo "blocked: dependencies are not installed (npm ci on Node 22). That is a network install: ask the owner, and report this instead of working around it." >&2
  exit 1
fi
failed=()
./workspace/node_modules/.bin/biome ci . >&2 || failed+=("biome ci")
npm run -s check:types >&2 || failed+=("check:types")
if [ ${#failed[@]} -gt 0 ]; then echo "failed: ${failed[*]}" >&2; exit 1; fi
echo "checks passed"
