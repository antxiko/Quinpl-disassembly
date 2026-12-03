# Quinpl (Bit2, 1988, MSX2) - desensamblado del cartucho y del disquete
#
# El orden de las cosas: trazar el flujo -> generar el listado -> comprobar que vuelve a dar la ROM byte a byte ->
# las comprobaciones que el reensamblado NO cubre.
#
# MegaROM ASCII de 8 KB. El fichero son 256 KB pero solo 16 bancos distintos (0-7 y 0x10-0x17; los demas son
# espejos). Cada banco es un modulo (b00..b17) con el org de la ventana en la que corre o se lee
# (tools/cartucho.py), su trazado, sus notas y su listado. verify monta los espejos para rehacer el fichero entero.
#
# La ROM no se distribuye. Hace falta en la raiz como quinpl.rom, y `make comprueba` verifica el sha256.

ROM      = quinpl.rom
SHA      = ac9c2b0aa7bc4f0051e3acadb6bc7f9f39ab1771495924de260ff4a524815684
SRC      = src
WORK     = work
TITULO   = QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB)
BANCOS   = 00 01 02 03 04 05 06 07 10 11 12 13 14 15 16 17
ESPEJO   = 00 01 02 03 04 05 06 07 00 01 02 03 04 05 06 07 10 11 12 13 14 15 16 17 10 11 12 13 14 15 16 17

all: listado verify sanity test

$(ROM):
	@echo "=================================================================="
	@echo " Falta $(ROM), y este repositorio NO lo distribuye."
	@echo ""
	@echo " Es Quinpl (Bit2, 1988) para MSX2, 262144 bytes exactos."
	@echo " Ponlo aqui con ese nombre. Para comprobar que es el mismo:"
	@echo "     sha256sum $(ROM)"
	@echo "     $(SHA)"
	@echo "=================================================================="
	@false

comprueba: $(ROM)
	@echo "$(SHA)  $(ROM)" | sha256sum -c -

$(WORK)/b00.bin: $(ROM)
	@mkdir -p $(WORK)
	python3 -c "d=open('$(ROM)','rb').read(); [open('$(WORK)/b%02X.bin'%b,'wb').write(d[b*0x2000:(b+1)*0x2000]) for b in list(range(8))+list(range(16,24))]"

# El trazado de los dieciseis bancos (y las llamadas que cruzan el mapper).
trace: $(WORK)/b00.bin
	python3 tools/bancos.py

listado: trace
	@for b in $(BANCOS); do \
	  python3 tools/mkasm.py $(WORK)/b$$b.bin `python3 tools/cartucho.py org $$b` \
	        $(WORK)/b$$b.trace.json $(SRC)/b$$b.notes $(WORK)/msx.sym $(SRC)/quinpl_b$$b.asm \
	        "$(TITULO) - banco $$b" || exit 1; \
	done

# La prueba que decide si el desensamblado es fiable: cada banco reensambla a sus 8192 bytes, y los dieciseis
# (con el espejo detras de cada mitad de 64 KB) dan el fichero entero.
verify: $(WORK)/b00.bin
	@for b in $(BANCOS); do \
	  sh tools/verify_build.sh $(SRC)/quinpl_b$$b.asm $(WORK)/b$$b.bin \
	     `python3 tools/cartucho.py org $$b` $(WORK)/b$$b.out.bin || exit 1; \
	done
	@cat $(foreach b,$(ESPEJO),$(WORK)/b$(b).out.bin) > $(WORK)/reensamblada.rom
	@echo "$(SHA)  $(WORK)/reensamblada.rom" | sha256sum -c -

# Lo que el reensamblado NO puede cazar: que el trazado se haya quedado viejo frente a lo declarado
# (src/bNN.entries, tools/cartucho.py), y que quede algun byte sin explicar.
sanity: $(WORK)/b00.bin
	@python3 tools/bancos.py > $(WORK)/bancos.txt
	@cat $(WORK)/bancos.txt
	@echo "== ni un byte sin explicar =="
	@python3 tools/presupuesto.py | tail -1

densidad:
	@for b in $(BANCOS); do \
	  echo "-- b$$b"; python3 tools/densidad.py $(SRC)/quinpl_b$$b.asm | tail -2; \
	done

test:
	@echo "=================================================================="
	@echo " Tests"
	@echo "=================================================================="
	@python3 -m unittest discover -s tests -v

# ---------------------------------------------------------------------------
# La web: las paginas en markdown las escribe tools/paginas_web.py desde lo medido; GitHub Pages las convierte con
# Jekyll (tools/jekyll.py escribe su configuracion y plantillas); la portada la monta make_web.py.
# Necesitan PIL y lameenc: el python de Programs. Los GIF los graba tools/gif_juego.py y los MP3 tools/musica.py.
# ---------------------------------------------------------------------------
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
imagenes: $(ROM)
	$(PYIMG) tools/paginas_web.py imagenes

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	$(PYIMG) tools/paginas_web.py paginas
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

clean:
	rm -f $(WORK)/b*.trace.json $(WORK)/b*.blocks $(WORK)/b*.out.bin $(WORK)/reensamblada.rom

# ---------------------------------------------------------------------------
# El disquete (MSX2+ Enhanced): disk/quinpl.dsk, que tampoco se distribuye. Los modulos de codigo
# (tools/disco_modulos.py) se trazan desde lo que se ejecuta (work/cob_disco.json), sus notas se componen con lo
# pasado del cartucho (tools/notas_disco.py, tools/anota_disco.py) y disco-verify rehace el .dsk por sha256:
# los modulos ensamblados y lo demas del original.
# ---------------------------------------------------------------------------
DSK     = disk/quinpl.dsk
MODULOS_DISCO = $(shell python3 tools/disco.py nombres)

disco-trace:
	python3 tools/disco.py trazar

disco-notas:
	python3 tools/notas_disco.py
	python3 tools/anota_disco.py

disco-listado: disco-trace
	@mkdir -p src/disco
	@for m in $(MODULOS_DISCO); do 	  touch src/disco/$$m.notes; 	  python3 tools/mkasm.py $(WORK)/disco/$$m.bin `python3 tools/disco.py org $$m` 	        $(WORK)/disco/$$m.trace.json src/disco/$$m.notes $(WORK)/msx.sym src/disco/quinpl_$$m.asm 	        "QUINPL - disquete MSX2+ - $$m" > /dev/null || exit 1; 	done

disco-verify:
	@for m in $(MODULOS_DISCO); do 	  sh tools/verify_build.sh src/disco/quinpl_$$m.asm $(WORK)/disco/$$m.bin 	     `python3 tools/disco.py org $$m` $(WORK)/disco/$$m.out.bin > $(WORK)/disco/$$m.verify.txt || 	     { cat $(WORK)/disco/$$m.verify.txt; exit 1; }; 	done
	@python3 tools/disco.py monta $(WORK)/disco/rehecho.dsk
	@cmp $(WORK)/disco/rehecho.dsk $(DSK) && echo "disco rehecho byte a byte: OK"

.PHONY: all comprueba trace listado verify sanity densidad test clean imagenes web disco-trace disco-notas disco-listado disco-verify
