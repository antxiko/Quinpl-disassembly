# omsx_vuelca.tcl - sonda de openMSX: sigue un guion de teclas por cuadros (VDP) y vuelca lo que se pide.
# MALAYA_DIR: carpeta de salida, con el guion en guion.txt: "cuadro accion ..." separados por ';' o lineas:
#   N k FILA BIT CUADROS   pulsa la tecla (fila, bit) en el cuadro N durante CUADROS cuadros
#   N v NOMBRE             vuelca en el cuadro N: NOMBRE.vram (128 KB), .ram (0xC000-0xFFFF), .regs (R0-R46,
#                          y el estado S#0-S#9), .pal (32 bytes) y NOMBRE.png (captura, solo para orientarse)
#   N x                    sale
# Los cuadros se cuentan desde la INIT del cartucho (0x4026) con las entradas a 0x0038 (el juego no usa la interrupcion de linea: R0 sin IE1).
set ::dir $::env(MALAYA_DIR)
set ::cuadro 0
set ::acciones [dict create]
set f [open "$::dir/guion.txt" r]
set ::guion [read $f]
close $f
foreach a [split $::guion ";
"] {
    set a [string trim $a]
    if {$a eq ""} continue
    set n [lindex $a 0]
    dict lappend ::acciones $n [lrange $a 1 end]
}
proc vuelca {nombre} {
    set f [open "$::dir/$nombre.vram" wb]
    puts -nonewline $f [debug read_block VRAM 0 131072]
    close $f
    set f [open "$::dir/$nombre.ram" wb]
    puts -nonewline $f [debug read_block memory 0xC000 16384]
    close $f
    set f [open "$::dir/$nombre.regs" w]
    for {set r 0} {$r < 47} {incr r} { puts -nonewline $f "[debug read {VDP regs} $r] " }
    puts $f ""
    for {set r 0} {$r < 10} {incr r} { puts -nonewline $f "[debug read {VDP status regs} $r] " }
    puts $f ""
    close $f
    set f [open "$::dir/$nombre.pal" wb]
    puts -nonewline $f [debug read_block {VDP palette} 0 32]
    close $f
    catch { screenshot -raw "$::dir/$nombre.png" }
}
set ::empezado 0
debug set_bp 0x4026 {} { set ::empezado 1 }
proc cada_cuadro {} {
    if {!$::empezado} return
    incr ::cuadro
    if {[dict exists $::acciones $::cuadro]} {
        foreach a [dict get $::acciones $::cuadro] {
            switch [lindex $a 0] {
                k { set fi [lindex $a 1]; set bi [lindex $a 2]; set du [lindex $a 3]
                    keymatrixdown $fi [expr {1 << $bi}]
                    dict lappend ::acciones [expr {$::cuadro + $du}] [list u $fi $bi] }
                u { keymatrixup [lindex $a 1] [expr {1 << [lindex $a 2]}] }
                v { vuelca [lindex $a 1] }
                x { exit }
            }
        }
    }
}
debug set_bp 0x0038 {} cada_cuadro
after time 600 { exit }
