# scripts/curate-skills.ps1
# Salin hanya skill inti (deduplicated) dari _vendor/ ke skills/

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$V = Join-Path $Root "_vendor"
$S = Join-Path $Root "skills"

$Map = @(
    # --- VIBE CODING ---
    @{ Src = "anthropics-skills\skills\webapp-testing";        Dst = "vibe-coding\webapp-testing" }
    @{ Src = "anthropics-skills\skills\mcp-builder";           Dst = "vibe-coding\mcp-builder" }
    @{ Src = "anthropics-skills\skills\skill-creator";         Dst = "vibe-coding\skill-creator" }
    @{ Src = "playwright-skill\skills\playwright-skill";       Dst = "vibe-coding\playwright-skill" }
    @{ Src = "superpowers\skills\brainstorming";               Dst = "vibe-coding\brainstorming" }
    @{ Src = "superpowers\skills\writing-plans";               Dst = "vibe-coding\writing-plans" }
    @{ Src = "superpowers\skills\systematic-debugging";        Dst = "vibe-coding\systematic-debugging" }
    @{ Src = "superpowers\skills\test-driven-development";     Dst = "vibe-coding\test-driven-development" }
    @{ Src = "vibe-coding-prd\.agents\skills\vibe-prd";        Dst = "vibe-coding\vibe-prd" }
    @{ Src = "vibe-coding-prd\.agents\skills\vibe-techdesign"; Dst = "vibe-coding\vibe-techdesign" }

    # --- SECURITY ---
    @{ Src = "ffuf-claude-skill\ffuf-skill";                                     Dst = "security\ffuf-skill" }
    @{ Src = "trailofbits-skills\plugins\static-analysis\skills\semgrep";        Dst = "security\semgrep" }
    @{ Src = "trailofbits-skills\plugins\sharp-edges\skills\sharp-edges";        Dst = "security\sharp-edges" }
    @{ Src = "trailofbits-skills\plugins\differential-review\skills\differential-review"; Dst = "security\differential-review" }
    @{ Src = "trailofbits-skills\plugins\variant-analysis\skills\variant-analysis";       Dst = "security\variant-analysis" }
    @{ Src = "trailofbits-skills\plugins\fp-check\skills\fp-check";              Dst = "security\fp-check" }
    @{ Src = "trailofbits-skills\plugins\supply-chain-risk-auditor\skills\supply-chain-risk-auditor"; Dst = "security\supply-chain-risk-auditor" }

    # --- UI DESIGN ---
    @{ Src = "anthropics-skills\skills\frontend-design";       Dst = "ui-design\frontend-design" }
    @{ Src = "anthropics-skills\skills\canvas-design";         Dst = "ui-design\canvas-design" }
    @{ Src = "anthropics-skills\skills\web-artifacts-builder"; Dst = "ui-design\web-artifacts-builder" }
    @{ Src = "ui-ux-pro-max-skill\.claude\skills\ui-ux-pro-max"; Dst = "ui-design\ui-ux-pro-max" }
    @{ Src = "frontend-slides\plugins\frontend-slides\skills\frontend-slides"; Dst = "ui-design\frontend-slides" }
    @{ Src = "web-asset-generator\skills\web-asset-generator"; Dst = "ui-design\web-asset-generator" }
    @{ Src = "mblode-agent-skills\skills\ui-animation";        Dst = "ui-design\ui-animation" }
    @{ Src = "interface-skills\skills\better-ui";              Dst = "ui-design\better-ui" }
    @{ Src = "interface-skills\skills\better-layout";          Dst = "ui-design\better-layout" }

    # --- MARKETING ---
    @{ Src = "marketingskills\skills\copywriting";             Dst = "marketing\copywriting" }
    @{ Src = "marketingskills\skills\content-strategy";        Dst = "marketing\content-strategy" }
    @{ Src = "marketingskills\skills\seo-audit";               Dst = "marketing\seo-audit" }
    @{ Src = "marketingskills\skills\marketing-psychology";    Dst = "marketing\marketing-psychology" }
    @{ Src = "marketingskills\skills\ai-seo";                  Dst = "marketing\ai-seo" }
    @{ Src = "marketingskills\skills\pricing";                 Dst = "marketing\pricing" }
    @{ Src = "marketingskills\skills\programmatic-seo";        Dst = "marketing\programmatic-seo" }
    @{ Src = "marketingskills\skills\ab-testing";              Dst = "marketing\ab-testing" }

    # --- VIDEO EDITING ---
    @{ Src = "ffmpeg-skill\skills\ffmpeg-skill";               Dst = "video-editing\ffmpeg-skill" }
    @{ Src = "remotion-skills\skills\remotion-create";         Dst = "video-editing\remotion-create" }
    @{ Src = "remotion-skills\skills\remotion-best-practices"; Dst = "video-editing\remotion-best-practices" }
    @{ Src = "remotion-skills\skills\remotion-captions";       Dst = "video-editing\remotion-captions" }
    @{ Src = "remotion-skills\skills\remotion-maps";           Dst = "video-editing\remotion-maps" }
    @{ Src = "anthropics-skills\skills\slack-gif-creator";     Dst = "video-editing\slack-gif-creator" }

    # --- SOFTDEV STARRED ---
    @{ Src = "taste-skill\skills\taste-skill";                 Dst = "softdev-starred\taste-skill" }
    @{ Src = "archify\archify";                                Dst = "softdev-starred\archify" }
    @{ Src = "diagram-design\skills\diagram-design";           Dst = "softdev-starred\diagram-design" }
    @{ Src = "hallmark\skills\hallmark";                       Dst = "softdev-starred\hallmark" }
    @{ Src = "website-cloner-template\.agents\skills\clone-website"; Dst = "softdev-starred\clone-website" }
    @{ Src = "scroll-world\skills\scroll-world";               Dst = "softdev-starred\scroll-world" }
    @{ Src = "stitch-skills\plugins\stitch-design\skills\generate-design"; Dst = "softdev-starred\stitch-generate-design" }
)

foreach ($item in $Map) {
    $SrcPath = Join-Path $V $item.Src
    $DstPath = Join-Path $S $item.Dst
    $SkillFile = Join-Path $SrcPath "SKILL.md"

    if (Test-Path $SkillFile) {
        New-Item -ItemType Directory -Path $DstPath -Force | Out-Null
        Copy-Item -Path $SkillFile -Destination (Join-Path $DstPath "SKILL.md") -Force
        Write-Host "[OK]   $($item.Dst)" -ForegroundColor Green
    } else {
        Write-Host "[SKIP] Tidak ketemu: $($item.Src)" -ForegroundColor Yellow
    }
}

Write-Host "`nBerhasil! Semua SKILL.md inti sudah masuk ke skills/ (ringan & tanpa duplikat)." -ForegroundColor Cyan
