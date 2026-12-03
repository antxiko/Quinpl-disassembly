# lanza_musica_disco.ps1 -clase psg -k 5 -n 1 -segs 70
# UN openMSX (Panasonic FS-A1GT, MSX2+ con MSX-MUSIC) con el disquete y tools/omsx_musica_disco.tcl: la cancion n del
# modulo de musica k (psg: sectores 0x130 + 12 k, con 0xBC0C = 0; fm: 0x19C + 12 k) en work/musica/disco_<clase>_<k>_<n>.
param([string]$clase = "psg", [int]$k = 0, [int]$n = 1, [int]$segs = 30)
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
$env:MUS_DIR = "work/musica/disco_$($clase)_$($k)_$($n)"
$env:MUS_N = "$n"
$env:MUS_SEGS = "$segs"
$env:MUS_DSK = "disk/quinpl.dsk"
if ($clase -eq "psg") { $env:MUS_SECTOR = "$(0x130 + 12 * $k)"; $env:MUS_BC0C = "0" }
else { $env:MUS_SECTOR = "$(0x19C + 12 * $k)"; $env:MUS_BC0C = "128" }
New-Item -ItemType Directory -Force $env:MUS_DIR | Out-Null
$args_ = @("-machine", "Panasonic_FS-A1GT", "-diska", "disk/quinpl.dsk", "-script", "tools/omsx_musica_disco.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -WorkingDirectory $raiz -ArgumentList $args_ -Wait -WindowStyle Minimized
