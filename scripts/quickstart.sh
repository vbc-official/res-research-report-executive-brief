#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="475"
SKILL_SLUG="res-research-report-executive-brief"
REPO_URL="https://github.com/vbc-official/res-research-report-executive-brief.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Raw Research Findings" "Full report, notes, data tables, or synthesis outputs to condense."
  printf '  - %s: %s\n' "Decision Maker & Stakes" "Who is reading (CEO, Board, VP Eng) and what exact decision they need to make."
  printf '  - %s: %s\n' "Length Constraint" "Target format (e.g., 1-page memo, 500-word brief, or 5-slide narrative)."
  printf '  - %s: %s\n' "Key Risks & Trade-offs" "Known uncertainties, costs, and dissenting viewpoints that must be represented honestly."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] 2-3 sentence BLUF executive summary with clear recommendation."
  printf '%s\n' "2. [ ] 3-4 MECE insight-titled pillars backed by verified metrics."
  printf '%s\n' "3. [ ] Compact options/risks trade-off table."
  printf '%s\n' "4. [ ] Explicit 'Decision Requested & Next Steps' block within target length."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
