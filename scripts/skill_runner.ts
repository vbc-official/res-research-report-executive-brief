import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
