param(
  [int]$StartClip = 6,
  [int]$EndClip = 30
)

$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path -LiteralPath (Get-Location)
$cli = Join-Path $env:USERPROFILE ".codex\skills\.system\imagegen\scripts\image_gen.py"
$authPath = Join-Path $env:USERPROFILE ".codex\auth.json"
$promptDir = Join-Path $repoRoot "tmp\imagegen\identity_v2_prompts"
$outDir = Join-Path $repoRoot "output\imagegen\sad_identity_v2_03_30"
$videoRoot = Get-ChildItem -LiteralPath $repoRoot -Directory |
  Where-Object {
    $hasStart = Test-Path -LiteralPath (Join-Path $_.FullName "06\04.png")
    $hasEnd = Test-Path -LiteralPath (Join-Path $_.FullName "30\04.png")
    $hasStart -and $hasEnd
  } |
  Select-Object -First 1 -ExpandProperty FullName
$referenceImage = Get-ChildItem -LiteralPath $repoRoot -Recurse -File -Filter "ChatGPT Image*05_56_24.png" |
  Select-Object -First 1 -ExpandProperty FullName

if (-not $videoRoot) {
  throw "Could not locate the video storyboard folder containing 06\04.png and 30\04.png."
}

if (-not $referenceImage) {
  throw "Could not locate the 3D character reference image."
}

if (-not $env:OPENAI_API_KEY) {
  $rawAuth = Get-Content -Raw -LiteralPath $authPath
  $match = [regex]::Matches($rawAuth, "sk-[A-Za-z0-9_\-]+") |
    Sort-Object { $_.Value.Length } -Descending |
    Select-Object -First 1
  if ($match) {
    $env:OPENAI_API_KEY = $match.Value
  }
}

if (-not $env:OPENAI_API_KEY) {
  throw "OPENAI_API_KEY is not set and no sk-like API key was found in ~/.codex/auth.json."
}

New-Item -ItemType Directory -Force -Path $outDir | Out-Null

for ($clip = $StartClip; $clip -le $EndClip; $clip++) {
  $clipStr = "{0:D2}" -f $clip
  $sticker = Join-Path $videoRoot "$clipStr\04.png"
  if (-not (Test-Path -LiteralPath $sticker)) {
    throw "Missing sticker reference: $sticker"
  }

  for ($frame = 1; $frame -le 3; $frame++) {
    $frameStr = "{0:D2}" -f $frame
    $promptFile = Join-Path $promptDir "${clipStr}_${frameStr}.txt"
    $out = Join-Path $outDir "${clipStr}_${frameStr}-V2.png"

    if (-not (Test-Path -LiteralPath $promptFile)) {
      throw "Missing prompt file: $promptFile"
    }

    if (Test-Path -LiteralPath $out) {
      Write-Host "Skipping existing ${clipStr}_${frameStr}-V2.png"
      continue
    }

    Write-Host "Generating ${clipStr}_${frameStr}-V2.png"
    python $cli edit `
      --image $referenceImage `
      --image $sticker `
      --prompt-file $promptFile `
      --size 1024x1536 `
      --quality medium `
      --output-format png `
      --out $out `
      --no-augment
  }
}

Write-Host "Done V2 range $StartClip-$EndClip."
