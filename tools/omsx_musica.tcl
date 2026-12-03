# omsx_musica.tcl - Una cancion del cartucho en openMSX: sus escrituras al PSG y al OPLL y su sonido.
#
# El titulo pide la musica 1 por b0:587F (pide_musica, `ld b,a` = 0x47): esa primera peticion se cambia por
# $MUS_N y las siguientes se desvian al `ret` de b0:588A, asi suena entera sin que otra la pise.
# Apunta en $MUS_DIR/escrituras.txt:
#   S n     la peticion (y ahi empieza la grabacion del sonido: $MUS_DIR/sonido.wav)
#   F       cada llamada al motor (b14:6000 = 3A 0C E0, la interrupcion b0:55CB)
#   W r v   cada escritura al PSG (puertos 0xA0 / 0xA1)
#   O r v   cada escritura al OPLL (puertos 0x7C / 0x7D)
# Para a los $MUS_SEGS segundos emulados desde la peticion.
set renderer none
set throttle off
set mute on
set ::dir $::env(MUS_DIR)
set ::n $::env(MUS_N)
set ::segs $::env(MUS_SEGS)
file mkdir $::dir
set ::log {}
set ::pedidas 0
set ::reg 0
set ::opll 0
debug set_watchpoint write_io 0xA0 {} { set ::reg [expr {$::wp_last_value & 0x0F}] }
debug set_watchpoint write_io 0xA1 {} { if {$::pedidas} { lappend ::log "W $::reg $::wp_last_value" } }
debug set_watchpoint write_io 0x7C {} { set ::opll $::wp_last_value }
debug set_watchpoint write_io 0x7D {} { if {$::pedidas} { lappend ::log "O $::opll $::wp_last_value" } }
debug set_bp 0x6000 {[debug read memory 0x6000] == 0x3A && [debug read memory 0x6001] == 0x0C && [debug read memory 0x6002] == 0xE0} {
    if {$::pedidas} { lappend ::log "F" }
}
proc acaba {} {
    record stop
    set f [open [file join $::dir escrituras.txt] w]
    puts $f [join $::log "\n"]
    close $f
    exit
}
debug set_bp 0x587F {[debug read memory 0x587F] == 0x47 && [debug read memory 0x5880] == 0x3A} {
    incr ::pedidas
    if {$::pedidas > 1} {
        reg pc 0x588A
        return
    }
    reg a $::n
    lappend ::log "S $::n"
    record start -audioonly [file join [pwd] $::dir sonido.wav]
    after time $::segs acaba
}
after time 600 exit
