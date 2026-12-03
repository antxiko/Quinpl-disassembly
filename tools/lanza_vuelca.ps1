# lanza_vuelca.ps1 -nombre X: UN openMSX (Sony HB-F900, MSX2 japones a 60 Hz) con tools/omsx_vuelca.tcl y el
# guion de work/<nombre>/guion.txt (ver la sonda); deja los volcados en work/<nombre>/.
param([string]$nombre = "vuelca", [string]$maquina = "Sony_HB-F900")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/$nombre" | Out-Null
$env:MALAYA_DIR = "work/$nombre"
$args_ = @("-machine", $maquina, "-cart", "quinpl.rom", "-romtype", "ASCII8", "-script", "tools/omsx_vuelca.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/$nombre/fin.txt"
