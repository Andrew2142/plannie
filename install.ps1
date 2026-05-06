function Install-Plannie {
    [CmdletBinding()]
    param(
        [string]$Repo = $(if ($env:PLANNIE_REPO) { $env:PLANNIE_REPO } else { "Andrew2142/plannie" }),
        [string]$Branch = $(if ($env:PLANNIE_BRANCH) { $env:PLANNIE_BRANCH } else { "main" }),
        [string]$Dest = $(if ($env:CODEX_HOME) { Join-Path $env:CODEX_HOME "skills" } else { Join-Path $HOME ".codex/skills" }),
        [switch]$Force,
        [switch]$DryRun
    )

    function Invoke-Step {
        param(
            [scriptblock]$Action,
            [string]$Text
        )

        if ($DryRun) {
            Write-Host "would run: $Text"
        } else {
            & $Action
        }
    }

    $scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
    if (-not $scriptRoot) {
        $scriptRoot = (Get-Location).Path
    }

    $localSkillDir = Join-Path $scriptRoot "plannie"
    $tempDir = $null

    try {
        if (-not (Test-Path (Join-Path $localSkillDir "SKILL.md"))) {
            if ([string]::IsNullOrWhiteSpace($Repo)) {
                throw @"
Could not find local plannie/SKILL.md and no repo was provided.

When installing through irm/iex, run:

  irm https://raw.githubusercontent.com/Andrew2142/plannie/main/install.ps1 | iex

Or set PLANNIE_REPO=owner/repo.
"@
            }

            $tempDir = Join-Path ([System.IO.Path]::GetTempPath()) ("plannie-" + [System.Guid]::NewGuid().ToString("N"))
            New-Item -ItemType Directory -Path $tempDir | Out-Null
            $archive = Join-Path $tempDir "plannie.zip"
            $url = "https://github.com/$Repo/archive/refs/heads/$Branch.zip"

            Write-Host "Downloading $Repo@$Branch..."
            Invoke-WebRequest -Uri $url -OutFile $archive
            Expand-Archive -Path $archive -DestinationPath $tempDir -Force

            $skill = Get-ChildItem -Path $tempDir -Filter "SKILL.md" -Recurse |
                Where-Object { $_.Directory.Name -eq "plannie" } |
                Select-Object -First 1

            if (-not $skill) {
                throw "plannie/SKILL.md was not found in $Repo@$Branch."
            }

            $localSkillDir = $skill.Directory.FullName
        }

        $target = Join-Path $Dest "plannie"

        if ((Test-Path $target) -and -not $Force) {
            throw "$target already exists. Re-run with -Force to replace it."
        }

        Invoke-Step -Text "New-Item -ItemType Directory -Force $Dest" -Action {
            New-Item -ItemType Directory -Force -Path $Dest | Out-Null
        }

        if (Test-Path $target) {
            Invoke-Step -Text "Remove-Item -Recurse -Force $target" -Action {
                Remove-Item -Recurse -Force -Path $target
            }
        }

        Invoke-Step -Text "Copy-Item -Recurse $localSkillDir $target" -Action {
            Copy-Item -Recurse -Path $localSkillDir -Destination $target
        }

        Write-Host "Installed Plannie skill to $target"
        Write-Host 'Restart Codex, then try: $plannie help me plan a feature'
    } finally {
        if ($tempDir -and (Test-Path $tempDir)) {
            Remove-Item -Recurse -Force -Path $tempDir
        }
    }
}

if ($MyInvocation.MyCommand.Path -and $MyInvocation.InvocationName -ne ".") {
    Install-Plannie
}
