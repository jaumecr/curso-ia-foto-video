# Copias pequeñas de una galería, sin tocar los originales (Windows).
# Uso: powershell -ExecutionPolicy Bypass -File miniaturas.ps1 "<carpeta de la galería>" "<carpeta de miniaturas>"
param([string]$Origen, [string]$Destino)
Add-Type -AssemblyName System.Drawing
New-Item -ItemType Directory -Force -Path $Destino | Out-Null
$lista = Join-Path $Destino 'lista.txt'; Set-Content -LiteralPath $lista -Value '' -Encoding UTF8
$n = 0; $fallos = 0
Get-ChildItem -LiteralPath $Origen -Recurse -File | Where-Object { $_.Extension -match '^\.(jpe?g|png|tiff?)$' } | ForEach-Object {
  try {
    $rel = $_.FullName.Substring($Origen.TrimEnd('\').Length + 1)
    $nombre = ($rel -replace '[\\/]', '_'); $nombre = [IO.Path]::ChangeExtension($nombre, '.jpg')
    $img = [System.Drawing.Image]::FromFile($_.FullName)
    $hora = ''
    try { $p = $img.GetPropertyItem(36867); $hora = [Text.Encoding]::ASCII.GetString($p.Value).Trim([char]0) } catch {}
    $esc = [Math]::Min(1.0, 800 / [Math]::Max($img.Width, $img.Height))
    $w = [int]($img.Width * $esc); $h = [int]($img.Height * $esc)
    $bmp = New-Object System.Drawing.Bitmap $w, $h
    $g = [System.Drawing.Graphics]::FromImage($bmp); $g.InterpolationMode = 'HighQualityBicubic'
    $g.DrawImage($img, 0, 0, $w, $h)
    $bmp.Save((Join-Path $Destino $nombre), [System.Drawing.Imaging.ImageFormat]::Jpeg)
    $g.Dispose(); $bmp.Dispose(); $img.Dispose()
    Add-Content -LiteralPath $lista -Value "$nombre`t$rel`t$hora" -Encoding UTF8; $n++
  } catch { $fallos++ }
}
Write-Output "Hechas: $n · Fallos: $fallos · Lista: $lista"
