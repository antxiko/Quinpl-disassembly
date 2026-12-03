# omsx_disco.tcl - sonda de openMSX para el disquete: en la llamada a PHYDIO del juego (0x8139, la de 0x813C) mira
# el sector que se pide (DE); si es uno de los de QUINPL_SECTORES, vuelca antes la VRAM (128 KB), los registros
# (R0-R46 y S#0-S#9) y la paleta en QUINPL_DIR/s<sector>.{vram,regs,pal}. Sale en QUINPL_FIN segundos.
set ::dir $::env(QUINPL_DIR)
set ::sectores $::env(QUINPL_SECTORES)
set renderer none
set throttle off
proc vuelca {nombre} {
    set f [open "$::dir/$nombre.vram" wb]
    puts -nonewline $f [debug read_block VRAM 0 131072]
    close $f
    set f [open "$::dir/$nombre.regs" w]
    for {set r 0} {$r < 47} {incr r} { puts -nonewline $f "[debug read {VDP regs} $r] " }
    puts $f ""
    close $f
    set f [open "$::dir/$nombre.pal" wb]
    puts -nonewline $f [debug read_block {VDP palette} 0 32]
    close $f
}
set ::log [open "$::dir/lecturas.txt" w]
proc lectura {} {
    set de [reg DE]
    puts $::log [format "%X %X" $de [reg HL]]
    flush $::log
    if {[lsearch -exact $::sectores [format %X $de]] >= 0} {
        # la primera vez s<sector>; las siguientes s<sector>_2, _3... (el mismo sector se lee varias veces)
        set k [format s%X $de]
        if {[info exists ::visto($k)]} { incr ::visto($k); vuelca "${k}_$::visto($k)" } else { set ::visto($k) 1; vuelca $k }
    }
}
debug set_bp 0x8139 {} lectura
after time $::env(QUINPL_FIN) { vuelca fin; puts $::log [format "PC %X" [reg PC]]; close $::log; exit }
