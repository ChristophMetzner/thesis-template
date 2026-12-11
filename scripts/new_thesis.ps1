<#
.SYNOPSIS
    Create a private thesis repository on your GitHub account and invite the student,
    or (with -Handover) remove the student's access at the end of the project.

.EXAMPLE
    .\scripts\new_thesis.ps1 -Round 2027A -ProjectId B7 -Slug cohort-generator -Student their-github-name `
        -Title "Virtual-cohort generator with E/I ground truth"

.EXAMPLE
    .\scripts\new_thesis.ps1 -Round 2027A -ProjectId B7 -Slug cohort-generator -Student their-github-name -Handover

.NOTES
    Needs the GitHub CLI, signed in once with `gh auth login`.
    Collaborators on a personal account always get write access to the repository.
#>
param(
    [Parameter(Mandatory)][ValidatePattern('^\d{4}[A-Z]$')][string]$Round,
    [Parameter(Mandatory)][ValidatePattern('^[BMN]\d{1,2}$')][string]$ProjectId,
    [Parameter(Mandatory)][ValidatePattern('^[a-z0-9]+(-[a-z0-9]+)*$')][string]$Slug,
    [Parameter(Mandatory)][string]$Student,
    [string]$Title = '',
    [switch]$Handover
)

function Invoke-Gh {
    & gh @args
    if ($LASTEXITCODE -ne 0) { throw "gh $($args -join ' ') failed (exit $LASTEXITCODE)" }
}

$owner = Invoke-Gh api user --jq .login
$repo = "$Round-$ProjectId-$Slug".ToLower()

if ($Handover) {
    $tags = Invoke-Gh api "repos/$owner/$repo/tags" --jq '.[].name'
    if (-not ($tags -contains 'v1.0-handover')) {
        Write-Warning "Tag v1.0-handover not found on $owner/$repo. Ask the student to tag and push first."
        return
    }
    Invoke-Gh api -X DELETE "repos/$owner/$repo/collaborators/$Student" | Out-Null
    Write-Host "Removed $Student from $owner/$repo. The repository stays private on your account."
    return
}

Invoke-Gh repo create "$owner/$repo" --private --description "$ProjectId`: $Title" | Out-Null
Invoke-Gh api -X PUT "repos/$owner/$repo/collaborators/$Student" | Out-Null

Write-Host "Created https://github.com/$owner/$repo and invited $Student."
Write-Host ""
Write-Host "Send the student these steps (they need uv and git):"
Write-Host @"

  1. Accept the invitation: https://github.com/$owner/$repo/invitations
  2. Create the project from the template:

     uvx copier copy gh:$owner/thesis-template $repo --data github_owner=$owner --data project_id=$ProjectId --data round=$Round --data slug=$Slug

  3. Then, inside the new folder:

     git init -b main
     uv lock
     uv sync --all-extras
     uv run pre-commit install
     uv run pytest
     git add -A
     git commit -m "Start from thesis-template"
     git remote add origin https://github.com/$owner/$repo.git
     git push -u origin main
"@
