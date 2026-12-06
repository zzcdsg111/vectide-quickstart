param(
  [Parameter(Mandatory=$true)][string]$ApiKey,
  [string]$Model = "deepseek-v4-pro-0813",
  [string]$SmallModel = "deepseek-v4.1-flash-1017"
)
$dir = Join-Path $HOME ".claude"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$cfgPath = Join-Path $dir "settings.json"
$obj = @{
  skipWebFetchPreflight = $true
  env = @{
    ANTHROPIC_BASE_URL = "https://vectide.cn"
    ANTHROPIC_AUTH_TOKEN = $ApiKey
    ANTHROPIC_MODEL = $Model
    ANTHROPIC_SMALL_FAST_MODEL = $SmallModel
  }
}
$obj | ConvertTo-Json -Depth 4 | Set-Content -Path $cfgPath -Encoding UTF8
Write-Host "OK: Wrote $cfgPath (Model=$Model). Run 'claude' to start!" -ForegroundColor Green
