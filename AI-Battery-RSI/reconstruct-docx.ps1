$ErrorActionPreference = 'Stop'

$partDirectory = Join-Path $PSScriptRoot 'binary\docx-parts'
$outputFile = Join-Path $PSScriptRoot 'AI-Battery-RSI-Chinese-Review.docx'
$expectedSha256 = '1889C1CF1D44C6E38BF3531F1D855FE9CA233DC98D533874FC53FC113AA2095A'

$parts = Get-ChildItem -LiteralPath $partDirectory -Filter 'part-*' -File | Sort-Object Name
if ($parts.Count -eq 0) { throw "No DOCX parts found in $partDirectory" }

$output = [System.IO.File]::Create($outputFile)
try {
    foreach ($part in $parts) {
        $input = [System.IO.File]::OpenRead($part.FullName)
        try { $input.CopyTo($output) } finally { $input.Dispose() }
    }
} finally { $output.Dispose() }

$actualSha256 = (Get-FileHash -LiteralPath $outputFile -Algorithm SHA256).Hash
if ($actualSha256 -ne $expectedSha256) {
    throw "DOCX SHA256 mismatch. Expected $expectedSha256, got $actualSha256"
}

Write-Output "Reconstructed $outputFile"
Write-Output "SHA256 $actualSha256"
