# Copia comprobada (Windows). No borra NUNCA nada, ni en el origen ni en el destino.
#
#   powershell -ExecutionPolicy Bypass -File copia.ps1 copiar    "<origen>" "<destino>"
#   powershell -ExecutionPolicy Bypass -File copia.ps1 comprobar "<origen>" "<destino>"
#
# Mismas reglas que copia.sh: se salta lo que ya está igual, no pisa un archivo distinto con
# el mismo nombre (guarda « (2)»), comprueba cada copia con una huella (entera si pesa menos
# de 64 MB; si no, tres trozos de 8 MB y el tamaño) y deja un informe de texto.
param([string]$Modo, [string]$Origen, [string]$Destino)
$ErrorActionPreference = 'Stop'
if (-not $Modo -or -not $Origen -or -not $Destino) { Write-Output 'Uso: copia.ps1 copiar|comprobar "<origen>" "<destino>"'; exit 2 }
$Origen = $Origen.TrimEnd('\'); $Destino = $Destino.TrimEnd('\')
if (-not (Test-Path -LiteralPath $Origen -PathType Container)) { Write-Output "No encuentro la carpeta de origen: $Origen"; exit 2 }
if ($Modo -eq 'comprobar' -and -not (Test-Path -LiteralPath $Destino -PathType Container)) { Write-Output "No encuentro la carpeta de destino: $Destino"; exit 2 }

$TROZO = 8MB; $PEQUE = 64MB
$sha = [System.Security.Cryptography.SHA1]::Create()
function Huella([string]$ruta) {
  $fs = [System.IO.File]::OpenRead($ruta)
  try {
    $t = $fs.Length
    if ($t -le $PEQUE) { $h = $sha.ComputeHash($fs) }
    else {
      $ms = New-Object System.IO.MemoryStream
      $buf = New-Object byte[] $TROZO
      foreach ($pos in @(0, ([math]::Floor(($t / 2) / $TROZO) * $TROZO), ([math]::Floor(($t - $TROZO) / $TROZO) * $TROZO))) {
        $fs.Position = $pos; $n = $fs.Read($buf, 0, $TROZO); $ms.Write($buf, 0, $n)
      }
      $tb = [Text.Encoding]::ASCII.GetBytes("$t"); $ms.Write($tb, 0, $tb.Length)
      $h = $sha.ComputeHash($ms.ToArray()); $ms.Dispose()
    }
    return ([BitConverter]::ToString($h) -replace '-', '')
  } finally { $fs.Dispose() }
}
function Igual([string]$a, [string]$b) {
  if (-not (Test-Path -LiteralPath $b -PathType Leaf)) { return $false }
  if ((Get-Item -LiteralPath $a).Length -ne (Get-Item -LiteralPath $b).Length) { return $false }
  return ((Huella $a) -eq (Huella $b))
}

$archivos = Get-ChildItem -LiteralPath $Origen -Recurse -File -Force |
  Where-Object { -not $_.Name.StartsWith('.') -and $_.FullName -notmatch '\\System Volume Information\\' }
$ahora = Get-Date -Format 'yyyy-MM-dd HH.mm.ss'

if ($Modo -eq 'copiar') {
  $necesita = 0
  foreach ($f in $archivos) {
    $d = Join-Path $Destino ($f.FullName.Substring($Origen.Length + 1))
    if (-not (Test-Path -LiteralPath $d -PathType Leaf) -or (Get-Item -LiteralPath $d).Length -ne $f.Length) { $necesita += $f.Length }
  }
  $existe = $Destino; while (-not (Test-Path -LiteralPath $existe)) { $existe = Split-Path $existe -Parent }
  $libre = (Get-PSDrive -Name ((Resolve-Path -LiteralPath $existe).Path.Substring(0, 1))).Free
  if ($necesita -gt $libre) { Write-Output ("NO CABE: hacen falta {0} MB y en el destino quedan {1} MB. No he copiado nada." -f [int]($necesita / 1MB), [int]($libre / 1MB)); exit 3 }
  New-Item -ItemType Directory -Force -Path $Destino | Out-Null
}
# Los informes no se dejan dentro de lo copiado: van a «MI ASISTENTE\INFORMES DE COPIA».
$carpetaInformes = Join-Path $HOME 'MI ASISTENTE\INFORMES DE COPIA'
try { New-Item -ItemType Directory -Force -Path $carpetaInformes | Out-Null } catch { $carpetaInformes = $env:TEMP }
$etiqueta = Split-Path $Origen -Leaf; if (-not $etiqueta) { $etiqueta = $Origen.Substring(0, 1) }
if ($Modo -eq 'copiar') { $informe = Join-Path $carpetaInformes "$ahora COPIA $etiqueta.txt" }
else { $informe = Join-Path $carpetaInformes "$ahora COMPROBACIÓN $etiqueta.txt" }
Write-Output ("Archivos a revisar: {0}" -f @($archivos).Count)
$lineas = New-Object System.Collections.Generic.List[string]
$total = 0; $iguales = 0; $copiados = 0; $renombrados = 0; $faltan = 0; $distintos = 0; $fallos = 0

foreach ($f in $archivos) {
  $rel = $f.FullName.Substring($Origen.Length + 1); $d = Join-Path $Destino $rel; $total++
  if ($total % 50 -eq 0) { Write-Output ("… {0} de {1}" -f $total, @($archivos).Count) }
  try {
    if (Igual $f.FullName $d) { $iguales++; continue }
    if ($Modo -eq 'comprobar') {
      if (Test-Path -LiteralPath $d) { $distintos++; $lineas.Add("DISTINTO  $rel") } else { $faltan++; $lineas.Add("FALTA     $rel") }
      continue
    }
    $final = $d
    if (Test-Path -LiteralPath $d) {
      $base = [IO.Path]::Combine([IO.Path]::GetDirectoryName($d), [IO.Path]::GetFileNameWithoutExtension($d)); $ext = [IO.Path]::GetExtension($d)
      $n = 2; while (Test-Path -LiteralPath "$base ($n)$ext") { $n++ }
      $final = "$base ($n)$ext"; $renombrados++
      $lineas.Add("YA HABÍA UNO DISTINTO CON ESE NOMBRE, guardado como: " + $final.Substring($Destino.Length + 1))
    }
    New-Item -ItemType Directory -Force -Path ([IO.Path]::GetDirectoryName($final)) | Out-Null
    Copy-Item -LiteralPath $f.FullName -Destination $final
    (Get-Item -LiteralPath $final).LastWriteTime = $f.LastWriteTime
    if (Igual $f.FullName $final) { $copiados++ } else { $fallos++; $lineas.Add("FALLO AL COPIAR  $rel") }
  } catch { $fallos++; $lineas.Add("FALLO  $rel  ($($_.Exception.Message))") }
}

if ($Modo -eq 'copiar') {
  $resumen = "Copia $ahora · $Origen → $Destino · archivos: $total · ya estaban: $iguales · copiados y comprobados: $copiados · guardados con otro nombre: $renombrados · fallos: $fallos"
} else {
  $resumen = "Comprobación $ahora · $Origen contra $Destino · archivos: $total · iguales: $iguales · faltan: $faltan · distintos: $distintos"
}
Set-Content -LiteralPath $informe -Value (@($resumen, '') + $lineas) -Encoding UTF8
Write-Output $resumen
Write-Output "Informe: $informe"
if (($fallos + $faltan + $distintos) -eq 0) { Write-Output 'TODO BIEN'; exit 0 } else { Write-Output 'HAY COSAS QUE MIRAR'; exit 1 }
