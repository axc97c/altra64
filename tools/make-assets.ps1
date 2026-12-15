# Generates plain replacements for Altra64's splash, background and startup sound.
# Output: res/filesystem/sprites/{splash,background}.sprite and res/filesystem/sounds/ed64_mono.wav (+ PNG previews in bin/).
# Sprite format (libdragon): u16 width, u16 height, u8 bitdepth=4, u8 format=0,
# u8 hslices, u8 vslices (big-endian), then raw RGBA8888 pixels.
Add-Type -AssemblyName System.Drawing
$res = Join-Path $PSScriptRoot '../res/filesystem'
$build = Join-Path $PSScriptRoot '../bin'
New-Item -ItemType Directory -Force $build | Out-Null

function New-Screen([string[]]$lines) {
    $bmp = [System.Drawing.Bitmap]::new(320, 240)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.TextRenderingHint = 'AntiAliasGridFit'
    $rect = [System.Drawing.Rectangle]::new(0, 0, 320, 240)
    $brush = [System.Drawing.Drawing2D.LinearGradientBrush]::new($rect,
        [System.Drawing.Color]::FromArgb(36, 40, 48), [System.Drawing.Color]::FromArgb(18, 20, 24), 90)
    $g.FillRectangle($brush, $rect)
    if ($lines) {
        $fmt = [System.Drawing.StringFormat]::new(); $fmt.Alignment = 'Center'
        $g.DrawString($lines[0], [System.Drawing.Font]::new('Segoe UI', 15, [System.Drawing.FontStyle]::Bold),
            [System.Drawing.Brushes]::White, [System.Drawing.RectangleF]::new(0, 96, 320, 32), $fmt)
        $g.DrawString($lines[1], [System.Drawing.Font]::new('Segoe UI', 9),
            [System.Drawing.SolidBrush]::new([System.Drawing.Color]::FromArgb(150, 156, 168)),
            [System.Drawing.RectangleF]::new(0, 124, 320, 20), $fmt)
    }
    $g.Dispose()
    return $bmp
}

function Save-Sprite($bmp, [string]$name) {
    $bmp.Save((Join-Path $build "$name.png"))
    $out = [System.IO.MemoryStream]::new()
    # Header matches Altra64's stock 320x240 sprites (2x2 slices).
    $out.Write([byte[]](1, 64, 0, 240, 4, 0, 2, 2), 0, 8)
    for ($y = 0; $y -lt 240; $y++) {
        for ($x = 0; $x -lt 320; $x++) {
            $c = $bmp.GetPixel($x, $y)
            $out.Write([byte[]]($c.R, $c.G, $c.B, 255), 0, 4)
        }
    }
    [System.IO.File]::WriteAllBytes((Join-Path $res "sprites/$name.sprite"), $out.ToArray())
}

Save-Sprite (New-Screen @('RETRO AUTOMATION', 'N64 launcher')) 'splash'
Save-Sprite (New-Screen $null) 'background'

# Startup sound: two short sine notes with a decay, 44.1 kHz mono 16-bit like the original.
$rate = 44100
$samples = [System.Collections.Generic.List[int16]]::new()
foreach ($note in @(@(660, 0.12), @(990, 0.35))) {
    $n = [int]($rate * $note[1])
    for ($i = 0; $i -lt $n; $i++) {
        $t = $i / $rate
        $env = [Math]::Exp(-6 * $t / $note[1]) * [Math]::Min(1, $i / 200)
        $samples.Add([int16](9000 * $env * [Math]::Sin(2 * [Math]::PI * $note[0] * $t)))
    }
}
$data = [byte[]]::new($samples.Count * 2)
[Buffer]::BlockCopy($samples.ToArray(), 0, $data, 0, $data.Length)
$w = [System.IO.BinaryWriter]::new([System.IO.File]::Create((Join-Path $res 'sounds/ed64_mono.wav')))
$w.Write([Text.Encoding]::ASCII.GetBytes('RIFF')); $w.Write([int](36 + $data.Length))
$w.Write([Text.Encoding]::ASCII.GetBytes('WAVEfmt ')); $w.Write([int]16)
$w.Write([int16]1); $w.Write([int16]1); $w.Write([int]$rate); $w.Write([int]($rate * 2))
$w.Write([int16]2); $w.Write([int16]16)
$w.Write([Text.Encoding]::ASCII.GetBytes('data')); $w.Write([int]$data.Length); $w.Write($data)
$w.Close()
