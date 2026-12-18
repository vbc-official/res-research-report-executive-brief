# Packaging Deep Research Findings into Decision-Ready Executive Briefs (Đóng gói kết quả nghiên cứu sâu thành bản tin điều hành ra quyết định)

> **Category / Danh mục:** Research, Learning & Critical Thinking | **Repository:** `vbc-official/res-research-report-executive-brief` | **License:** MIT

- **EN:** Distills sprawling multi-source research, technical analyses, and data tables into concise, Pyramid-Principle executive briefs structured for fast, high-stakes decision-making.
- **VI:** **Đóng gói kết quả nghiên cứu sâu thành bản tin điều hành ra quyết định** - Chắt lọc nghiên cứu đa nguồn đồ sộ, phân tích kỹ thuật và bảng dữ liệu thành bản tóm tắt điều hành theo nguyên lý Kim tự tháp phục vụ ra quyết định nhanh, rủi ro cao.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Packaging Deep Research Findings into Decision-Ready Executive Briefs** (**Đóng gói kết quả nghiên cứu sâu thành bản tin điều hành ra quyết định**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Presenting weeks of research, market analysis, or technical due diligence to executives, boards, or clients.
- Converting a 30-page analytical report into a 1-2 page decision memo.
- Ensuring leadership understands the recommendation, trade-offs, and risks within 3 minutes of reading.

**Sample Prompts (EN / VI):**
- *"Use `res-research-report-executive-brief` to execute Packaging Deep Research Findings into Decision-Ready Executive Briefs for my current project."*
- *"Áp dụng skill `res-research-report-executive-brief` (Đóng gói kết quả nghiên cứu sâu thành bản tin điều hành ra quyết định) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Packaging Deep Research Findings into Decision-Ready Executive Briefs."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- BLUF / Pyramid Principle: Lead with the governing recommendation or answer first, then group supporting arguments logically underneath.
- MECE Argument Structure: Supporting pillars must be Mutually Exclusive and Collectively Exhaustive without overlapping fluff.
- Decision-Oriented Framing: Every section should answer 'So what?' and 'What decision or action does this require?'.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Raw Research Findings** | Full report, notes, data tables, or synthesis outputs to condense. |
| **Decision Maker & Stakes** | Who is reading (CEO, Board, VP Eng) and what exact decision they need to make. |
| **Length Constraint** | Target format (e.g., 1-page memo, 500-word brief, or 5-slide narrative). |
| **Key Risks & Trade-offs** | Known uncertainties, costs, and dissenting viewpoints that must be represented honestly. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Raw Research Findings": "<Full report, notes, data tables, or synthesis ou>",
  "Decision Maker & Stakes": "<Who is reading (CEO, Board, VP Eng) and what exa>",
  "Length Constraint": "<Target format (e.g., 1-page memo, 500-word brief>",
  "Key Risks & Trade-offs": "<Known uncertainties, costs, and dissenting viewp>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Clarify the Governing Decision and Answer
  - Identify the single core question the executive needs answered.
  - Draft a 2-3 sentence BLUF (Bottom Line Up Front) stating the recommendation, expected impact, and key condition.

### Step 2: Structure MECE Supporting Pillars
  - Group the supporting evidence into 3-4 distinct, non-overlapping pillars (e.g., Market Demand, Unit Economics, Execution Risk).
  - Write each pillar heading as an active takeaway claim ('Enterprise segment drives 75% of margin') rather than a vague topic ('Market').

### Step 3: Select High-Signal Evidence and Strip Noise
  - Choose only the 1-2 strongest metrics or citations per pillar, moving detailed tables to an appendix.
  - Verify every number matches the underlying research accurately.

### Step 4: Surface Options, Risks, and Trade-Offs
  - Summarize the main alternatives considered and why they were rejected.
  - State top 2-3 risks with concrete mitigations and clear decision deadlines.

### Step 5: Edit for Executive Readability
  - Cut passive voice, technical jargon, and unnecessary qualifiers to fit the strict length target.
  - Format with scannable bold takeaways, a compact comparison table, and an explicit 'Decision Requested' block.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- 3-Minute Scan Rule: A busy executive reading only the BLUF and bolded pillar headlines must grasp 100% of the argument.
- Action-Title Rule: Never use generic headers like 'Background' or 'Findings'; every header must state a concrete insight.
- Honest Uncertainty Rule: Never hide low-confidence estimates behind false certainty; label key assumptions and sensitivity clearly.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Writing a chronological mystery novel ('First we looked at A, then we checked B...') that buries the conclusion on page 5.
- [!] Dumping raw methodology and every minor caveat into the main brief instead of an appendix.
- [!] Ending without a specific, actionable 'Decision Requested' or next step.

### Verification Checklist
- [ ] 2-3 sentence BLUF executive summary with clear recommendation.
- [ ] 3-4 MECE insight-titled pillars backed by verified metrics.
- [ ] Compact options/risks trade-off table.
- [ ] Explicit 'Decision Requested & Next Steps' block within target length.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/res-research-report-executive-brief.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\res-research-report-executive-brief` (Windows) or `~/.gemini/config/plugins/res-research-report-executive-brief` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/res-research-report-executive-brief/` into `.agents/skills/res-research-report-executive-brief` or `.claude/skills/res-research-report-executive-brief`.

### Repository Layout / Cấu trúc tệp
```text
res-research-report-executive-brief/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/res-research-report-executive-brief/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
