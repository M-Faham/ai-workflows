<#
.SYNOPSIS
  Installs the SDD workflow into Claude Code's global (user) configuration. Safe to re-run.

.DESCRIPTION
  1. Links each skills\sdd-* folder into ~\.claude\skills (directory junctions, or copies with -Mode Copy).
     An existing folder that this script didn't create is left alone.
  2. Merges into ~\.claude\settings.json: the workflow folder as an additional directory, and
     Read/Edit permission rules for it. Every other setting is kept; a backup is written first.
  3. Puts the contents of global\CLAUDE.md into ~\.claude\CLAUDE.md between sdd markers.
     Anything else in that file is kept; a backup is written first.

.PARAMETER Mode
  Junction (default): edits to the skills apply immediately.
  Copy: use if Claude Code doesn't pick up junctioned skills; re-run after editing a skill.
#>
param(
  [ValidateSet('Junction', 'Copy')]
  [string]$Mode = 'Junction'
)

$ErrorActionPreference = 'Stop'

$Root = $PSScriptRoot
$ClaudeDir = Join-Path $HOME '.claude'
$SkillsDir = Join-Path $ClaudeDir 'skills'
$SettingsPath = Join-Path $ClaudeDir 'settings.json'
$GlobalMdPath = Join-Path $ClaudeDir 'CLAUDE.md'
$Stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$CopyMarker = '.sdd-copy'
$StartMarker = '<!-- sdd:start -->'
$EndMarker = '<!-- sdd:end -->'

function Install-Skills {
  New-Item -ItemType Directory -Force -Path $SkillsDir | Out-Null

  foreach ($skill in Get-ChildItem (Join-Path $Root 'skills') -Directory -Filter 'sdd-*') {
    $target = Join-Path $SkillsDir $skill.Name

    if (Test-Path $target) {
      $existing = Get-Item $target -Force
      $isOurLink = $existing.LinkType -eq 'Junction' -and (@($existing.Target) -contains $skill.FullName)

      if ($isOurLink -and $Mode -eq 'Junction') {
        Write-Host "ok      $($skill.Name) (already linked)"
        continue
      }
      if ($existing.LinkType) {
        [System.IO.Directory]::Delete($target)   # removes the link only, never the target
      }
      elseif (Test-Path (Join-Path $target $CopyMarker)) {
        Remove-Item $target -Recurse -Force       # a copy made by this script
      }
      else {
        Write-Warning "skipped $($skill.Name): $target exists and wasn't created by this script"
        continue
      }
    }

    if ($Mode -eq 'Junction') {
      New-Item -ItemType Junction -Path $target -Target $skill.FullName | Out-Null
    }
    else {
      Copy-Item $skill.FullName $target -Recurse
      New-Item -ItemType File -Path (Join-Path $target $CopyMarker) | Out-Null
    }
    Write-Host "linked  $($skill.Name) ($Mode)"
  }
}

function Add-UniqueValue([System.Collections.IDictionary]$Table, [string]$Key, [string]$Value) {
  $values = [System.Collections.Generic.List[object]]::new()
  if ($Table.Contains($Key) -and $null -ne $Table[$Key]) { $values.AddRange([object[]]@($Table[$Key])) }
  if ($values -contains $Value) { return $false }
  $values.Add($Value)
  $Table[$Key] = $values.ToArray()
  return $true
}

function Merge-Settings {
  # Permission rules use POSIX-style absolute paths on Windows, e.g. <drive>:\ai-workflows -> //<drive>/ai-workflows
  $posixRoot = '//' + $Root.Substring(0, 1).ToLower() + ($Root.Substring(2) -replace '\\', '/')

  $settings = if (Test-Path $SettingsPath) {
    Get-Content $SettingsPath -Raw | ConvertFrom-Json -AsHashtable
  }
  else { [ordered]@{} }
  if ($null -eq $settings) { $settings = [ordered]@{} }

  if (-not $settings.Contains('permissions')) { $settings['permissions'] = [ordered]@{} }
  $permissions = $settings['permissions']

  $changed = $false
  $changed = (Add-UniqueValue $permissions 'additionalDirectories' $Root) -or $changed
  $changed = (Add-UniqueValue $permissions 'allow' "Read($posixRoot/**)") -or $changed
  $changed = (Add-UniqueValue $permissions 'allow' "Edit($posixRoot/**)") -or $changed

  if (-not $changed) {
    Write-Host "ok      settings.json (already up to date)"
    return
  }
  if (Test-Path $SettingsPath) { Copy-Item $SettingsPath "$SettingsPath.bak-$Stamp" }
  $settings | ConvertTo-Json -Depth 32 | Set-Content $SettingsPath -Encoding utf8NoBOM
  Write-Host "updated settings.json (backup: settings.json.bak-$Stamp)"
}

function Merge-GlobalInstructions {
  $workflowPath = $Root -replace '\\', '/'   # this machine's location, so the same repo works on any device
  $body = (Get-Content (Join-Path $Root 'global\CLAUDE.md') -Raw).Trim().Replace('{{WF}}', $workflowPath)
  $block = "$StartMarker`n$body`n$EndMarker"

  if (-not (Test-Path $GlobalMdPath)) {
    Set-Content $GlobalMdPath "$block`n" -Encoding utf8NoBOM -NoNewline
    Write-Host "created CLAUDE.md"
    return
  }

  $current = Get-Content $GlobalMdPath -Raw
  $pattern = '(?s)' + [regex]::Escape($StartMarker) + '.*?' + [regex]::Escape($EndMarker)
  $updated = if ($current -match $pattern) {
    [regex]::Replace($current, $pattern, { param($m) $block })
  }
  else {
    $current.TrimEnd() + "`n`n$block`n"
  }

  if ($updated -eq $current) {
    Write-Host "ok      CLAUDE.md (already up to date)"
    return
  }
  Copy-Item $GlobalMdPath "$GlobalMdPath.bak-$Stamp"
  Set-Content $GlobalMdPath $updated -Encoding utf8NoBOM -NoNewline
  Write-Host "updated CLAUDE.md (backup: CLAUDE.md.bak-$Stamp)"
}

Install-Skills
Merge-Settings
Merge-GlobalInstructions
