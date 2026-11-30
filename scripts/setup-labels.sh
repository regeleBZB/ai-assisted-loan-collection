#!/usr/bin/env bash
# Create or update the repository's issue labels.
# Usage: scripts/setup-labels.sh [owner/repo]
# Requires the GitHub CLI (gh), authenticated. Safe to re-run.
set -euo pipefail

repo_args=()
if [[ $# -gt 0 ]]; then
  repo_args=(--repo "$1")
fi

label() {
  # The ${...+...} form keeps macOS's bash 3.2 happy when no repo is given.
  gh label create "$1" --color "$2" --description "$3" --force ${repo_args[@]+"${repo_args[@]}"}
}

# Type: what kind of change
label "type:feature" "1d76db" "New behavior a user or API client can see"
label "type:bug"     "d73a4a" "Something behaves incorrectly"
label "type:chore"   "c5def5" "Tooling, dependencies, config, Docker"
label "type:docs"    "0075ca" "README, ADRs, API docs"
label "type:test"    "bfd4f2" "Tests only"

# Area: which module it touches (matches commit scopes)
for area in core db infra ingest loans aging behavior strategy guards notify n8n audit dashboard; do
  label "area:${area}" "ededed" "Touches the ${area} module"
done

# Priority
label "priority:p0" "b60205" "Blocks the milestone"
label "priority:p1" "fbca04" "Needed for the milestone"
label "priority:p2" "0e8a16" "Nice to have"

# Optional work
label "stretch" "d4c5f9" "Optional; not required to close the milestone"

echo "Labels are up to date."
