# lanza_psg.ps1 -nombre psg_04 -siempre 4 [-segs 90]: UN openMSX (Sony HB-F900, MSX2 japones a 60 Hz) con
# tools/omsx_psg.tcl: lo que el juego escribe de verdad en el PSG, en work/<nombre>/psg.txt. La primera peticion de
# cancion (la 0 que pide el titulo) se cambia por -siempre y las demas se desvian a un `ret` (b0:4A14).
param([string]$nombre = "psg", [string]$segs = "90", [string]$siempre = "", [string]$maquina = "Sony_HB-F900")
$raiz = Split-Path -Parent $PSScriptRoot
Set-Location $raiz
New-Item -ItemType Directory -Force "work/$nombre" | Out-Null
$env:PSG_OUT = "work/$nombre"
$env:PSG_FIN = $segs
$env:PSG_SIEMPRE = $siempre
# el motor en el banco 0 (siempre puesto): el cuadro b0:4634 (`ld ix`, 0xDD = 221) y la cancion b0:497E (`push ix`)
$env:PSG_FRAME = "0x4634"
$env:PSG_FRAME_BYTE = "221"
$env:PSG_PIDE = "0x497E"
$env:PSG_PIDE_BYTE = "221"
$env:PSG_MRAM = "53024 134"
$env:PSG_PIDE_NO = ""
$env:PSG_TECLAS = "0:0x00"
$env:PSG_SOLO = "0x4A14"
Remove-Item Env:PSG_INIT -ErrorAction SilentlyContinue
$args_ = @("-machine", $maquina, "-cart", "quinpl.rom", "-romtype", "ASCII8", "-script", "tools/omsx_psg.tcl")
Start-Process -FilePath "C:\Program Files\openMSX\openmsx.exe" -ArgumentList $args_ -Wait -WindowStyle Minimized
"hecho" | Out-File -Encoding ascii "work/$nombre/fin.txt"
