$claudeConfigDir = $env:CLAUDE_CONFIG_DIR
if ($claudeConfigDir) {
    $credentialsFile = Join-Path $claudeConfigDir ".credentials.json"
} else {
    $credentialsFile = Join-Path $env:USERPROFILE ".claude\.credentials.json"
}

if (-not (Test-Path $credentialsFile)) {
    Write-Error "Error: Credentials file not found at $credentialsFile"
    exit 1
}

$credentials = Get-Content $credentialsFile -Raw | ConvertFrom-Json

if ($args[0] -eq "--save" -or $args[0] -eq "-s") {
    $outputFile = if ($args[1]) { $args[1] } else { "tokens.json" }
    $credentials.claudeAiOauth | ConvertTo-Json -Depth 10 | Out-File $outputFile
    Write-Host "Saved to: $outputFile"
} else {
    $credentials.claudeAiOauth | ConvertTo-Json -Depth 10
}
