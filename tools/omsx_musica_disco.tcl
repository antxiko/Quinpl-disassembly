# omsx_musica_disco.tcl - Una cancion de un modulo de musica del disquete en openMSX.
#
# Cuando el titulo pide su musica (b:57CB, pide_musica, volviendo a b:41B3) se pone en 0xA400 el modulo de
# $MUS_SECTOR (12 sectores del .dsk $MUS_DSK), 0xBC0C = $MUS_BC0C (0: el motor del PSG, como un MSX2+ sin
# MSX-MUSIC) y A = $MUS_N; las demas peticiones se desvian al `ret` de b:57D6.
# Apunta en $MUS_DIR/escrituras.txt (S, F en 0xA400, W del PSG, O del OPLL, como tools/omsx_musica.tcl) y graba el
# sonido en $MUS_DIR/sonido.wav. Para a los $MUS_SEGS segundos emulados desde la peticion.
set renderer none
set throttle off
set mute on
set ::dir $::env(MUS_DIR)
set ::n $::env(MUS_N)
set ::segs $::env(MUS_SEGS)
set ::sector $::env(MUS_SECTOR)
set ::bc0c $::env(MUS_BC0C)
file mkdir $::dir
set ::log {}
set ::pedidas 0
set ::reg 0
set ::opll 0
set f [open $::env(MUS_DSK) rb]
seek $f [expr {$::sector * 512}]
set ::modulo [read $f 6144]
close $f
debug set_watchpoint write_io 0xA0 {} { set ::reg [expr {$::wp_last_value & 0x0F}] }
debug set_watchpoint write_io 0xA1 {} { if {$::pedidas} { lappend ::log "W $::reg $::wp_last_value" } }
debug set_watchpoint write_io 0x7C {} { set ::opll $::wp_last_value }
debug set_watchpoint write_io 0x7D {} { if {$::pedidas} { lappend ::log "O $::opll $::wp_last_value" } }
debug set_bp 0xA400 {} { if {$::pedidas} { lappend ::log "F" } }
proc acaba {} {
    record stop
    set f [open [file join $::dir escrituras.txt] w]
    puts $f [join $::log "\n"]
    close $f
    exit
}
debug set_bp 0x57CB {[debug read memory 0x57CB] == 0x47 && [debug read memory 0x57CC] == 0x3A} {
    set sp [reg sp]
    set vuelta [expr {[debug read memory $sp] | ([debug read memory [expr {$sp + 1}]] << 8)}]
    if {$::pedidas == 0 && $vuelta != 0x41B3} { return }
    incr ::pedidas
    if {$::pedidas > 1} {
        reg pc 0x57D6
        return
    }
    debug write_block memory 0xA400 $::modulo
    debug write memory 0xBC0C $::bc0c
    reg a $::n
    lappend ::log "S $::n"
    record start -audioonly [file join [pwd] $::dir sonido.wav]
    after time $::segs acaba
}
after time 900 exit
