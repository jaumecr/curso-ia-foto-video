# Mira el ordenador (Windows) y dice qué tiene y qué herramientas de foto, vídeo y audio hay.
# Solo mira: no instala, no cambia ni borra nada.
#   powershell -ExecutionPolicy Bypass -File mira-ordenador.ps1
$herr = Join-Path $HOME 'MI ASISTENTE\HERRAMIENTAS'

Write-Output 'ORDENADOR'
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpus = Get-CimInstance Win32_VideoController | ForEach-Object { $_.Name }
$disco = Get-PSDrive -Name ($env:SystemDrive.Substring(0, 1))
Write-Output ("- Sistema: {0} · {1} {2}" -f $os.Caption, $cs.Manufacturer, $cs.Model)
Write-Output ("- Procesador: {0} ({1} núcleos)" -f $cpu.Name.Trim(), $cpu.NumberOfLogicalProcessors)
Write-Output ("- Gráfica: {0}" -f ($gpus -join ', '))
Write-Output ("- Memoria: {0} GB" -f [math]::Round($cs.TotalPhysicalMemory / 1GB))
Write-Output ("- Disco del sistema: {0} GB libres de {1} GB" -f [math]::Round($disco.Free / 1GB), [math]::Round(($disco.Used + $disco.Free) / 1GB))
if ($gpus -match 'NVIDIA') { Write-Output '- Tiene gráfica NVIDIA: la IA local y el vídeo pueden ir rápidos.' }
elseif ($gpus -match 'Radeon|Arc') { Write-Output '- Tiene gráfica dedicada: el vídeo irá bien; la IA local, según el modelo.' }
else { Write-Output '- Gráfica integrada: todo funciona, pero la IA local y los vídeos 4K irán más lentos.' }
if ($disco.Free -lt 30GB) { Write-Output '- AVISO: queda poco disco libre. Las herramientas grandes y los proxies necesitan sitio.' }

Write-Output ''
Write-Output 'DISCOS CONECTADOS'
Get-PSDrive -PSProvider FileSystem | Where-Object { $_.Name -ne $env:SystemDrive.Substring(0, 1) -and ($_.Used + $_.Free) -gt 0 } | ForEach-Object {
  $carta = (Test-Path (Join-Path $_.Root 'DCIM')) -or (Test-Path (Join-Path $_.Root 'PRIVATE'))
  $tipo = if ($carta) { ' (TARJETA DE CÁMARA)' } else { '' }
  Write-Output ("- {0}: {1} GB libres de {2} GB{3}" -f $_.Root, [math]::Round($_.Free / 1GB), [math]::Round(($_.Used + $_.Free) / 1GB), $tipo)
}

Write-Output ''
Write-Output 'HERRAMIENTAS (✓ la tiene · ✗ no la tiene)'
function Busca([string]$nombre, [string]$para, [string[]]$extra) {
  $p = (Get-Command $nombre -ErrorAction SilentlyContinue | Select-Object -First 1).Source
  if (-not $p) { foreach ($r in @((Join-Path $herr "$nombre.exe"), (Join-Path $herr "bin\$nombre.exe")) + $extra) { if ($r -and (Test-Path $r)) { $p = $r; break } } }
  if ($p) { Write-Output "✓ $nombre — $para — $p" } else { Write-Output "✗ $nombre — $para" }
}
# Programas que llevan ffmpeg dentro (Shutter Encoder, HandBrake…): también vale. Mismo sitio para los dos.
$ffApp = Get-ChildItem -Path $env:ProgramFiles, ${env:ProgramFiles(x86)}, "$env:LOCALAPPDATA\Programs" -Recurse -Filter ffmpeg.exe -ErrorAction SilentlyContinue -Depth 5 |
  Where-Object { Test-Path (Join-Path $_.DirectoryName 'ffprobe.exe') } | Select-Object -First 1
$ffExtra = @(); $fpExtra = @()
if ($ffApp) { $ffExtra = @($ffApp.FullName); $fpExtra = @((Join-Path $ffApp.DirectoryName 'ffprobe.exe')) }
Busca 'ffmpeg' 'vídeo y audio: convertir, proxies, recortar, sacar fotogramas y audio' $ffExtra
Busca 'ffprobe' 'vídeo: leer duración, códec, resolución y fecha de un clip' $fpExtra
Busca 'exiftool' 'fotos y vídeos: leer cámara, objetivo, fecha y hora exactas, sacar la vista previa de un RAW' @()
Busca 'whisperfile' 'audio: pasar a texto discursos, votos y entrevistas, sin internet' @((Join-Path $herr 'whisperfile.exe'), (Join-Path $herr 'transcribefile.exe'))
Get-ChildItem -Path $herr -Recurse -Filter 'ggml-*.bin' -ErrorAction SilentlyContinue | ForEach-Object { Write-Output ("  · modelo de voz: {0} ({1} MB)" -f $_.Name, [math]::Round($_.Length / 1MB)) }
Busca 'winget' 'instalador oficial de Windows (sirve para instalar lo que falte)' @()
Busca 'robocopy' 'copias: copiar carpetas grandes (viene con Windows)' @()
Busca 'python' 'para programas más avanzados (opcional)' @()

Write-Output ''
Write-Output 'PROGRAMAS DE FOTO Y VÍDEO'
$apps = 'Lightroom', 'Premiere', 'Photoshop', 'Media Encoder', 'Capture One', 'DaVinci Resolve', 'Photo Mechanic', 'Aftershoot', 'Imagen', 'Shutter Encoder', 'Google Drive', 'Dropbox', 'WhatsApp', 'Claude'
$instalados = @(Get-ItemProperty 'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*', 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*' -ErrorAction SilentlyContinue | ForEach-Object { $_.DisplayName } | Where-Object { $_ })
foreach ($a in $apps) { $m = $instalados | Where-Object { $_ -like "*$a*" } | Select-Object -First 1; if ($m) { Write-Output "✓ $m" } }
