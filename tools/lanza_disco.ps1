# lanza_disco.ps1: UN openMSX (Panasonic FS-A1WSX, MSX2+) con el disquete y tools/omsx_disco.tcl; volcados en work/omsx_disco
param([string]$sectores = "280 2F0 360", [int]$fin = 90, [string]$maquina = "Panasonic_FS-A1WSX")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/omsx_disco" | Out-Null
$env:QUINPL_DIR = "work/omsx_disco"
$env:QUINPL_SECTORES = $sectores
$env:QUINPL_FIN = "$fin"
$args_ = @("-machine", $maquina, "-diska", "disk/quinpl.dsk", "-script", "tools/omsx_disco.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -WorkingDirectory $raiz -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/omsx_disco/fin.txt"
