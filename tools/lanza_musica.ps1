# lanza_musica.ps1 -n 2 -segs 70 -maquina Sony_HB-F900 -nombre psg_02
# UN openMSX con tools/omsx_musica.tcl: la cancion n del cartucho, sus escrituras y su sonido en work/musica/<nombre>.
# PSG: Sony_HB-F900 (MSX2 japones, 60 Hz, sin MSX-MUSIC). FM: Panasonic_FS-A1GT (lleva MSX-MUSIC).
param([string]$n = "1", [string]$segs = "30", [string]$maquina = "Sony_HB-F900", [string]$nombre = "psg_01")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
$env:MUS_DIR = "work/musica/$nombre"
$env:MUS_N = $n
$env:MUS_SEGS = $segs
New-Item -ItemType Directory -Force $env:MUS_DIR | Out-Null
$args_ = @("-machine", $maquina, "-cart", "quinpl.rom", "-romtype", "ASCII8", "-script", "tools/omsx_musica.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -WorkingDirectory $raiz -ArgumentList $args_ -Wait -WindowStyle Minimized
