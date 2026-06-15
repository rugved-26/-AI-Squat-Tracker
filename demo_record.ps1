<#
PowerShell helper to record a short demo using ffmpeg.
This script attempts to record the desktop and a webcam device to `demo.mp4`.

Usage (PowerShell):
  .\demo_record.ps1 -DurationSeconds 30 -Output demo.mp4

Notes:
- Requires `ffmpeg` to be installed and available on PATH.
- Camera device name may vary; the script will prompt for a dshow device name.
#>
param(
    [int]$DurationSeconds = 30,
    [string]$Output = "demo.mp4"
)

Write-Host "Demo recorder (ffmpeg)" -ForegroundColor Cyan

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
    Write-Error "ffmpeg not found in PATH. Install ffmpeg and re-run this script."; exit 1
}

$camName = Read-Host "Enter webcam dshow device name (leave blank for default)"
if ([string]::IsNullOrWhiteSpace($camName)) {
    # Try a common default name; user can change if it fails
    $camArg = "video=Integrated Camera"
} else {
    $camArg = "video=$camName"
}

Write-Host "Recording for $DurationSeconds seconds to $Output..." -ForegroundColor Green

# Desktop capture via gdigrab, webcam via dshow. Change as needed for your system.
$ffmpegArgs = "-y -f gdigrab -framerate 30 -i desktop -f dshow -i \"$camArg\" -t $DurationSeconds -c:v libx264 -preset veryfast -crf 23 -c:a aac \"$Output\""

Write-Host "Running: ffmpeg $ffmpegArgs"
cmd /c "ffmpeg $ffmpegArgs"

Write-Host "Finished recording. Output: $Output" -ForegroundColor Cyan
