# omsx_demos.tcl - Las cuatro demos del cartucho en openMSX: cada vez que la demo lee su byte de pulsaciones
# (b0:5781, `ld hl,(0xE007)`, uno cada 16 cuadros) apunta "P fase Y X" (0xE010, y el jugador 1: 0xE70A, 0xE70B) en
# $DEMO_DIR/demos.txt; "D" cuando una demo empieza (0xE005 pasa a 1). Sale tras la cuarta o a los 600 s.
set renderer none
set throttle off
set mute on
set ::dir $::env(DEMO_DIR)
file mkdir $::dir
set ::f [open [file join $::dir demos.txt] w]
set ::hechas 0
set ::en 0
debug set_bp 0x5781 {[debug read memory 0x5781] == 0x2A && [debug read memory 0x5782] == 0x07} {
    if {!$::en} { puts $::f "D"; set ::en 1 }
    puts $::f "P [debug read memory 0xE010] [debug read memory 0xE70A] [debug read memory 0xE70B] [machine_info time]"
}
debug set_watchpoint write_mem 0xE005 {} {
    if {$::wp_last_value == 0 && $::en} {
        puts $::f "F [machine_info time]"
        set ::en 0
        incr ::hechas
        if {$::hechas == 4} { close $::f; exit }
    }
}
after time 600 { close $::f; exit }
