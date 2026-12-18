#!/usr/bin/env python3
"""Python runner and input validator for res-research-report-executive-brief."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "475",
  "slug": "res-research-report-executive-brief",
  "title": "Packaging Deep Research Findings into Decision-Ready Executive Briefs",
  "description": "Distills sprawling multi-source research, technical analyses, and data tables into concise, Pyramid-Principle executive briefs structured for fast, high-stakes decision-making.",
  "category": "Research, Learning & Critical Thinking",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Raw Research Findings",
      "detail": "Full report, notes, data tables, or synthesis outputs to condense."
    },
    {
      "field": "Decision Maker & Stakes",
      "detail": "Who is reading (CEO, Board, VP Eng) and what exact decision they need to make."
    },
    {
      "field": "Length Constraint",
      "detail": "Target format (e.g., 1-page memo, 500-word brief, or 5-slide narrative)."
    },
    {
      "field": "Key Risks & Trade-offs",
      "detail": "Known uncertainties, costs, and dissenting viewpoints that must be represented honestly."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Clarify the Governing Decision and Answer",
      "actions": [
        "Identify the single core question the executive needs answered.",
        "Draft a 2-3 sentence BLUF (Bottom Line Up Front) stating the recommendation, expected impact, and key condition."
      ]
    },
    {
      "stepTitle": "Structure MECE Supporting Pillars",
      "actions": [
        "Group the supporting evidence into 3-4 distinct, non-overlapping pillars (e.g., Market Demand, Unit Economics, Execution Risk).",
        "Write each pillar heading as an active takeaway claim ('Enterprise segment drives 75% of margin') rather than a vague topic ('Market')."
      ]
    },
    {
      "stepTitle": "Select High-Signal Evidence and Strip Noise",
      "actions": [
        "Choose only the 1-2 strongest metrics or citations per pillar, moving detailed tables to an appendix.",
        "Verify every number matches the underlying research accurately."
      ]
    },
    {
      "stepTitle": "Surface Options, Risks, and Trade-Offs",
      "actions": [
        "Summarize the main alternatives considered and why they were rejected.",
        "State top 2-3 risks with concrete mitigations and clear decision deadlines."
      ]
    },
    {
      "stepTitle": "Edit for Executive Readability",
      "actions": [
        "Cut passive voice, technical jargon, and unnecessary qualifiers to fit the strict length target.",
        "Format with scannable bold takeaways, a compact comparison table, and an explicit 'Decision Requested' block."
      ]
    }
  ],
  "rules": [
    "3-Minute Scan Rule: A busy executive reading only the BLUF and bolded pillar headlines must grasp 100% of the argument.",
    "Action-Title Rule: Never use generic headers like 'Background' or 'Findings'; every header must state a concrete insight.",
    "Honest Uncertainty Rule: Never hide low-confidence estimates behind false certainty; label key assumptions and sensitivity clearly."
  ],
  "pitfalls": [
    "Writing a chronological mystery novel ('First we looked at A, then we checked B...') that buries the conclusion on page 5.",
    "Dumping raw methodology and every minor caveat into the main brief instead of an appendix.",
    "Ending without a specific, actionable 'Decision Requested' or next step."
  ],
  "checklist": [
    "2-3 sentence BLUF executive summary with clear recommendation.",
    "3-4 MECE insight-titled pillars backed by verified metrics.",
    "Compact options/risks trade-off table.",
    "Explicit 'Decision Requested & Next Steps' block within target length."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
