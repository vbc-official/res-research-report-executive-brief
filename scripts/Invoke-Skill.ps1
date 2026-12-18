<#
.SYNOPSIS
PowerShell runner for standalone skill repository res-research-report-executive-brief.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/res-research-report-executive-brief'
)

$ErrorActionPreference = 'Stop'
$SkillId = '475'
$SkillSlug = 'res-research-report-executive-brief'
$RepoUrl = 'https://github.com/vbc-official/res-research-report-executive-brief.git'

$RequiredInputs = @(
    @{ Field = 'Raw Research Findings'; Detail = 'Full report, notes, data tables, or synthesis outputs to condense.' },
    @{ Field = 'Decision Maker & Stakes'; Detail = 'Who is reading (CEO, Board, VP Eng) and what exact decision they need to make.' },
    @{ Field = 'Length Constraint'; Detail = 'Target format (e.g., 1-page memo, 500-word brief, or 5-slide narrative).' },
    @{ Field = 'Key Risks & Trade-offs'; Detail = 'Known uncertainties, costs, and dissenting viewpoints that must be represented honestly.' }
)
$Checklist = @(
    '2-3 sentence BLUF executive summary with clear recommendation.',
    '3-4 MECE insight-titled pillars backed by verified metrics.',
    'Compact options/risks trade-off table.',
    'Explicit ''Decision Requested & Next Steps'' block within target length.'
)

$WorkflowSteps = @(
    @{ Step = 'Clarify the Governing Decision and Answer'; Actions = @('Identify the single core question the executive needs answered.', 'Draft a 2-3 sentence BLUF (Bottom Line Up Front) stating the recommendation, expected impact, and key condition.') },
    @{ Step = 'Structure MECE Supporting Pillars'; Actions = @('Group the supporting evidence into 3-4 distinct, non-overlapping pillars (e.g., Market Demand, Unit Economics, Execution Risk).', 'Write each pillar heading as an active takeaway claim (''Enterprise segment drives 75% of margin'') rather than a vague topic (''Market'').') },
    @{ Step = 'Select High-Signal Evidence and Strip Noise'; Actions = @('Choose only the 1-2 strongest metrics or citations per pillar, moving detailed tables to an appendix.', 'Verify every number matches the underlying research accurately.') },
    @{ Step = 'Surface Options, Risks, and Trade-Offs'; Actions = @('Summarize the main alternatives considered and why they were rejected.', 'State top 2-3 risks with concrete mitigations and clear decision deadlines.') },
    @{ Step = 'Edit for Executive Readability'; Actions = @('Cut passive voice, technical jargon, and unnecessary qualifiers to fit the strict length target.', 'Format with scannable bold takeaways, a compact comparison table, and an explicit ''Decision Requested'' block.') }
)
$Rules = @(
    '3-Minute Scan Rule: A busy executive reading only the BLUF and bolded pillar headlines must grasp 100% of the argument.',
    'Action-Title Rule: Never use generic headers like ''Background'' or ''Findings''; every header must state a concrete insight.',
    'Honest Uncertainty Rule: Never hide low-confidence estimates behind false certainty; label key assumptions and sensitivity clearly.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Packaging Deep Research Findings into Decision-Ready Executive Briefs'
            Category = 'Research, Learning & Critical Thinking'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
