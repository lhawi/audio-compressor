# Batch compress audio (MP3/OGG/FLAC/WAV) -> AAC (.m4a), mono
# Penggunaan:
#   .\compress_audio.ps1 -InputDir .\audio_asli -OutputDir .\audio_hasil -Bitrate 24k
#
# Butuh ffmpeg terinstall: winget install ffmpeg

param(
    [string]$InputDir = ".\input",
    [string]$OutputDir = ".\output",
    [string]$Bitrate = "24k"
)

if (-not (Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

$totalOrig = 0
$totalNew = 0
$count = 0

$extensions = @("*.mp3", "*.ogg", "*.flac", "*.wav", "*.m4a")

foreach ($ext in $extensions) {
    Get-ChildItem -Path $InputDir -Filter $ext | ForEach-Object {
        $inFile = $_.FullName
        $name = $_.BaseName
        $outFile = Join-Path $OutputDir "$name.m4a"

        ffmpeg -y -i "$inFile" -ac 1 -c:a aac -b:a $Bitrate -movflags +faststart "$outFile" -loglevel error

        $origSize = (Get-Item $inFile).Length
        $newSize = (Get-Item $outFile).Length
        $totalOrig += $origSize
        $totalNew += $newSize
        $count++

        $origKB = [math]::Round($origSize / 1KB)
        $newKB = [math]::Round($newSize / 1KB)
        Write-Host ("{0,-30} {1,8} KB -> {2,8} KB" -f $name, $origKB, $newKB)
    }
}

Write-Host "----------------------------------------"
Write-Host "Total file  : $count"
Write-Host ("Ukuran asli : {0} MB" -f [math]::Round($totalOrig / 1MB, 2))
Write-Host ("Ukuran baru : {0} MB" -f [math]::Round($totalNew / 1MB, 2))
if ($totalOrig -gt 0) {
    $saved = [math]::Round((($totalOrig - $totalNew) / $totalOrig) * 100)
    Write-Host "Penghematan : $saved%"
}
