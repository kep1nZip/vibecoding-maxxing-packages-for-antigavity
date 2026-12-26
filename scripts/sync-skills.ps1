# scripts/sync-skills.ps1
# Clone/update repo agent skills upstream ke _vendor/ (diabaikan oleh .gitignore)

$ErrorActionPreference = "Stop"

$RootDir = Split-Path -Parent $PSScriptRoot
$VendorDir = Join-Path $RootDir "_vendor"

if (-not (Test-Path $VendorDir)) {
    New-Item -ItemType Directory -Path $VendorDir | Out-Null
}

$Repos = @(
    # Monorepo Skills Utama
    @{ Name = "anthropics-skills";       Url = "https://github.com/anthropics/skills.git" }
    @{ Name = "trailofbits-skills";      Url = "https://github.com/trailofbits/skills.git" }
    @{ Name = "marketingskills";         Url = "https://github.com/coreyhaines31/marketingskills.git" }
    @{ Name = "remotion-skills";         Url = "https://github.com/remotion-dev/skills.git" }

    # Vibe Coding & PRD
    @{ Name = "superpowers";             Url = "https://github.com/obra/superpowers.git" }
    @{ Name = "gsd-core";                Url = "https://github.com/open-gsd/gsd-core.git" }
    @{ Name = "vibe-coding-prd";         Url = "https://github.com/KhazP/vibe-coding-prompt-template.git" }
    @{ Name = "playwright-skill";        Url = "https://github.com/lackeyjb/playwright-skill.git" }
    @{ Name = "expo-skills";             Url = "https://github.com/expo/skills.git" }
    @{ Name = "ios-simulator-skill";     Url = "https://github.com/conorluddy/ios-simulator-skill.git" }

    # Security
    @{ Name = "ffuf-claude-skill";       Url = "https://github.com/jthack/ffuf_claude_skill.git" }

    # UI Design (deduplicated)
    @{ Name = "ui-ux-pro-max-skill";     Url = "https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git" }
    @{ Name = "frontend-slides";         Url = "https://github.com/zarazhangrui/frontend-slides.git" }
    @{ Name = "web-asset-generator";     Url = "https://github.com/alonw0/web-asset-generator.git" }
    @{ Name = "mblode-agent-skills";     Url = "https://github.com/mblode/agent-skills.git" }

    # Video Editing
    @{ Name = "ffmpeg-skill";            Url = "https://github.com/kajisho5/ffmpeg-skill.git" }
    @{ Name = "video-use";               Url = "https://github.com/browser-use/video-use.git" }

    # Softdev Starred
    @{ Name = "taste-skill";             Url = "https://github.com/Leonxlnx/taste-skill.git" }
    @{ Name = "archify";                 Url = "https://github.com/tt-a1i/archify.git" }
    @{ Name = "diagram-design";          Url = "https://github.com/cathrynlavery/diagram-design.git" }
    @{ Name = "hallmark";                Url = "https://github.com/Nutlope/hallmark.git" }
    @{ Name = "website-cloner-template"; Url = "https://github.com/JCodesMore/ai-website-cloner-template.git" }
    @{ Name = "scroll-world";            Url = "https://github.com/oso95/scroll-world.git" }
    @{ Name = "stitch-skills";           Url = "https://github.com/google-labs-code/stitch-skills.git" }
    @{ Name = "interface-skills";        Url = "https://github.com/jakubkrehel/skills.git" }
)

foreach ($repo in $Repos) {
    $Target = Join-Path $VendorDir $repo.Name
    if (Test-Path (Join-Path $Target ".git")) {
        Write-Host "[UPDATE] $($repo.Name)..." -ForegroundColor Cyan
        git -C $Target pull --ff-only
    } else {
        Write-Host "[CLONE]  $($repo.Name)..." -ForegroundColor Green
        git clone --depth 1 $repo.Url $Target
    }
}

Write-Host "`nSelesai. Cek folder _vendor/ lalu salin file .md yang dibutuhkan ke skills/." -ForegroundColor Yellow
