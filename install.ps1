$ErrorActionPreference = "Stop"
$src = $PSScriptRoot
$oc = Join-Path $env:USERPROFILE '.config\opencode'
New-Item -ItemType Directory -Path $oc -Force | Out-Null

function Copy-DirContents([string]$From, [string]$To) {
    New-Item -ItemType Directory -Path $To -Force | Out-Null
    Copy-Item (Join-Path $From '*') $To -Recurse -Force
}

# 1) Studio support bundle (docs, engines, genres, hooks, rules, scripts, AGENTS.md, statusline)
$bundleDst = Join-Path $oc 'game-studios'
Copy-DirContents (Join-Path $src 'game-studios') $bundleDst

# 2) Skills: 78 studio skills -> game-studios/skills; game-studios front door -> .config/opencode/skills/game-studios
$studioSkillsDst = Join-Path $bundleDst 'skills'
New-Item -ItemType Directory -Path $studioSkillsDst -Force | Out-Null
Get-ChildItem (Join-Path $src 'skills') -Directory | ForEach-Object {
    if ($_.Name -eq 'game-studios') {
        Copy-DirContents $_.FullName (Join-Path $oc 'skills\game-studios')
    } else {
        Copy-DirContents $_.FullName (Join-Path $studioSkillsDst $_.Name)
    }
}

# 3) Agents (OpenCode discovers ~/.config/opencode/agents/*.md)
$agentsDst = Join-Path $oc 'agents'
New-Item -ItemType Directory -Path $agentsDst -Force | Out-Null
Copy-Item (Join-Path $src 'agents\*.md') $agentsDst -Force
# internal references also use C:/Users/Public/OpenCodeAgents -> mirror there if the junction exists
$publicAgents = 'C:\Users\Public\OpenCodeAgents'
if (Test-Path $publicAgents) { Copy-Item (Join-Path $src 'agents\*.md') $publicAgents -Force }

# 4) Commands
$cmdDst = Join-Path $oc 'commands'
New-Item -ItemType Directory -Path $cmdDst -Force | Out-Null
Copy-Item (Join-Path $src 'commands\*.md') $cmdDst -Force

# 5) Space-free junctions used by the internal absolute references
$junctionMap = @{
    'C:\Users\Public\OpenCodeGameStudios' = $bundleDst
    'C:\Users\Public\OpenCodeAgents'     = $agentsDst
}
foreach ($link in $junctionMap.Keys) {
    if (-not (Test-Path $link)) {
        cmd /c mklink /J $link $junctionMap[$link] | Out-Null
    }
}

# 6) Register the studio skills directory in opencode.json
$cfgPath = Join-Path $oc 'opencode.json'
$skillPath = 'C:/Users/Public/OpenCodeGameStudios/skills'
if (Test-Path $cfgPath) {
    $raw = [System.IO.File]::ReadAllText($cfgPath, [System.Text.Encoding]::UTF8)
    if (-not $raw.Contains($skillPath)) {
        $obj = $raw | ConvertFrom-Json
        if (-not $obj.PSObject.Properties.Name.Contains('skills')) {
            $obj | Add-Member -NotePropertyName skills -NotePropertyValue @($skillPath)
        } else {
            $obj.skills = @($obj.skills) + @($skillPath)
        }
        $obj | ConvertTo-Json -Depth 20 | Set-Content -Path $cfgPath -Encoding utf8
    }
} else {
    $newObj = [ordered]@{
        '$schema' = 'https://opencode.ai/config.json'
        skills    = @($skillPath)
    }
    $newObj | ConvertTo-Json -Depth 10 | Set-Content -Path $cfgPath -Encoding utf8
}

Write-Output "OpenCode Game Studios installed into $oc. Reload OpenCode to pick up skills, agents and commands."
