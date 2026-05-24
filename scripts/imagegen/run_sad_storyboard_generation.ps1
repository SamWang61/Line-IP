param(
  [int]$Concurrency = 3,
  [string]$RepoRoot = ""
)

$ErrorActionPreference = "Stop"

if ($RepoRoot) {
  $repoRoot = Resolve-Path -LiteralPath $RepoRoot
} elseif (Test-Path -LiteralPath (Join-Path (Get-Location) "tmp\imagegen\sad_storyboard_03_30_prompts.jsonl")) {
  $repoRoot = Resolve-Path -LiteralPath (Get-Location)
} else {
  $repoRoot = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..\..")
}
$cli = Join-Path $env:USERPROFILE ".codex\skills\.system\imagegen\scripts\image_gen.py"
$jsonl = Join-Path $repoRoot "tmp\imagegen\sad_storyboard_03_30_prompts.jsonl"
$outDir = Join-Path $repoRoot "output\imagegen\sad_storyboards_03_30"
$videoRoot = Join-Path $repoRoot "貼圖影片"

if (-not $env:OPENAI_API_KEY) {
  $authPath = Join-Path $env:USERPROFILE ".codex\auth.json"
  if (Test-Path -LiteralPath $authPath) {
    $rawAuth = Get-Content -Raw -LiteralPath $authPath
    $match = [regex]::Matches($rawAuth, "sk-[A-Za-z0-9_\-]+") |
      Sort-Object { $_.Value.Length } -Descending |
      Select-Object -First 1
    if ($match) {
      $env:OPENAI_API_KEY = $match.Value
    }
  }
}

if (-not $env:OPENAI_API_KEY) {
  throw "OPENAI_API_KEY is not set and no sk-like API key was found in ~/.codex/auth.json."
}

New-Item -ItemType Directory -Force -Path $outDir | Out-Null

python $cli generate-batch `
  --input $jsonl `
  --out-dir $outDir `
  --concurrency $Concurrency `
  --max-attempts 3 `
  --fail-fast `
  --no-augment `
  --force

$generated = Get-ChildItem -LiteralPath $outDir -Filter "*.png" -File
if ($generated.Count -lt 84) {
  throw "Expected 84 generated PNG files, found $($generated.Count)."
}

for ($clip = 3; $clip -le 30; $clip++) {
  $clipDir = Join-Path $videoRoot ("{0:D2}" -f $clip)
  New-Item -ItemType Directory -Force -Path $clipDir | Out-Null

  for ($frame = 1; $frame -le 3; $frame++) {
    $source = Join-Path $outDir ("{0:D2}_{1:D2}.png" -f $clip, $frame)
    $dest = Join-Path $clipDir ("{0:D2}.png" -f $frame)
    if (-not (Test-Path -LiteralPath $source)) {
      throw "Missing generated frame: $source"
    }
    Copy-Item -LiteralPath $source -Destination $dest -Force
  }
}

Write-Host "Done. Generated frames 01-03 copied into 貼圖影片\03 through 貼圖影片\30."
