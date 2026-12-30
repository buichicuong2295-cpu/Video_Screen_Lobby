# Nen 4 doan video lobby cho game: .ogv (Godot) va .mp4 (engine doc duoc H.264), khong tieng.
# Dung: powershell -ExecutionPolicy Bypass -File nen_video.ps1 -In <thu muc video goc> -Out <thu muc moi> [-Width 640]
#   -Width 480: nguon 480p; -Width 640: nguon 1080p (vua khung game 640x1136)
param([string]$In, [string]$Out, [int]$Width = 480, [string]$Name = "lobby_normal", [double]$OgvQ = 5, [int]$Crf = 28,
      [double]$ExitStart = 2.8, [double]$ExitLen = 3.0, [double]$ExitSpeed = 1.8)
$ff = Join-Path $PSScriptRoot "ffmpeg.exe"
if (-not (Test-Path $ff)) { $ff = (Get-Command ffmpeg -ErrorAction Stop).Source }  # dung ffmpeg cai san
$ci = [Globalization.CultureInfo]::InvariantCulture
New-Item -ItemType Directory -Force "$Out\ogv", "$Out\mp4" | Out-Null
$clips = @(@("intro", "video_can.mp4"), @("idle", "video_cho_1.mp4"), @("sleepy", "video_cho_2.mp4"), @("exit", "video_out.mp4"))
$height = -2  # giu dung ti le cua video goc
$jobs = @()
foreach ($c in $clips) {
    $src = Join-Path $In $c[1]
    $pre = @(); $time = "fps=24,"
    if ($c[0] -eq "exit") {  # chi lay luc boi ra khoi man hinh, tang toc
        $pre = @("-ss", $ExitStart.ToString($ci), "-t", $ExitLen.ToString($ci))
        $time = "setpts=(PTS-STARTPTS)/" + $ExitSpeed.ToString($ci) + ",fps=30,"
    }
    $scale = "scale=${Width}:${height}:flags=lanczos"
    $dn = "hqdn3d=1.5:1.5:6:6"
    # Theora luon duoc giai ma theo bt601: doi tu bt709, neu khong mau bi lech
    $a = @("-v", "error", "-y") + $pre + @("-i", "`"$src`"", "-an", "-vf", "${time}${scale}:in_color_matrix=bt709:out_color_matrix=bt601,setsar=1,$dn",
        "-c:v", "libtheora", "-q:v", $OgvQ.ToString($ci), "-g", "256", "-pix_fmt", "yuv420p", "`"$Out\ogv\${Name}_$($c[0]).ogv`"")
    $jobs += Start-Process $ff -ArgumentList $a -NoNewWindow -PassThru
    $b = @("-v", "error", "-y") + $pre + @("-i", "`"$src`"", "-an", "-vf", "${time}${scale},setsar=1,$dn", "-c:v", "libx264", "-preset", "veryslow",
        "-tune", "animation", "-crf", "$Crf", "-pix_fmt", "yuv420p", "-colorspace", "bt709", "-color_primaries", "bt709", "-color_trc", "bt709",
        "-threads", "3", "-movflags", "+faststart", "`"$Out\mp4\${Name}_$($c[0]).mp4`"")
    $jobs += Start-Process $ff -ArgumentList $b -NoNewWindow -PassThru
}
$jobs | ForEach-Object { $_.WaitForExit() }
# khung dau cua doan chao, hien trong luc video dang mo
& $ff -v error -y -i (Join-Path $In "video_can.mp4") -frames:v 1 -vf "scale=${Width}:${height}:flags=lanczos:in_color_matrix=bt709" -c:v libwebp -quality 80 "$Out\ogv\${Name}_poster.webp"
Copy-Item "$Out\ogv\${Name}_poster.webp" "$Out\mp4\"
foreach ($d in "ogv", "mp4") {
    $f = Get-ChildItem "$Out\$d"
    $f | ForEach-Object { "{0,-28} {1,6:N0} KB" -f $_.Name, ($_.Length / 1KB) }
    "{0}: tong {1:N2} MB" -f $d, (($f | Measure-Object Length -Sum).Sum / 1MB)
}
