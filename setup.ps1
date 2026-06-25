# Dotfiles setup — run once on each new device after cloning this repo.
# Creates junctions so tools find config files at their expected locations.

$dotfiles = $PSScriptRoot

function Link($target, $source) {
    if (Test-Path $target) {
        $item = Get-Item $target -Force
        if ($item.LinkType -eq 'Junction') {
            Write-Host "  already linked: $target" -ForegroundColor DarkGray
            return
        }
        Write-Host "  removing existing: $target" -ForegroundColor Yellow
        Remove-Item -Recurse -Force $target
    }
    $parent = Split-Path $target
    if (!(Test-Path $parent)) { New-Item -ItemType Directory -Force $parent | Out-Null }
    New-Item -ItemType Junction -Path $target -Target $source | Out-Null
    Write-Host "  linked: $target -> $source" -ForegroundColor Green
}

Write-Host "`nSetting up dotfiles from: $dotfiles`n"

# Claude Code global commands
Link "$env:USERPROFILE\.claude\commands" "$dotfiles\.claude\commands"

Write-Host "`nDone. Restart Claude Code to pick up any new commands.`n"
