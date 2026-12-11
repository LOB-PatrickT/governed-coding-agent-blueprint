param(
    [string]$PackRoot = ".github/agents"
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

$script:failures = @()
function Add-Failure([string]$Message) {
    $script:failures += $Message
}

# 1. Required kernel & policy files
$requiredFiles = @(
    "backend-service.agent.md",
    "runtime/workflow-cues.json",
    "runtime/agent-routing.json",
    "runtime/context-load-map.json",
    "policy/governance-gates.json",
    "policy/guardrails.json",
    "arch-conventions/rules.json"
)

foreach ($rel in $requiredFiles) {
    $full = Join-Path $PackRoot $rel
    if (-not (Test-Path $full) -or (Get-Item $full).Length -eq 0) {
        Add-Failure "Missing or empty required file: $full"
    }
}

# 2. Structured JSON parsing
Get-ChildItem -Path $PackRoot -Recurse -Filter *.json -File | ForEach-Object {
    try {
        Get-Content $_.FullName -Raw | ConvertFrom-Json | Out-Null
    }
    catch {
        Add-Failure "Invalid JSON in $($_.FullName): $($_.Exception.Message)"
    }
}

# 3. Routing parity & Context-Starvation Guard
$cuesPath = Join-Path $PackRoot "runtime/workflow-cues.json"
$routingPath = Join-Path $PackRoot "runtime/agent-routing.json"
$ctxPath = Join-Path $PackRoot "runtime/context-load-map.json"

if ((Test-Path $cuesPath) -and (Test-Path $routingPath) -and (Test-Path $ctxPath)) {
    $cues = Get-Content $cuesPath -Raw | ConvertFrom-Json
    $routing = Get-Content $routingPath -Raw | ConvertFrom-Json
    $ctxMap = Get-Content $ctxPath -Raw | ConvertFrom-Json

    foreach ($cue in $cues.cues) {
        if (-not $routing.workflows.PSObject.Properties.Name.Contains($cue.workflow)) {
            Add-Failure "Routing parity failure: workflow '$($cue.workflow)' missing in agent-routing.json."
        }

        $loadsContext = $false
        foreach ($phrase in $cue.matchAny) {
            foreach ($trigger in $ctxMap.triggers) {
                if ($trigger.matchAny -contains $phrase -and @($trigger.load).Count -ge 1) {
                    $loadsContext = $true
                    break
                }
            }
            if ($loadsContext) { break }
        }

        if (-not $loadsContext) {
            Add-Failure "CONTEXT STARVATION: workflow '$($cue.workflow)' loads zero context files."
        }
    }
}

# 4. Gate <-> Guardrail reference integrity
$gatesPath = Join-Path $PackRoot "policy/governance-gates.json"
$guardrailsPath = Join-Path $PackRoot "policy/guardrails.json"
if ((Test-Path $gatesPath) -and (Test-Path $guardrailsPath)) {
    $gates = Get-Content $gatesPath -Raw | ConvertFrom-Json
    $guardrails = Get-Content $guardrailsPath -Raw | ConvertFrom-Json
    $definedGuardrails = @($guardrails.guardrails | ForEach-Object { $_.id })

    foreach ($detGate in $gates.gates.deterministic) {
        foreach ($grId in $detGate.linkedGuardrailIds) {
            if ($definedGuardrails -notcontains $grId) {
                Add-Failure "Gate '$($detGate.id)' references undefined guardrail '$grId'."
            }
        }
    }
}

# 5. Rule evidence integrity (anti-hallucination check)
$rulesPath = Join-Path $PackRoot "arch-conventions/rules.json"
if (Test-Path $rulesPath) {
    $rules = Get-Content $rulesPath -Raw | ConvertFrom-Json
    foreach ($rule in $rules.rules) {
        if ($rule.Origin -eq "OBSERVED") {
            if (-not $rule.Evidence -or -not (Test-Path $rule.Evidence.path)) {
                Add-Failure "$($rule.ID): OBSERVED rule cites missing evidence path '$($rule.Evidence.path)'."
            }
            if ($rule.Evidence.snippet -match '\.\.\.') {
                Add-Failure "$($rule.ID): evidence snippet contains ellipses and cannot be drift-verified."
            }
        }
    }
}

# Single authoritative sentinel verdict
if ($script:failures.Count -gt 0) {
    foreach ($f in $script:failures) {
        Write-Host "FAIL: $f" -ForegroundColor Red
    }
    Write-Output "RESULT: FAIL"
    exit 1
}

Write-Output "RESULT: PASS"