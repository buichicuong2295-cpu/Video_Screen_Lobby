# Quay lai video demo lobby (game tu bam theo tools/offline/demo_tour.gd) roi ghep chu thich.
# Dung: powershell -ExecutionPolicy Bypass -File quay_demo.ps1 -Out <file moi.mp4> -Game <thu muc project> -Godot <godot_console.exe>  (khoang 2 phut)
param([Parameter(Mandatory)][string]$Out, [Parameter(Mandatory)][string]$Game,
      [Parameter(Mandatory)][string]$Godot)
if (Test-Path $Out) { throw "Da co file $Out, hay dat ten moi" }
$tmp = Join-Path $env:TEMP ("demo_" + (Get-Date -Format yyyyMMdd_HHmmss)); New-Item -ItemType Directory $tmp | Out-Null
$cfg = Join-Path $Game "override.cfg"
if (Test-Path $cfg) { throw "Da co $cfg, kiem tra truoc khi quay" }
[IO.File]::WriteAllText($cfg, "[display]`nwindow/size/window_width_override=640`nwindow/size/window_height_override=1136`n")
[Console]::OutputEncoding = New-Object Text.UTF8Encoding $false  # log tieng Viet cua game la UTF-8
try { & $Godot --path $Game --write-movie "$tmp\tour.avi" --fixed-fps 24 res://tools/offline/demo_tour.tscn | Out-File "$tmp\tour.txt" -Encoding utf8 }
finally { Remove-Item $cfg }
$ff = "$PSScriptRoot\..\cong_cu_nen\ffmpeg.exe"; if (-not (Test-Path $ff)) { $ff = (Get-Command ffmpeg).Source }
node "$PSScriptRoot\dung_demo.js" $ff "$tmp\tour.txt" "$tmp\tour.avi" $Out
Remove-Item -Recurse $tmp
