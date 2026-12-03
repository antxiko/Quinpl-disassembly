; ==========================================================================
; QUINPL - Bit2 (1988) - MSX2 - MegaROM de 256 KB (ASCII 8 KB) - banco 15
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS jefes_datos: Datos del banco: los que lee el motor de sonido con el
;   banco en 0x8000 (b14) y los de los jefes
;   0x6000..0x70e0  (4320 bytes)
DATA_jefes_datos:
	defb 049h,008h,048h,050h,048h,049h,008h,048h,049h,048h,050h,008h,048h,049h,008h,048h	; 6000  I.HPHI.HIHP.HI.H
	defb 050h,008h,048h,049h,008h,048h,050h,048h,049h,008h,048h,050h,002h,0ffh,048h,051h	; 6010  P.HI.HPHI.HP..HQ
	defb 008h,048h,04ah,008h,048h,051h,008h,048h,04ah,008h,048h,051h,048h,04ah,008h,048h	; 6020  .HJ.HQ.HJ.HQHJ.H
	defb 04ah,048h,051h,008h,048h,04ah,008h,048h,051h,008h,048h,04ah,008h,048h,051h,048h	; 6030  JHQ.HJ.HQ.HJ.HQH
	defb 04ah,008h,048h,051h,002h,0ffh,004h,098h,05ah,098h,059h,063h,05ah,098h,051h,098h	; 6040  J.HQ....Z.YcZ.Q.
	defb 050h,062h,051h,0a6h,051h,048h,057h,008h,048h,057h,008h,048h,057h,048h,057h,006h	; 6050  PbQ.QHW.HW.HWHW.
	defb 0ffh,046h,046h,004h,046h,046h,006h,048h,039h,048h,039h,006h,048h,039h,048h,039h	; 6060  .FF.FF.H9H9.H9H9
	defb 0ffh,093h,047h,094h,046h,093h,047h,0ffh,006h,048h,056h,048h,056h,008h,048h,056h	; 6070  ..G.F.G..HVHV.HV
	defb 008h,048h,056h,048h,055h,008h,048h,050h,008h,048h,055h,008h,048h,050h,005h,048h	; 6080  .HVHU.HP.HU.HP.H
	defb 052h,048h,052h,008h,048h,052h,048h,052h,008h,048h,054h,008h,0ffh,055h,049h,048h	; 6090  RHR.HRHR.HT..UIH
	defb 049h,048h,052h,008h,048h,052h,008h,046h,047h,048h,048h,008h,048h,049h,005h,048h	; 60a0  IHR.HR.FGHH.HI.H
	defb 032h,006h,048h,032h,046h,030h,046h,031h,048h,032h,006h,048h,032h,046h,030h,046h	; 60b0  2.H2F0F1H2.H2F0F
	defb 031h,0ffh,004h,046h,052h,006h,054h,052h,004h,046h,051h,006h,054h,051h,0ffh,094h	; 60c0  1..FR.TR.FQ.TQ..
	defb 052h,046h,049h,006h,046h,049h,006h,094h,049h,046h,052h,006h,046h,051h,006h,094h	; 60d0  RFI.FI..IFR.FQ..
	defb 052h,046h,04bh,006h,046h,047h,006h,094h,047h,046h,046h,006h,046h,047h,006h,046h	; 60e0  RFK.FG..GFF.FG.F
	defb 049h,046h,048h,046h,049h,046h,04bh,054h,051h,094h,051h,046h,054h,006h,046h,052h	; 60f0  IFHFIFKTQ.QFT.FR
	defb 006h,063h,051h,046h,052h,046h,054h,046h,056h,094h,057h,046h,054h,006h,046h,054h	; 6100  .cQFRFTFV.WFT.FT
	defb 006h,0ffh,092h,056h,094h,056h,094h,056h,094h,052h,094h,059h,046h,056h,006h,046h	; 6110  ...V.V.V.R.YFV.F
	defb 056h,006h,046h,056h,006h,046h,056h,046h,059h,046h,057h,046h,056h,046h,053h,046h	; 6120  V.FV.FVFYFWFVFSF
	defb 04bh,094h,052h,046h,04bh,006h,046h,047h,006h,094h,042h,046h,042h,046h,047h,046h	; 6130  K.RFK.FG..BFBFGF
	defb 049h,046h,04bh,046h,049h,006h,046h,049h,046h,048h,046h,049h,046h,04bh,071h,051h	; 6140  IFKFI.FIFHFIFKqQ
	defb 0ffh,048h,052h,006h,048h,062h,008h,048h,059h,048h,061h,008h,048h,062h,048h,05bh	; 6150  .HR.Hb.HYHa.HbH[
	defb 048h,060h,048h,061h,048h,05bh,008h,048h,05bh,0ffh,062h,059h,048h,052h,048h,056h	; 6160  H`HaH[.H[.bYHRHV
	defb 008h,048h,064h,048h,062h,006h,046h,061h,048h,05bh,006h,048h,059h,048h,057h,008h	; 6170  .HdHb.FaH[.HYHW.
	defb 048h,056h,048h,057h,006h,048h,059h,006h,0ffh,006h,048h,055h,048h,056h,048h,059h	; 6180  HVHW.HY...HUHVHY
	defb 008h,048h,062h,005h,048h,05ah,048h,05bh,048h,062h,008h,048h,067h,008h,09ah,068h	; 6190  .Hb.HZH[Hb.Hg..h
	defb 09ah,069h,048h,068h,048h,064h,008h,048h,062h,008h,046h,063h,048h,064h,008h,0ffh	; 61a0  .iHhHd.Hb.FcHd..
	defb 048h,052h,006h,048h,062h,008h,048h,05ah,048h,05bh,008h,048h,062h,006h,048h,052h	; 61b0  HR.Hb.HZH[.Hb.HR
	defb 048h,05bh,048h,059h,048h,05bh,048h,061h,048h,062h,006h,048h,061h,048h,05bh,048h	; 61c0  H[HYH[HaHb.HaH[H
	defb 059h,048h,057h,048h,056h,0ffh,048h,05ah,048h,05bh,008h,048h,05ah,048h,05bh,008h	; 61d0  YHWHV.HZH[.HZH[.
	defb 048h,061h,008h,048h,062h,008h,048h,05bh,008h,046h,057h,048h,052h,008h,048h,057h	; 61e0  Ha.Hb.H[.FWHR.HW
	defb 048h,057h,008h,048h,057h,048h,057h,008h,048h,058h,008h,048h,059h,008h,048h,057h	; 61f0  HW.HWHW.HX.HY.HW
	defb 048h,058h,0ffh,048h,052h,048h,051h,048h,052h,048h,056h,048h,059h,008h,048h,062h	; 6200  HX.HRHQHRHVHY.Hb
	defb 008h,046h,066h,048h,062h,008h,048h,058h,008h,048h,059h,008h,063h,05bh,048h,061h	; 6210  .FfHb.HX.HY.c[Ha
	defb 048h,062h,048h,064h,008h,048h,063h,048h,064h,0ffh,048h,056h,002h,048h,058h,048h	; 6220  HbHd.HcHd.HV.HXH
	defb 059h,048h,061h,048h,05bh,002h,048h,059h,048h,057h,048h,056h,048h,057h,008h,048h	; 6230  YHaH[.HYHWHVHW.H
	defb 04bh,046h,052h,048h,057h,048h,056h,008h,048h,054h,048h,052h,048h,053h,048h,054h	; 6240  KFRHWHV.HTHRHSHT
	defb 0ffh,048h,047h,008h,048h,047h,048h,05bh,048h,05bh,048h,05bh,048h,047h,008h,048h	; 6250  .HG.HGH[H[H[HG.H
	defb 047h,048h,05bh,048h,05bh,048h,05bh,048h,053h,008h,054h,053h,048h,053h,008h,054h	; 6260  GH[H[H[HS.TSHS.T
	defb 053h,0ffh,048h,056h,048h,057h,048h,059h,048h,057h,048h,056h,048h,052h,0ffh,048h	; 6270  S.HVHWHYHWHVHR.H
	defb 052h,048h,054h,048h,056h,048h,056h,048h,057h,048h,059h,0ffh,046h,058h,048h,05bh	; 6280  RHTHVHVHWHY.FXH[
	defb 046h,064h,048h,05bh,046h,058h,048h,054h,048h,058h,048h,05bh,048h,064h,0ffh,048h	; 6290  FdH[FXHTHXH[Hd.H
	defb 05ah,048h,055h,048h,052h,0ffh,048h,060h,048h,057h,048h,054h,0ffh,048h,042h,055h	; 62a0  ZHUHR.H`HWHT.HBU
	defb 046h,055h,047h,055h,048h,048h,049h,008h,048h,049h,055h,047h,055h,046h,055h,044h	; 62b0  FUGUHHI.HIUGUFUD
	defb 0ffh,048h,056h,008h,048h,056h,055h,052h,055h,04bh,055h,050h,048h,051h,008h,048h	; 62c0  .HV.HVURUKUPHQ.H
	defb 051h,055h,052h,055h,054h,055h,057h,0ffh,048h,056h,008h,048h,049h,008h,048h,056h	; 62d0  QURUTUW.HV.HI.HV
	defb 008h,048h,049h,008h,048h,055h,008h,048h,051h,008h,048h,055h,008h,048h,051h,008h	; 62e0  .HI.HU.HQ.HU.HQ.
	defb 048h,056h,008h,048h,049h,008h,048h,056h,008h,048h,049h,008h,046h,055h,003h,0ffh	; 62f0  HV.HI.HV.HI.FU..
	defb 048h,05ah,008h,048h,059h,048h,057h,048h,055h,046h,052h,048h,054h,048h,055h,008h	; 6300  HZ.HYHWHUFRHTHU.
	defb 048h,057h,008h,048h,059h,008h,048h,05ah,008h,048h,059h,008h,048h,059h,008h,048h	; 6310  HW.HY.HZ.HY.HY.H
	defb 054h,048h,053h,046h,054h,048h,059h,008h,0ffh,048h,049h,048h,04bh,048h,051h,008h	; 6320  THSFTHY..HIHKHQ.
	defb 048h,049h,008h,0ffh,046h,052h,048h,056h,005h,048h,049h,008h,046h,052h,048h,056h	; 6330  HI..FRHV.HI.FRHV
	defb 005h,048h,049h,008h,048h,052h,006h,048h,052h,048h,056h,008h,048h,05bh,008h,046h	; 6340  .HI.HR.HRHV.H[.F
	defb 059h,048h,056h,008h,048h,052h,008h,048h,04bh,008h,094h,049h,006h,092h,059h,006h	; 6350  YHV.HR.HK..I..Y.
	defb 094h,049h,006h,0ffh,063h,05bh,09ah,059h,09ah,057h,09ah,056h,09ah,056h,093h,054h	; 6360  .I..c[.Y.W.V.V.T
	defb 098h,056h,008h,054h,057h,048h,064h,006h,048h,062h,048h,061h,008h,0ffh,098h,059h	; 6370  .V.TWHd.HbHa...Y
	defb 098h,05bh,0ffh,098h,061h,098h,062h,0ffh,0c8h,058h,0ffh,0c8h,059h,0ffh,098h,061h	; 6380  .[..a.b..X..Y..a
	defb 098h,060h,063h,061h,098h,054h,098h,053h,063h,054h,048h,054h,048h,054h,048h,054h	; 6390  .`ca.T.ScTHTHTHT
	defb 048h,054h,008h,048h,054h,048h,059h,048h,05ah,048h,061h,008h,048h,060h,008h,048h	; 63a0  HT.HTHYHZHa.H`.H
	defb 05ah,048h,060h,006h,0ffh,046h,050h,004h,046h,050h,098h,042h,098h,043h,098h,042h	; 63b0  ZH`..FP.FP.B.C.B
	defb 098h,043h,098h,042h,098h,043h,098h,042h,098h,043h,0ffh,063h,050h,062h,04ah,006h	; 63c0  .C.B.C.B.C.cPbJ.
	defb 063h,050h,054h,052h,054h,050h,046h,04ah,0ffh,006h,048h,059h,048h,059h,008h,048h	; 63d0  cPTRTPFJ..HYHY.H
	defb 059h,048h,051h,048h,052h,048h,059h,008h,048h,055h,008h,048h,059h,008h,048h,055h	; 63e0  YHQHRHY.HU.HY.HU
	defb 005h,048h,057h,048h,057h,008h,048h,057h,048h,056h,048h,057h,048h,059h,008h,048h	; 63f0  .HWHW.HWHVHWHY.H
	defb 058h,048h,059h,0ffh,055h,052h,048h,052h,048h,055h,008h,048h,056h,008h,046h,050h	; 6400  XHY.URHRHU.HV.FP
	defb 048h,051h,008h,048h,052h,005h,006h,048h,050h,048h,04bh,006h,048h,047h,048h,048h	; 6410  HQ.HR..HPHK.HGHH
	defb 048h,049h,008h,048h,041h,048h,042h,046h,045h,048h,046h,008h,0ffh,004h,046h,056h	; 6420  HI.HAHBFEHF...FV
	defb 006h,054h,056h,004h,046h,055h,006h,054h,055h,0ffh,063h,056h,046h,055h,046h,056h	; 6430  .TV.FU.TU.cVFUFV
	defb 046h,055h,054h,056h,046h,057h,006h,046h,059h,006h,063h,05bh,046h,05ah,046h,05bh	; 6440  FUTVFW.FY.c[FZF[
	defb 046h,05ah,054h,05bh,046h,061h,006h,046h,062h,006h,046h,061h,046h,060h,046h,061h	; 6450  FZT[Fa.Fb.FaF`Fa
	defb 046h,062h,054h,064h,054h,059h,046h,067h,006h,046h,066h,006h,063h,064h,046h,062h	; 6460  FbTdTYFg.Ff.cdFb
	defb 046h,061h,046h,062h,062h,061h,054h,059h,0ffh,062h,059h,054h,059h,054h,059h,054h	; 6470  FaFbbaTY.bYTYTYT
	defb 056h,054h,062h,046h,061h,006h,046h,05bh,006h,046h,05ah,006h,071h,05bh,046h,062h	; 6480  VTbFa.F[.FZ.q[Fb
	defb 046h,061h,046h,05bh,046h,061h,046h,05bh,046h,059h,046h,057h,046h,056h,046h,054h	; 6490  FaF[FaF[FYFWFVFT
	defb 046h,056h,046h,054h,046h,052h,054h,051h,046h,052h,006h,046h,053h,006h,071h,054h	; 64a0  FVFTFRTQFR.FS.qT
	defb 0ffh,098h,059h,098h,05bh,0ffh,0fbh,001h,001h,001h,001h,006h,0fdh,002h,056h,07dh	; 64b0  ..Y.[.........V}
	defb 036h,029h,026h,039h,026h,038h,026h,039h,036h,029h,026h,039h,026h,038h,026h,039h	; 64c0  6)&9&8&96)&9&8&9
	defb 0fdh,002h,056h,07dh,054h,029h,054h,029h,061h,029h,006h,0ffh,0fbh,001h,001h,001h	; 64d0  ..V}T)T)a)......
	defb 002h,006h,093h,046h,093h,042h,094h,046h,093h,045h,093h,041h,094h,045h,093h,046h	; 64e0  ...F.B.F.E.A.E.F
	defb 093h,042h,094h,046h,094h,039h,094h,041h,061h,045h,006h,0ffh,00ah,048h,051h,048h	; 64f0  .B.F.9.AaE...HQH
	defb 052h,048h,055h,048h,056h,008h,048h,055h,048h,056h,008h,048h,051h,048h,052h,048h	; 6500  RHUHV.HUHV.HQHRH
	defb 055h,048h,056h,048h,059h,008h,048h,059h,008h,048h,062h,008h,048h,059h,008h,048h	; 6510  UHVHY.HY.Hb.HY.H
	defb 059h,008h,048h,05bh,008h,048h,059h,048h,05bh,008h,048h,059h,008h,048h,055h,048h	; 6520  Y.H[.HYH[.HY.HUH
	defb 061h,008h,046h,059h,048h,056h,048h,056h,048h,055h,048h,056h,008h,048h,052h,008h	; 6530  a.FYHVHVHUHV.HR.
	defb 048h,049h,048h,048h,048h,049h,048h,052h,048h,056h,008h,048h,059h,008h,048h,061h	; 6540  HIHHHIHRHV.HY.Ha
	defb 0fdh,004h,0b1h,084h,061h,059h,006h,0ffh,028h,022h,008h,048h,057h,048h,056h,006h	; 6550  ....aY..(".HWHV.
	defb 046h,057h,048h,056h,006h,028h,022h,028h,022h,008h,048h,057h,048h,056h,006h,046h	; 6560  FWHV.("(".HWHV.F
	defb 057h,048h,056h,028h,022h,028h,032h,028h,022h,028h,027h,006h,028h,037h,008h,028h	; 6570  WHV("(2("('.(7.(
	defb 032h,028h,028h,028h,028h,028h,028h,028h,038h,008h,028h,033h,028h,029h,008h,028h	; 6580  2(((((((8.(3().(
	defb 029h,028h,039h,028h,029h,028h,029h,028h,029h,006h,036h,029h,008h,0fdh,001h,02ah	; 6590  )(9()()().6)...*
	defb 07bh,036h,02bh,028h,02ah,028h,029h,028h,028h,028h,027h,0fdh,001h,02ah,07bh,035h	; 65a0  {6+(*()((('..*{5
	defb 029h,028h,029h,028h,02bh,028h,031h,028h,027h,004h,028h,027h,036h,037h,028h,032h	; 65b0  )()(+(1('.('67(2
	defb 006h,028h,027h,028h,022h,004h,028h,022h,036h,032h,028h,02bh,006h,028h,026h,028h	; 65c0  .('(".("62(+.(&(
	defb 029h,004h,028h,029h,036h,039h,028h,034h,006h,028h,029h,028h,022h,008h,028h,035h	; 65d0  ).()69(4.()(".(5
	defb 028h,036h,006h,036h,035h,028h,036h,006h,028h,035h,0fdh,001h,03dh,07bh,028h,027h	; 65e0  (6.65(6.(5..={('
	defb 004h,028h,027h,036h,037h,028h,032h,006h,028h,027h,028h,029h,006h,028h,029h,006h	; 65f0  .('67(2.('().().
	defb 036h,031h,028h,029h,006h,028h,024h,0fdh,001h,03dh,07bh,028h,027h,004h,028h,027h	; 6600  61().($..={('.('
	defb 036h,027h,028h,024h,006h,028h,021h,028h,022h,004h,036h,022h,008h,034h,029h,0feh	; 6610  6'($.(!(".6".4).
	defb 09dh,085h,006h,048h,059h,046h,059h,008h,046h,059h,046h,059h,006h,006h,048h,059h	; 6620  ...HYFY.FYFY..HY
	defb 046h,059h,008h,046h,059h,046h,059h,006h,048h,057h,006h,048h,057h,006h,046h,057h	; 6630  FY.FYFY.HW.HW.FW
	defb 054h,058h,048h,059h,048h,044h,048h,049h,048h,04bh,048h,051h,048h,054h,048h,054h	; 6640  TXHYHDHIHKHQHTHT
	defb 008h,004h,0fdh,001h,001h,07eh,048h,057h,008h,054h,057h,005h,0fdh,001h,001h,07eh	; 6650  .....~HW.TW....~
	defb 048h,056h,048h,057h,048h,057h,045h,059h,055h,059h,046h,057h,048h,052h,046h,04bh	; 6660  HVHWHWEYUYFWHRFK
	defb 045h,057h,048h,052h,046h,04bh,048h,057h,046h,056h,048h,052h,046h,049h,045h,056h	; 6670  EWHRFKHWFVHRFIEV
	defb 048h,052h,046h,04bh,048h,056h,046h,059h,048h,061h,006h,048h,054h,046h,041h,048h	; 6680  HRFKHVFYHa.HTFAH
	defb 042h,046h,044h,048h,049h,048h,049h,005h,002h,0fdh,001h,01ah,07eh,086h,052h,088h	; 6690  BFDHIHI.....~.R.
	defb 047h,086h,042h,085h,03bh,088h,042h,086h,047h,088h,04bh,086h,051h,088h,049h,086h	; 66a0  G.B...B.G.K.Q.I.
	defb 044h,085h,041h,088h,044h,086h,049h,088h,051h,0fdh,001h,01ah,07eh,086h,04bh,088h	; 66b0  D.A.D.I.Q...~.K.
	defb 047h,086h,042h,085h,03bh,088h,041h,086h,044h,088h,049h,048h,049h,004h,046h,059h	; 66c0  G.B...A.D.IHI.FY
	defb 008h,004h,0feh,052h,086h,00ah,0fbh,001h,001h,001h,001h,048h,032h,008h,048h,062h	; 66d0  ...R.......H2.Hb
	defb 046h,062h,008h,046h,062h,046h,062h,008h,048h,032h,048h,032h,008h,048h,062h,046h	; 66e0  Fb.FbFb.H2H2.HbF
	defb 062h,008h,046h,062h,048h,062h,09ah,04bh,09ah,051h,09ah,052h,09ah,054h,09ah,056h	; 66f0  b.FbHb.K.Q.R.T.V
	defb 09ah,057h,048h,05bh,006h,048h,05bh,006h,046h,05bh,054h,060h,048h,061h,09ah,048h	; 6700  .WH[.H[.F[T`Ha.H
	defb 09ah,049h,048h,051h,048h,052h,048h,054h,048h,057h,048h,059h,006h,046h,039h,008h	; 6710  .IHQHRHTHWHY.F9.
	defb 0fdh,001h,051h,081h,048h,05ah,008h,054h,05bh,005h,0fdh,001h,051h,081h,048h,059h	; 6720  ..Q.HZ.T[...Q.HY
	defb 048h,05ah,048h,05bh,045h,062h,055h,061h,048h,05bh,004h,09ah,062h,09ah,064h,046h	; 6730  HZH[EbUaH[..b.dF
	defb 065h,048h,064h,046h,062h,048h,05bh,046h,059h,048h,05ah,006h,054h,05bh,006h,048h	; 6740  eHdFbH[FYHZ.T[.H
	defb 060h,046h,061h,048h,064h,006h,048h,059h,048h,057h,048h,056h,048h,055h,048h,054h	; 6750  `FaHd.HYHWHVHUHT
	defb 008h,048h,051h,048h,052h,008h,048h,041h,048h,042h,006h,046h,041h,048h,042h,006h	; 6760  .HQHR.HAHB.FAHB.
	defb 048h,041h,0fdh,001h,06ah,081h,048h,05bh,006h,046h,061h,048h,062h,046h,061h,048h	; 6770  HA..j.H[.FaHbFaH
	defb 05bh,006h,053h,059h,008h,0fdh,001h,06ah,081h,048h,05bh,008h,048h,057h,048h,054h	; 6780  [.SY...j.H[.HWHT
	defb 048h,052h,048h,051h,048h,052h,004h,046h,062h,008h,048h,047h,046h,048h,048h,049h	; 6790  HRHQHR.Fb.HGFHHI
	defb 0feh,020h,087h,0fdh,001h,057h,07bh,026h,039h,026h,039h,046h,049h,026h,039h,0fdh	; 67a0  . ...W{&9&9FI&9.
	defb 001h,057h,07bh,026h,039h,028h,029h,028h,029h,028h,039h,028h,029h,008h,028h,029h	; 67b0  .W{&9()()(9().()
	defb 0fdh,002h,070h,07bh,0fdh,002h,091h,07bh,0fdh,002h,0b4h,07bh,028h,022h,006h,028h	; 67c0  ..p{...{...{(".(
	defb 022h,036h,026h,026h,029h,036h,032h,026h,029h,026h,026h,026h,022h,026h,022h,028h	; 67d0  "6&&)62&)&&&"&"(
	defb 025h,026h,026h,026h,029h,028h,032h,028h,036h,005h,034h,029h,0feh,0c0h,087h,004h	; 67e0  %&&&)(2(6.4)....
	defb 046h,049h,003h,046h,04bh,006h,004h,046h,04bh,003h,046h,051h,006h,004h,046h,049h	; 67f0  FI.FK..FK.FQ..FI
	defb 003h,046h,04bh,006h,004h,046h,04bh,006h,048h,059h,008h,048h,054h,048h,054h,048h	; 6800  .FK..FK.HY.HTHTH
	defb 049h,048h,047h,048h,046h,048h,044h,0fdh,001h,037h,07eh,048h,054h,008h,048h,049h	; 6810  IHGHFHD..7~HT.HI
	defb 008h,046h,04bh,048h,051h,008h,0fdh,001h,037h,07eh,048h,054h,008h,048h,051h,008h	; 6820  .FKHQ...7~HT.HQ.
	defb 048h,04bh,008h,048h,049h,008h,0fdh,002h,057h,07eh,0fdh,002h,087h,07eh,0fdh,004h	; 6830  HK.HI...W~...~..
	defb 0bbh,07eh,048h,059h,008h,048h,042h,048h,042h,008h,048h,042h,008h,048h,042h,048h	; 6840  .~HY.HBHB.HB.HBH
	defb 052h,008h,048h,049h,008h,054h,044h,0feh,017h,088h,00ah,0fdh,001h,089h,081h,048h	; 6850  R.HI.TD........H
	defb 061h,048h,059h,048h,05bh,048h,059h,048h,057h,048h,054h,0fdh,001h,089h,081h,048h	; 6860  aHYH[HYHWHT....H
	defb 059h,048h,059h,048h,058h,048h,059h,048h,05bh,048h,061h,0fdh,001h,0b0h,081h,048h	; 6870  YHYHXHYH[Ha....H
	defb 057h,008h,048h,056h,008h,054h,054h,0fdh,001h,0b0h,081h,046h,057h,048h,059h,008h	; 6880  W.HV.TT....FWHY.
	defb 048h,05bh,008h,048h,061h,008h,0fdh,001h,0d6h,081h,048h,051h,048h,050h,048h,051h	; 6890  H[.Ha.....HQHPHQ
	defb 048h,052h,0fdh,001h,0d6h,081h,048h,049h,048h,047h,048h,046h,048h,044h,0fbh,001h	; 68a0  HR....HIHGHFHD..
	defb 001h,001h,001h,0fdh,001h,003h,082h,054h,069h,0fdh,001h,003h,082h,046h,069h,046h	; 68b0  .......Ti....FiF
	defb 064h,063h,062h,048h,065h,048h,066h,048h,061h,048h,062h,048h,058h,048h,059h,046h	; 68c0  dcbHeHfHaHbHXHYF
	defb 062h,046h,066h,048h,062h,008h,048h,057h,048h,056h,048h,052h,048h,049h,048h,048h	; 68d0  bFfHb.HWHVHRHIHH
	defb 048h,049h,048h,056h,008h,048h,052h,008h,054h,049h,0fbh,000h,0feh,07bh,088h,036h	; 68e0  HIHV.HR.TI...{.6
	defb 022h,048h,032h,006h,028h,022h,048h,032h,006h,036h,029h,028h,028h,036h,027h,048h	; 68f0  "H2.("H2.6)((6'H
	defb 042h,006h,028h,027h,048h,042h,006h,036h,027h,028h,028h,036h,029h,048h,034h,006h	; 6900  B.('HB.6'((6)H4.
	defb 028h,029h,048h,034h,006h,036h,029h,028h,031h,028h,022h,008h,028h,029h,036h,029h	; 6910  ()H4.6)(1(".()6)
	defb 054h,029h,005h,0fdh,001h,0d9h,07bh,036h,034h,028h,029h,036h,02bh,028h,031h,0fdh	; 6920  T)....{64()6+(1.
	defb 001h,0d9h,07bh,035h,034h,036h,032h,028h,031h,0fdh,001h,0feh,07bh,028h,031h,0fdh	; 6930  ..{5462(1...{(1.
	defb 002h,01ch,07ch,0fdh,001h,0feh,07bh,028h,036h,0fdh,001h,027h,07ch,028h,029h,006h	; 6940  ..|...{(6..'|().
	defb 028h,029h,028h,029h,028h,029h,028h,02bh,028h,02bh,028h,02bh,028h,031h,028h,031h	; 6950  ()()()(+(+(+(1(1
	defb 028h,031h,0fdh,001h,0d9h,07bh,036h,034h,028h,029h,036h,02bh,028h,031h,0fdh,001h	; 6960  (1...{64()6+(1..
	defb 0d9h,07bh,035h,034h,036h,032h,028h,031h,0fdh,001h,0feh,07bh,028h,031h,0fdh,002h	; 6970  .{5462(1...{(1..
	defb 01ch,07ch,0fdh,001h,0feh,07bh,028h,036h,0fdh,001h,027h,07ch,026h,029h,028h,029h	; 6980  .|...{(6..'|&)()
	defb 035h,031h,035h,034h,035h,031h,0fdh,006h,032h,07ch,0fdh,006h,037h,07ch,0fdh,004h	; 6990  515451..2|..7|..
	defb 03ch,07ch,0feh,0efh,088h,046h,042h,048h,046h,006h,048h,042h,048h,046h,008h,004h	; 69a0  <|...FBHF.HBHF..
	defb 046h,03bh,048h,037h,006h,048h,03bh,048h,037h,008h,004h,046h,041h,048h,049h,006h	; 69b0  F.H7.H.H7..FAHI.
	defb 048h,041h,048h,049h,008h,004h,048h,039h,008h,048h,03bh,046h,040h,054h,041h,005h	; 69c0  HAHI..H9.H.F@TA.
	defb 0fdh,001h,0c4h,07eh,048h,049h,008h,003h,048h,049h,046h,04bh,048h,051h,0fdh,001h	; 69d0  ...~HI..HIFKHQ..
	defb 0c4h,07eh,046h,049h,048h,04bh,046h,051h,048h,054h,005h,046h,054h,048h,053h,0fdh	; 69e0  .~FIHKFQHT.FTHS.
	defb 001h,0ebh,07eh,0fdh,002h,00eh,07fh,0fdh,001h,01bh,07fh,0fdh,001h,0ebh,07eh,0fdh	; 69f0  ..~...........~.
	defb 001h,034h,07fh,048h,059h,006h,088h,057h,088h,057h,088h,057h,088h,056h,088h,056h	; 6a00  .4.HY..W.W.W.V.V
	defb 088h,056h,088h,054h,088h,054h,088h,054h,0fdh,001h,0c4h,07eh,048h,049h,008h,003h	; 6a10  .V.T.T.T...~HI..
	defb 048h,049h,046h,04bh,048h,051h,0fdh,001h,0c4h,07eh,046h,049h,048h,04bh,046h,051h	; 6a20  HIFKHQ...~FIHKFQ
	defb 048h,054h,005h,046h,054h,048h,053h,0fdh,001h,0ebh,07eh,0fdh,002h,00eh,07fh,0fdh	; 6a30  HT.FTHS...~.....
	defb 001h,01bh,07fh,0fdh,001h,0ebh,07eh,0fdh,001h,034h,07fh,063h,059h,048h,059h,048h	; 6a40  ......~..4.cYHYH
	defb 054h,048h,051h,048h,059h,048h,054h,048h,051h,0fdh,004h,047h,07fh,0fdh,002h,04eh	; 6a50  THQHYHTHQ..G...N
	defb 07fh,046h,059h,006h,002h,001h,001h,001h,0fdh,002h,05bh,07fh,0feh,0a5h,089h,00ah	; 6a60  .FY.......[.....
	defb 0fbh,001h,001h,001h,001h,046h,046h,048h,052h,006h,048h,046h,048h,052h,006h,046h	; 6a70  .....FFHR.HFHR.F
	defb 041h,048h,040h,046h,042h,048h,04bh,006h,048h,042h,048h,04bh,006h,046h,03bh,048h	; 6a80  AH@FBHK.HBHK.F.H
	defb 040h,046h,044h,048h,051h,006h,048h,044h,048h,051h,006h,046h,041h,048h,044h,048h	; 6a90  @FDHQ.HDHQ.FAHDH
	defb 042h,008h,048h,047h,046h,048h,055h,049h,09ah,04bh,09ah,049h,09ah,04bh,096h,049h	; 6aa0  B.HGFHUI.K.I.K.I
	defb 00ah,0fdh,001h,02ah,082h,048h,051h,008h,003h,048h,051h,046h,052h,048h,054h,0fdh	; 6ab0  ...*.HQ..HQFRHT.
	defb 001h,02ah,082h,046h,051h,048h,052h,046h,054h,048h,059h,005h,046h,059h,048h,058h	; 6ac0  .*.FQHRFTHY.FYHX
	defb 0fdh,001h,051h,082h,0fdh,003h,072h,082h,0fdh,001h,07fh,082h,0fdh,001h,051h,082h	; 6ad0  ..Q...r.......Q.
	defb 0fdh,001h,08ch,082h,048h,061h,006h,048h,05bh,048h,05bh,048h,05bh,048h,059h,048h	; 6ae0  ....Ha.H[H[H[HYH
	defb 059h,048h,059h,048h,057h,048h,057h,048h,057h,0fdh,001h,02ah,082h,048h,051h,008h	; 6af0  YHYHWHWHW..*.HQ.
	defb 003h,048h,051h,046h,052h,048h,054h,0fdh,001h,02ah,082h,046h,051h,048h,052h,046h	; 6b00  .HQFRHT..*.FQHRF
	defb 054h,048h,059h,005h,046h,059h,048h,058h,0fdh,001h,051h,082h,0fdh,003h,072h,082h	; 6b10  THY.FYHX..Q...r.
	defb 0fdh,001h,07fh,082h,0fdh,001h,051h,082h,0fdh,001h,08ch,082h,071h,061h,0fdh,004h	; 6b20  ......Q.....qa..
	defb 09fh,082h,0fdh,004h,0a6h,082h,046h,062h,0fdh,001h,0adh,082h,048h,042h,008h,0fdh	; 6b30  ......Fb....HB..
	defb 001h,0adh,082h,0fdh,002h,0c1h,082h,0feh,070h,08ah,002h,0fdh,004h,092h,07ch,0fdh	; 6b40  ........p.....|.
	defb 002h,09bh,07ch,0fdh,004h,092h,07ch,0fdh,002h,09bh,07ch,0fdh,002h,0ach,07ch,0fdh	; 6b50  ..|...|...|...|.
	defb 001h,0b5h,07ch,0fdh,004h,092h,07ch,0fdh,002h,0ach,07ch,0fdh,001h,0b5h,07ch,0fdh	; 6b60  ..|...|...|...|.
	defb 002h,0c6h,07ch,028h,029h,008h,048h,049h,008h,028h,028h,055h,048h,048h,049h,008h	; 6b70  ..|().HI.((UHHI.
	defb 028h,029h,008h,036h,029h,006h,0feh,04bh,08bh,002h,0fdh,004h,0bdh,07fh,0fdh,002h	; 6b80  ().6)..K........
	defb 0c5h,07fh,0fdh,004h,0bdh,07fh,0fdh,002h,0c5h,07fh,0fdh,002h,0d4h,07fh,0fdh,001h	; 6b90  ................
	defb 0dch,07fh,048h,04bh,008h,0fdh,004h,0bdh,07fh,0fdh,002h,0d4h,07fh,0fdh,001h,0dch	; 6ba0  ..HK............
	defb 07fh,048h,052h,008h,0fdh,002h,0eeh,07fh,006h,048h,044h,006h,055h,043h,048h,044h	; 6bb0  .HR......HD.UCHD
	defb 005h,048h,044h,008h,048h,041h,008h,0feh,08ah,08bh,00ah,0fbh,001h,001h,001h,001h	; 6bc0  .HD.HA..........
	defb 006h,0fdh,001h,029h,083h,0fdh,001h,034h,083h,094h,059h,0fdh,001h,029h,083h,0fdh	; 6bd0  ...)...4..Y..)..
	defb 001h,034h,083h,093h,059h,048h,058h,008h,048h,059h,008h,0fdh,001h,064h,083h,048h	; 6be0  .4..YHX.HY...d.H
	defb 061h,048h,062h,048h,061h,008h,048h,05bh,008h,063h,059h,098h,056h,098h,057h,063h	; 6bf0  aHbHa.H[.cY.V.Wc
	defb 059h,098h,05bh,098h,061h,063h,062h,098h,061h,098h,062h,046h,066h,048h,064h,008h	; 6c00  Y.[.acb.a.bFfHd.
	defb 048h,062h,008h,048h,059h,008h,0fdh,001h,064h,083h,048h,05bh,008h,048h,059h,008h	; 6c10  Hb.HY...d.H[.HY.
	defb 048h,058h,008h,0fdh,004h,07eh,083h,0fdh,003h,083h,083h,098h,061h,098h,05bh,048h	; 6c20  HX...~......a.[H
	defb 059h,048h,059h,008h,048h,059h,048h,05bh,008h,048h,060h,008h,048h,061h,008h,0fdh	; 6c30  YHY.HYH[.H`.Ha..
	defb 001h,029h,083h,0feh,0d5h,08bh,0fch,001h,0fdh,002h,05fh,07dh,0fdh,008h,088h,07dh	; 6c40  .)........_}...}
	defb 0fdh,001h,091h,07dh,026h,027h,026h,027h,0fdh,001h,091h,07dh,006h,028h,020h,028h	; 6c50  ...}&'&'...}.( (
	defb 021h,0fdh,004h,088h,07dh,0fdh,001h,09eh,07dh,0fdh,001h,091h,07dh,028h,027h,028h	; 6c60  !...}...}...}('(
	defb 02bh,028h,032h,028h,037h,0fdh,001h,09eh,07dh,028h,029h,026h,029h,028h,029h,026h	; 6c70  +(2(7...}()&)()&
	defb 029h,026h,029h,026h,029h,004h,028h,020h,028h,021h,0feh,04ch,08ch,0fdh,001h,078h	; 6c80  )&)&).( (!.L...x
	defb 080h,048h,054h,048h,053h,048h,054h,048h,051h,048h,052h,048h,054h,0fdh,001h,078h	; 6c90  .HTHSHTHQHRHT..x
	defb 080h,048h,048h,048h,049h,008h,048h,048h,008h,048h,049h,0fdh,002h,09dh,080h,098h	; 6ca0  .HHHI.HH.HI.....
	defb 053h,098h,054h,098h,053h,098h,054h,098h,051h,098h,052h,098h,051h,098h,052h,098h	; 6cb0  S.T.S.T.Q.R.Q.R.
	defb 046h,098h,047h,098h,041h,098h,042h,048h,046h,008h,048h,047h,005h,048h,054h,048h	; 6cc0  F.G.A.BHF.HG.HTH
	defb 052h,048h,051h,008h,048h,04ah,048h,04bh,046h,046h,048h,047h,008h,004h,0fdh,001h	; 6cd0  RHQ.HJHKFFHG....
	defb 09dh,080h,008h,098h,044h,098h,049h,098h,04bh,098h,051h,098h,04bh,098h,049h,098h	; 6ce0  ....D.I.K.Q.K.I.
	defb 044h,098h,041h,098h,03bh,098h,039h,098h,04bh,094h,049h,094h,047h,094h,04bh,094h	; 6cf0  D.A...9.K.I.G.K.
	defb 052h,094h,057h,046h,059h,048h,054h,008h,048h,052h,048h,053h,048h,054h,048h,049h	; 6d00  R.WFYHT.HRHSHTHI
	defb 046h,049h,048h,044h,008h,048h,042h,048h,043h,048h,044h,048h,034h,048h,039h,048h	; 6d10  FIHD.HBHCHDH4H9H
	defb 039h,008h,048h,039h,048h,03bh,008h,048h,040h,008h,048h,041h,008h,003h,0feh,0abh	; 6d20  9.H9H..H@.HA....
	defb 08ch,00ah,0fbh,001h,001h,001h,001h,0fdh,001h,0d9h,083h,008h,048h,058h,048h,059h	; 6d30  ............HXHY
	defb 008h,0fdh,001h,0d9h,083h,048h,053h,048h,054h,048h,051h,048h,054h,0fdh,002h,004h	; 6d40  .....HSHTHQHT...
	defb 084h,048h,056h,048h,057h,048h,056h,048h,057h,048h,054h,048h,055h,048h,054h,048h	; 6d50  .HVHWHVHWHTHUHTH
	defb 055h,048h,051h,048h,052h,048h,051h,048h,052h,048h,04ah,008h,048h,04bh,008h,006h	; 6d60  UHQHRHQHRHJ.HK..
	defb 048h,057h,048h,055h,048h,054h,008h,048h,052h,008h,046h,051h,048h,052h,008h,004h	; 6d70  HWHUHT.HR.FQHR..
	defb 0fdh,001h,004h,084h,008h,048h,049h,048h,051h,048h,052h,048h,054h,048h,052h,048h	; 6d80  .....HIHQHRHTHRH
	defb 051h,048h,049h,048h,044h,048h,042h,048h,041h,048h,052h,054h,051h,046h,04bh,098h	; 6d90  QHIHDHBHAHRTQFK.
	defb 04ah,098h,04bh,046h,052h,098h,051h,098h,052h,046h,057h,098h,056h,098h,057h,048h	; 6da0  J.KFR.Q.RFW.V.WH
	defb 05ah,048h,05bh,046h,062h,046h,061h,048h,059h,008h,048h,057h,048h,058h,048h,059h	; 6db0  ZH[FbFaHY.HWHXHY
	defb 048h,052h,046h,051h,048h,049h,008h,048h,047h,048h,048h,048h,049h,048h,042h,048h	; 6dc0  HRFQHI.HGHHHIHBH
	defb 041h,048h,041h,008h,048h,041h,048h,042h,008h,048h,043h,008h,048h,044h,008h,003h	; 6dd0  AHA.HAHB.HC.HD..
	defb 0feh,04dh,08dh,0fdh,002h,051h,07ch,0fdh,002h,073h,07ch,0feh,0e3h,08dh,0fdh,002h	; 6de0  .M...Q|..s|.....
	defb 072h,07fh,0fdh,004h,0a4h,07fh,0fdh,001h,0adh,07fh,048h,044h,048h,049h,008h,048h	; 6df0  r.........HDHI.H
	defb 051h,008h,048h,054h,0fdh,004h,0a4h,07fh,0fdh,001h,0adh,07fh,048h,050h,048h,051h	; 6e00  Q.HT........HPHQ
	defb 048h,054h,008h,046h,054h,0feh,0eeh,08dh,00ah,0fbh,001h,001h,001h,001h,0fdh,002h	; 6e10  HT.FT...........
	defb 0d8h,082h,0fdh,001h,000h,083h,048h,049h,048h,051h,008h,048h,054h,008h,048h,059h	; 6e20  ......HIHQ.HT.HY
	defb 0fdh,001h,000h,083h,048h,059h,048h,058h,048h,059h,048h,058h,046h,059h,0feh,019h	; 6e30  ....HYHXHYHXFY..
	defb 08eh,0fch,002h,0fdh,002h,0cfh,07ch,0fdh,002h,0ech,07ch,0fdh,004h,009h,07dh,0ffh	; 6e40  ......|...|...}.
	defb 0fdh,002h,0f6h,07fh,0fdh,002h,01eh,080h,0fdh,002h,046h,080h,0ffh,00ah,0fbh,002h	; 6e50  ..........F.....
	defb 001h,001h,002h,0fdh,007h,088h,083h,008h,048h,059h,0fdh,006h,088h,083h,008h,0fdh	; 6e60  ........HY......
	defb 006h,088h,083h,0fbh,000h,008h,048h,059h,002h,0fbh,002h,001h,001h,002h,0fdh,007h	; 6e70  ......HY........
	defb 088h,083h,008h,048h,059h,0fdh,006h,088h,083h,008h,0fdh,006h,088h,083h,0fbh,000h	; 6e80  ...HY...........
	defb 008h,048h,059h,002h,0fbh,002h,001h,001h,002h,0fdh,007h,08bh,083h,008h,048h,05ah	; 6e90  .HY...........HZ
	defb 0fdh,006h,08bh,083h,008h,0fdh,006h,08bh,083h,0fbh,000h,008h,048h,05ah,002h,0fbh	; 6ea0  ............HZ..
	defb 002h,001h,001h,002h,0fdh,007h,08bh,083h,008h,048h,05ah,0fdh,006h,08bh,083h,008h	; 6eb0  .........HZ.....
	defb 0fdh,006h,08bh,083h,0fbh,000h,008h,048h,05ah,002h,0fbh,001h,001h,001h,001h,0fdh	; 6ec0  .......HZ.......
	defb 002h,08eh,083h,0ffh,0fch,002h,0fdh,004h,02ah,07dh,0fdh,004h,03dh,07dh,0ffh,0fdh	; 6ed0  ........*}..=}..
	defb 004h,061h,080h,0fbh,001h,001h,001h,001h,0fdh,004h,071h,080h,0ffh,00ah,0fbh,001h	; 6ee0  .a........q.....
	defb 001h,001h,001h,0fdh,004h,0b5h,083h,0fdh,002h,0cbh,083h,0ffh,006h,026h,022h,026h	; 6ef0  .............&"&
	defb 032h,028h,022h,028h,022h,028h,030h,028h,030h,026h,020h,028h,030h,028h,020h,026h	; 6f00  2("("(0(0& (0( &
	defb 02ah,026h,029h,0fbh,001h,001h,001h,002h,02dh,053h,02dh,050h,02dh,059h,02dh,056h	; 6f10  *&).....-S-P-Y-V
	defb 02dh,055h,02dh,052h,02dh,05ah,02dh,057h,02dh,053h,02dh,050h,02dh,059h,02dh,056h	; 6f20  -U-R-Z-W-S-P-Y-V
	defb 02dh,055h,02dh,052h,02dh,05ah,02dh,057h,0fbh,000h,026h,029h,026h,022h,0ffh,006h	; 6f30  -U-R-Z-W..&)&"..
	defb 048h,049h,008h,048h,059h,008h,055h,052h,048h,054h,048h,057h,008h,048h,057h,048h	; 6f40  HI.HY.URHTHW.HWH
	defb 056h,046h,055h,048h,056h,005h,048h,049h,008h,048h,049h,008h,0ffh,00ah,0fbh,001h	; 6f50  VFUHV.HI.HI.....
	defb 001h,001h,001h,048h,050h,048h,051h,048h,052h,008h,048h,062h,008h,055h,056h,048h	; 6f60  ...HPHQHR.Hb.UVH
	defb 057h,048h,060h,008h,048h,05ah,048h,059h,046h,058h,048h,059h,006h,09ah,049h,09ah	; 6f70  WH`.HZHYFXHY..I.
	defb 051h,09ah,054h,09ah,059h,008h,048h,052h,008h,0ffh,026h,022h,028h,022h,028h,032h	; 6f80  Q.T.Y.HR..&"("(2
	defb 028h,031h,028h,032h,026h,027h,028h,027h,028h,037h,028h,036h,028h,037h,026h,029h	; 6f90  (1(2&'('(7(6(7&)
	defb 028h,029h,036h,029h,028h,029h,028h,029h,006h,036h,022h,008h,0ffh,048h,052h,008h	; 6fa0  ()6)()().6"..HR.
	defb 048h,052h,046h,052h,048h,052h,048h,052h,008h,048h,052h,046h,052h,048h,052h,048h	; 6fb0  HRFRHRHR.HRFRHRH
	defb 054h,008h,048h,045h,046h,046h,048h,045h,048h,046h,006h,046h,039h,008h,0ffh,00ah	; 6fc0  T.HEFFHEHF.F9...
	defb 0fbh,001h,001h,001h,001h,048h,056h,008h,048h,056h,046h,055h,048h,056h,048h,057h	; 6fd0  .....HV.HVFUHVHW
	defb 008h,048h,057h,046h,056h,048h,057h,048h,059h,008h,048h,048h,046h,049h,048h,048h	; 6fe0  .HWFVHWHY.HHFIHH
	defb 048h,049h,006h,046h,042h,008h,0ffh,0fch,002h,0fdh,001h,0b3h,07dh,0fdh,001h,0c0h	; 6ff0  HI.FB.......}...
	defb 07dh,0fdh,001h,0b3h,07dh,0fdh,001h,0c0h,07dh,0fdh,002h,0b3h,07dh,0fdh,002h,0cdh	; 7000  }...}...}...}...
	defb 07dh,0fdh,001h,0dah,07dh,0fdh,002h,0e7h,07dh,0fdh,001h,0dah,07dh,0fdh,002h,0b3h	; 7010  }...}...}...}...
	defb 07dh,0fdh,002h,0cdh,07dh,0fdh,001h,0dah,07dh,0fdh,002h,0e7h,07dh,0fdh,001h,0dah	; 7020  }...}...}...}...
	defb 07dh,0fdh,002h,0b3h,07dh,0fdh,002h,0f4h,07dh,0fdh,002h,0cdh,07dh,0fdh,002h,0dah	; 7030  }...}...}...}...
	defb 07dh,0fdh,002h,0b3h,07dh,0fdh,002h,0f4h,07dh,0fdh,002h,0cdh,07dh,0fdh,002h,0dah	; 7040  }...}...}...}...
	defb 07dh,0ffh,0fdh,002h,0c2h,080h,0fdh,002h,0cfh,080h,0fdh,002h,012h,081h,0ffh,00ah	; 7050  }...............
	defb 0fbh,001h,001h,001h,001h,0fdh,002h,02dh,084h,0fdh,002h,03ah,084h,0fdh,002h,079h	; 7060  .......-...:...y
	defb 084h,0ffh,0fdh,004h,050h,07dh,028h,029h,008h,028h,029h,028h,029h,028h,030h,028h	; 7070  ....P}().()()(0(
	defb 031h,028h,032h,006h,026h,022h,008h,0ffh,048h,059h,008h,048h,059h,048h,059h,008h	; 7080  1(2.&"..HY.HYHY.
	defb 048h,059h,046h,059h,048h,058h,046h,057h,048h,056h,005h,048h,039h,048h,040h,048h	; 7090  HYFYHXFWHV.H9H@H
	defb 041h,048h,042h,006h,048h,059h,006h,0ffh,00ah,0fbh,001h,001h,001h,001h,048h,050h	; 70a0  AHB.HY........HP
	defb 008h,048h,049h,048h,050h,008h,048h,052h,048h,049h,008h,048h,050h,048h,052h,008h	; 70b0  .HIHP.HRHI.HPHR.
	defb 048h,050h,048h,039h,008h,048h,039h,048h,055h,048h,054h,048h,053h,048h,052h,006h	; 70c0  HPH9.H9HUHTHSHR.
	defb 048h,062h,006h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 70d0  Hb..............

; ======================================================================
; CODIGO 0x70e0..0x7401  (801 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== Los jefes =====
; ----------------------------------------------------------------------
pieza_fuera:		; Borra la pieza IY (16 bytes) y quita su sprite
	push iy		;70e0
	pop hl			;70e2   ; HL = la ficha
	ld b,010h		;70e3
pieza_fuera_bucle:		; Bucle
	ld (hl),000h		;70e5
	inc hl			;70e7
	djnz pieza_fuera_bucle		;70e8
	ld (iy+000h),0ech		;70ea   ; +0x00 Y del sprite
	ret			;70ee
jefe_vencido:		; El jefe vencido: las cosas de 0xE7A0 a cero (b15:710F) y en su sitio la explosion (una cosa 0x1E, b15:7F5A)
	ld b,(iy+00ah)		;70ef   ; +0x0A Y
	ld c,(iy+00bh)		;70f2   ; +0x0B X
	push bc			;70f5
	call cosas_a_cero		;70f6   ; cosas_a_cero: Las 16 cosas de 0xE7A0 a cero y sus sprites fuera
	ld a,01eh		;70f9
	ld (0e7a4h),a		;70fb
	pop bc			;70fe
	ld a,b			;70ff
	ld (0e7aah),a		;7100
	ld a,c			;7103
	ld (0e7abh),a		;7104
	ld a,00ah		;7107
	ld (0e234h),a		;7109   ; 0xE234 fase especial
	jp 058a8h		;710c   ; silencio: Calla todo
cosas_a_cero:		; Las 16 cosas de 0xE7A0 a cero y sus sprites fuera
	ld hl,0e7a0h		;710f
	ld b,000h		;7112
cosas_a_cero_bucle:		; Bucle
	ld (hl),000h		;7114   ; 256 bytes de 0xE7A0 a 0
	inc hl			;7116
	djnz cosas_a_cero_bucle		;7117
	ld b,010h		;7119   ; y las 16 Y a 0xEC
	ld hl,0e7a0h		;711b
	ld de,00010h		;711e
cosas_fuera:		; Sprites fuera
	ld (hl),0ech		;7121
	add hl,de			;7123
	djnz cosas_fuera		;7124
	ret			;7126
jefe_a:		; Jefes de tipo 1, 3 y 4 (b03:A17F): estado 0 nace abajo a la derecha (Y 0x9F, X 0xC0) con sus piezas
	ld a,(iy+005h)		;7127   ; +0x05 estado
	and a			;712a
	jr nz,jefe_a_anda		;712b
	ld (iy+00ch),a		;712d   ; +0x0C paso del dibujo
	ld (iy+007h),a		;7130   ; +0x07 direccion (0 der, 0xFF izq)
	inc (iy+005h)		;7133   ; +0x05 estado
	ld (iy+00ah),09fh		;7136   ; +0x0A Y
	ld (iy+00bh),0c0h		;713a   ; +0x0B X
	ld a,0ech		;713e
	ld (iy+040h),a		;7140   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;7143   ; +0x50 pieza 4: Y
	ld a,005h		;7146
	ld (iy+006h),a		;7148   ; +0x06 cuadros
	ld (iy+009h),a		;714b   ; +0x09 recarga
	ld (iy+008h),030h		;714e   ; +0x08 cuenta
	ld (iy+00eh),020h		;7152   ; +0x0E paso de la curva
	ld a,(iy+004h)		;7156   ; +0x04 tipo
	cp 003h		;7159
	jr nz,jefe_a_4		;715b
	ld (iy+009h),003h		;715d   ; +0x09 recarga
	jp jefe_a_dibujo		;7161   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_4:		; El 4 con +9 = 2
	cp 004h		;7164
	jp nz,jefe_a_dibujo		;7166   ; jefe_a_dibujo: El dibujo segun tipo y direccion
	ld (iy+009h),002h		;7169   ; +0x09 recarga
	jp jefe_a_dibujo		;716d   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_anda:		; Estado 1: anda de lado (b15:7893), se vuelve hacia el jugador cada 0x20-0x3F cuadros; si toca al jugador, muere
	cp 001h		;7170
	jp nz,jefe_a_ataca		;7172   ; jefe_a_ataca: Estado 2
	call toca_jefe_grande		;7175   ; toca_jefe_grande: Choque con los jugadores con la caja grande
	dec (iy+006h)		;7178   ; +0x06 cuadros
	jp nz,jefe_a_toca		;717b   ; jefe_a_toca: Paso de la animacion y choque con los jugadores
	ld a,(iy+009h)		;717e   ; +0x09 recarga
	ld (iy+006h),a		;7181   ; +0x06 cuadros
	call jefe_bordes		;7184   ; jefe_bordes: De lado un punto
	ld a,(iy+004h)		;7187   ; +0x04 tipo
	cp 004h		;718a
	jr nz,jefe_a_gira		;718c
	dec (iy+00eh)		;718e   ; +0x0E paso de la curva
	jr nz,jefe_a_gira		;7191
	ld a,r		;7193   ; al azar (el registro R)
	and 01fh		;7195
	add a,030h		;7197
	ld (iy+00eh),a		;7199   ; +0x0E paso de la curva
	ld a,(iy+007h)		;719c   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;719f
	ld (iy+007h),a		;71a0   ; +0x07 direccion (0 der, 0xFF izq)
jefe_a_gira:		; Al acabarse la cuenta, estado 2 y mira hacia el jugador (el del turno)
	dec (iy+008h)		;71a3   ; +0x08 cuenta
	jr nz,jefe_a_toca		;71a6
	ld (iy+005h),002h		;71a8   ; +0x05 estado
	ld (iy+006h),040h		;71ac   ; +0x06 cuadros
	ld b,(ix+00bh)		;71b0   ; +0x0B X
	ld a,(0e235h)		;71b3   ; 0xE235 turno en la fase especial
	and a			;71b6
	jr z,jefe_a_mira		;71b7
	ld b,(ix+02bh)		;71b9
jefe_a_mira:		; Hacia donde esta el jugador
	ld a,(iy+00bh)		;71bc   ; +0x0B X
	cp b			;71bf
	jr c,jefe_a_izq		;71c0
	ld (iy+007h),000h		;71c2   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_a_cuenta		;71c6
jefe_a_izq:		; A la izquierda
	ld (iy+007h),0ffh		;71c8   ; +0x07 direccion (0 der, 0xFF izq)
jefe_a_cuenta:		; Cuenta nueva al azar
	ld a,r		;71cc   ; al azar (el registro R)
	and 01fh		;71ce
	add a,020h		;71d0
	ld (iy+008h),a		;71d2   ; +0x08 cuenta
jefe_a_toca:		; Paso de la animacion y choque con los jugadores (b15:721C, b15:722D)
	ld a,(0e642h)		;71d5   ; 0xE642 contador de cuadros 2
	and 008h		;71d8
	srl a		;71da   ; /2
	srl a		;71dc   ; /4
	srl a		;71de   ; /8
	ld (iy+00ch),a		;71e0   ; +0x0C paso del dibujo
	ld a,(ix+02ah)		;71e3
	call cerca_y		;71e6   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
	jp nc,jefe_a_toca_j1		;71e9   ; jefe_a_toca_j1: Con el jugador 1
	ld a,(ix+02bh)		;71ec
	call cerca_x		;71ef   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
	jp nc,jefe_a_toca_j1		;71f2   ; jefe_a_toca_j1: Con el jugador 1
jefe_mata:		; El jugador muere (0xE61B)
	ld a,001h		;71f5
	ld (0e61bh),a		;71f7   ; 0xE61B vida perdida o tiempo acabado
	jp jefe_a_dibujo		;71fa   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_toca_j1:		; Con el jugador 1
	ld a,(ix+00ah)		;71fd   ; +0x0A Y de los pies
	call cerca_y		;7200   ; cerca_y: Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
	jp nc,jefe_a_sigue		;7203   ; jefe_a_sigue: Sigue
	ld a,(ix+00bh)		;7206   ; +0x0B X
	call cerca_x		;7209   ; cerca_x: Cy si la X de A esta a menos de 8 puntos del jefe
	jp nc,jefe_a_sigue		;720c   ; jefe_a_sigue: Sigue
	jr jefe_mata		;720f
jefe_a_sigue:		; Sigue
	ld a,(iy+004h)		;7211   ; +0x04 tipo
	cp 004h		;7214
	jp nz,jefe_a_dibujo		;7216   ; jefe_a_dibujo: El dibujo segun tipo y direccion
	jp jefe_a_golpes		;7219   ; jefe_a_golpes: Algun tiro le da?
cerca_y:		; Cy si la Y de A esta de 8 a 0x27 puntos por debajo del jefe
	ld b,(iy+00ah)		;721c   ; +0x0A Y
	sub b			;721f
	cp 008h		;7220
	jr c,lejos_jefe		;7222
	cp 028h		;7224
	jp nc,lejos_jefe		;7226   ; lejos_jefe: A = 0, NC
	scf			;7229   ; Cy = 1
	ret			;722a
lejos_jefe:		; A = 0, NC
	xor a			;722b
	ret			;722c
cerca_x:		; Cy si la X de A esta a menos de 8 puntos del jefe
	ld b,(iy+00bh)		;722d   ; +0x0B X
	sub b			;7230
	cp 008h		;7231
	jr c,lejos_jefe		;7233
	cp 0f8h		;7235
	jp c,lejos_jefe		;7237   ; lejos_jefe: A = 0, NC
	scf			;723a   ; Cy = 1
	ret			;723b
jefe_a_ataca:		; Estado 2: ataca soltando piezas (b15:74E6, tipos 0x18 y 0x19)
	cp 002h		;723c
	jp nz,jefe_a_espera		;723e   ; jefe_a_espera: Estado 3
	call toca_jefe_grande		;7241   ; toca_jefe_grande: Choque con los jugadores con la caja grande
	ld (iy+00ch),002h		;7244   ; +0x0C paso del dibujo
	dec (iy+006h)		;7248   ; +0x06 cuadros
	jr nz,jefe_a_golpes		;724b
	inc (iy+005h)		;724d   ; +0x05 estado
	ld (iy+006h),010h		;7250   ; +0x06 cuadros
	ld a,(iy+004h)		;7254   ; +0x04 tipo
	cp 001h		;7257
	jr z,jefe_a_suelta_18		;7259
	cp 003h		;725b
	jr z,jefe_a_suelta_19		;725d
	ld l,01ah		;725f
	call suelta_pieza		;7261   ; suelta_pieza: Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
	jr jefe_a_suelta_18		;7264
jefe_a_suelta_19:		; Una pieza 0x19
	ld l,019h		;7266
	call suelta_pieza		;7268   ; suelta_pieza: Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
jefe_a_suelta_18:		; Una pieza 0x18
	ld l,018h		;726b
	call suelta_pieza		;726d   ; suelta_pieza: Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
	jp jefe_a_dibujo		;7270   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_a_golpes:		; Algun tiro le da? (b15:728F)
	push ix		;7273
	ld ix,0e740h		;7275   ; 0xE740 objetos del tablero
	ld b,006h		;7279
jefe_a_golpes_bucle:		; Los seis tiros
	push bc			;727b
	call jefe_golpe		;727c   ; jefe_golpe: El tiro IX le da al jefe IY segun su forma
	jp c,jefe_herido		;727f   ; jefe_herido: Herido
	ld de,00010h		;7282   ; fichas de 16 bytes
	add ix,de		;7285   ; la siguiente
	pop bc			;7287
	djnz jefe_a_golpes_bucle		;7288
	pop ix		;728a
	jp jefe_a_dibujo		;728c   ; jefe_a_dibujo: El dibujo segun tipo y direccion
jefe_golpe:		; El tiro IX le da al jefe IY segun su forma (tipos 1 y 3 con su caja)
	ld a,(iy+004h)		;728f   ; +0x04 tipo
	cp 001h		;7292
	jr z,jefe_golpe_1		;7294
	cp 003h		;7296
	jr z,jefe_golpe_3		;7298
	ld a,(iy+00ah)		;729a   ; +0x0A Y
	ld b,(ix+000h)		;729d   ; +0x00 Y del sprite
	sub b			;72a0
	cp 002h		;72a1
	jp c,jefe_golpe_no		;72a3   ; jefe_golpe_no: NC
	cp 00ch		;72a6
	jr nc,jefe_golpe_no		;72a8
	ld a,(iy+00bh)		;72aa   ; +0x0B X
	ld b,(ix+001h)		;72ad   ; +0x01 X del sprite
	sub b			;72b0
	cp 008h		;72b1
	jr c,jefe_golpe_abajo		;72b3
	cp 0f8h		;72b5
	jr c,jefe_golpe_no		;72b7
jefe_golpe_abajo:		; Solo los tiros que suben
	ld a,(ix+005h)		;72b9   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;72bc
	jr nz,jefe_golpe_pierde		;72be
	ld a,(ix+007h)		;72c0   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 003h		;72c3
	jr nz,jefe_golpe_pierde		;72c5
	jr jefe_golpe_si		;72c7
jefe_golpe_3:		; La caja del 3
	ld b,(iy+00ah)		;72c9   ; +0x0A Y
	ld a,(ix+000h)		;72cc   ; +0x00 Y del sprite
	sub b			;72cf
	cp 001h		;72d0
	jr c,jefe_golpe_no		;72d2
	cp 002h		;72d4
	jr c,jefe_golpe_x2		;72d6
	cp 008h		;72d8
	jr c,jefe_golpe_x		;72da
	cp 01ch		;72dc
	jr c,jefe_golpe_x2		;72de
	jr jefe_golpe_no		;72e0
jefe_golpe_1:		; La caja del 1
	ld b,(iy+00ah)		;72e2   ; +0x0A Y
	ld a,(ix+000h)		;72e5   ; +0x00 Y del sprite
	sub b			;72e8
	cp 001h		;72e9
	jr c,jefe_golpe_no		;72eb
	cp 00ch		;72ed
	jr c,jefe_golpe_x2		;72ef
	cp 018h		;72f1
	jr nc,jefe_golpe_no		;72f3
jefe_golpe_x:		; En X
	ld a,(iy+00bh)		;72f5   ; +0x0B X
	ld b,(ix+001h)		;72f8   ; +0x01 X del sprite
	sub b			;72fb
	cp 00ch		;72fc
	jr c,jefe_golpe_frente		;72fe
	cp 0f4h		;7300
	jr c,jefe_golpe_no		;7302
jefe_golpe_frente:		; Desde delante (direccion distinta) y volando: le da
	ld a,(iy+007h)		;7304   ; +0x07 direccion (0 der, 0xFF izq)
	ld b,(ix+007h)		;7307   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp b			;730a
	jr z,jefe_golpe_pierde		;730b
	ld a,(ix+005h)		;730d   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;7310
	jr nz,jefe_golpe_pierde		;7312
jefe_golpe_si:		; El tiro rebota (0x16); Cy
	ld (ix+004h),016h		;7314   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;7318   ; +0x06 cuadros
	scf			;731c   ; Cy = 1
	ret			;731d
jefe_golpe_pierde:		; El tiro se pierde
	ld (ix+004h),000h		;731e   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;7322   ; +0x00 Y del sprite
jefe_golpe_no:		; NC
	xor a			;7326
	ret			;7327
jefe_golpe_x2:		; En X por el otro lado
	ld a,(iy+00bh)		;7328   ; +0x0B X
	ld b,(ix+001h)		;732b   ; +0x01 X del sprite
	sub b			;732e
	cp 00ch		;732f
	jr c,jefe_golpe_pierde_2		;7331
	cp 0f4h		;7333
	jr c,jefe_golpe_no		;7335
jefe_golpe_pierde_2:		; Se pierde
	jr jefe_golpe_pierde		;7337
jefe_herido:		; Herido: un golpe mas (+0x0F), sonido 9, estado 4 (16 cuadros)
	pop bc			;7339
	pop ix		;733a
	inc (iy+00fh)		;733c   ; +0x0F golpes
	ld a,009h		;733f
	call 05868h		;7341   ; pide_sonido: Efecto A
	ld (iy+005h),004h		;7344   ; +0x05 estado
	ld (iy+006h),010h		;7348   ; +0x06 cuadros
	ld (iy+00ch),003h		;734c   ; +0x0C paso del dibujo
	jr jefe_a_dibujo		;7350
jefe_a_espera:		; Estado 3: espera
	cp 003h		;7352
	jr nz,jefe_a_herido		;7354
	ld (iy+00ch),000h		;7356   ; +0x0C paso del dibujo
	ld a,(iy+004h)		;735a   ; +0x04 tipo
	cp 001h		;735d
	jr z,jefe_a_espera_cuenta		;735f
	ld (iy+00ch),001h		;7361   ; +0x0C paso del dibujo
jefe_a_espera_cuenta:		; Cuenta y vuelve a andar; el 2, con una pausa al azar
	dec (iy+006h)		;7365   ; +0x06 cuadros
	jr nz,jefe_a_dibujo		;7368
	ld (iy+006h),003h		;736a   ; +0x06 cuadros
	ld (iy+005h),001h		;736e   ; +0x05 estado
	ld a,(iy+004h)		;7372   ; +0x04 tipo
	cp 002h		;7375
	jr nz,jefe_a_dibujo		;7377
	ld a,r		;7379   ; al azar (el registro R)
	and 003h		;737b
	and a			;737d
	jr nz,jefe_a_pausa		;737e
	ld a,002h		;7380
jefe_a_pausa:		; Guarda
	ld (iy+009h),a		;7382   ; +0x09 recarga
	jr jefe_a_dibujo		;7385
jefe_a_herido:		; Estado 4: parpadea siete pasos (b15:7401, 7409, 7411 segun el tipo); al cuarto golpe, vencido
	dec (iy+006h)		;7387   ; +0x06 cuadros
	jr nz,jefe_a_dibujo		;738a
	ld (iy+006h),008h		;738c   ; +0x06 cuadros
	inc (iy+00dh)		;7390   ; +0x0D paso
	ld a,(iy+00dh)		;7393   ; +0x0D paso
	cp 007h		;7396
	jr nz,jefe_a_herido_dibujos		;7398
	ld (iy+005h),001h		;739a   ; +0x05 estado
	ld (iy+00dh),000h		;739e   ; +0x0D paso
	ld a,(iy+00fh)		;73a2   ; +0x0F golpes
	cp 004h		;73a5
	jp z,jefe_vencido		;73a7   ; jefe_vencido: El jefe vencido
	jr jefe_a_dibujo		;73aa
jefe_a_herido_dibujos:		; Los dibujos del parpadeo
	ld hl,07401h		;73ac
	ld a,(iy+004h)		;73af   ; +0x04 tipo
	cp 001h		;73b2
	jr z,jefe_a_herido_pon		;73b4
	ld hl,07409h		;73b6
	cp 003h		;73b9
	jr z,jefe_a_herido_pon		;73bb
	ld hl,07411h		;73bd
jefe_a_herido_pon:		; Guarda
	ld a,(iy+00dh)		;73c0   ; +0x0D paso
	call 0938dh		;73c3   ; b02 tabla_byte: A =
	ld (iy+00ch),a		;73c6   ; +0x0C paso del dibujo
jefe_a_dibujo:		; El dibujo segun tipo y direccion (b15:7419-745F)
	ld a,(iy+004h)		;73c9   ; +0x04 tipo
	cp 004h		;73cc
	jr nz,jefe_a_dibujo_1		;73ce
	ld hl,0744fh		;73d0
	ld a,(iy+007h)		;73d3   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;73d6
	jr z,jefe_a_dibujo_4		;73d7
	ld hl,0745fh		;73d9
jefe_a_dibujo_4:		; El 4
	jr jefe_a_dibujo_pon		;73dc
jefe_a_dibujo_1:		; El 1
	ld a,(iy+004h)		;73de   ; +0x04 tipo
	cp 001h		;73e1
	jr nz,jefe_a_dibujo_3		;73e3
	ld hl,07419h		;73e5
	ld a,(iy+007h)		;73e8   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;73eb
	jr z,jefe_a_dibujo_pon		;73ec
	ld hl,07425h		;73ee
jefe_a_dibujo_pon:		; Pinta
	jr $+126		;73f1
jefe_a_dibujo_3:		; El 3
	ld hl,07431h		;73f3
	ld a,(iy+007h)		;73f6   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;73f9
	jr z,jefe_a_dibujo_pon		;73fa
	ld hl,0743bh		;73fc
	jr jefe_a_dibujo_pon		;73ff

; ----------------------------------------------------------------------
; DATOS jefe_a_dibujos: Las tablas de dibujos del jefe: parpadeo (7401, 7409,
;   7411) y por tipo y direccion (7419-745F)
;   0x7401..0x746f  (110 bytes)
DATA_jefe_a_dibujos:
	defb 003h,004h,005h,004h,005h,004h,005h,004h,003h,004h,003h,004h,003h,004h,003h,004h	; 7401  ................
	defb 004h,005h,006h,007h,004h,005h,006h,007h,080h,098h,080h,0a0h,088h,0a8h,090h,0b0h	; 7411  ................
	defb 088h,098h,090h,0b8h,0c0h,0d8h,0c0h,0e0h,0c8h,0e8h,0d0h,0f0h,0c8h,0d8h,0d0h,0f8h	; 7421  ................
	defb 080h,0a0h,080h,0a8h,088h,0a0h,090h,0a0h,098h,0a0h,0c0h,0e0h,0c0h,0e8h,0c8h,0e0h	; 7431  ................
	defb 0d0h,0e0h,0d8h,0e0h,0b0h,0b8h,0b0h,0b0h,0b8h,0f0h,0f8h,0f0h,0f0h,0f8h,080h,0b8h	; 7441  ................
	defb 080h,0c0h,088h,0c8h,090h,0b8h,098h,0b8h,0a0h,0b8h,0a8h,0b8h,0b0h,0b8h,0d0h,0e8h	; 7451  ................
	defb 0d0h,0f0h,0d8h,0f8h,0e0h,0e8h,0a8h,0e8h,0a0h,0e8h,098h,0e8h,0b0h,0e8h	; 7461  ..............

; ======================================================================
; CODIGO 0x746f..0x76e4  (629 bytes)
; ======================================================================


jefe_piezas_sprites:		; Los cuatro sprites del jefe (+0, +0x10, +0x40, +0x50) con sus dibujos
	ld a,(iy+00ch)		;746f   ; +0x0C paso del dibujo
	add a,a			;7472
	call 0938dh		;7473   ; b02 tabla_byte: A =
	ld (iy+002h),a		;7476   ; +0x02 dibujo
	add a,004h		;7479
	ld (iy+012h),a		;747b   ; +0x12 dibujo del segundo
	inc hl			;747e
	ld a,(hl)			;747f
	ld (iy+022h),a		;7480
	add a,004h		;7483
	ld (iy+032h),a		;7485
	ld a,(iy+00ah)		;7488   ; +0x0A Y
	ld (iy+000h),a		;748b   ; +0x00 Y del sprite
	ld (iy+010h),a		;748e   ; +0x10 Y del segundo sprite
	add a,010h		;7491
	ld (iy+020h),a		;7493   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;7496
	ld a,(iy+00bh)		;7499   ; +0x0B X
	ld (iy+001h),a		;749c   ; +0x01 X del sprite
	ld (iy+011h),a		;749f
	ld (iy+021h),a		;74a2   ; +0x21 pieza 2: X
	ld (iy+031h),a		;74a5
	ld a,(iy+004h)		;74a8   ; +0x04 tipo
	cp 003h		;74ab
	ret nz			;74ad
	ld a,(iy+020h)		;74ae   ; +0x20 pieza 2: Y
	ld (iy+040h),a		;74b1   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;74b4   ; +0x50 pieza 4: Y
	ld b,0f0h		;74b7
	ld a,(iy+007h)		;74b9   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;74bc
	jr nz,jefe_piezas_x		;74bd
	ld b,010h		;74bf
jefe_piezas_x:		; La X de las piezas de abajo
	ld a,(iy+021h)		;74c1   ; +0x21 pieza 2: X
	add a,b			;74c4
	ld (iy+041h),a		;74c5   ; +0x41 pieza 3: X
	ld (iy+051h),a		;74c8   ; +0x51 pieza 4: X
	ld hl,07445h		;74cb
	ld a,(iy+007h)		;74ce   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;74d1
	jr z,jefe_piezas_dibujo		;74d2
	ld hl,0744ah		;74d4
jefe_piezas_dibujo:		; El dibujo de las de abajo
	ld a,(iy+00ch)		;74d7   ; +0x0C paso del dibujo
	call 0938dh		;74da   ; b02 tabla_byte: A =
	ld (iy+042h),a		;74dd   ; +0x42 pieza 3: dibujo
	add a,004h		;74e0
	ld (iy+052h),a		;74e2   ; +0x52 pieza 4: dibujo
	ret			;74e5
suelta_pieza:		; Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
	push iy		;74e6
	ld b,(iy+00ah)		;74e8   ; +0x0A Y
	ld c,(iy+00bh)		;74eb   ; +0x0B X
	ld h,(iy+007h)		;74ee   ; +0x07 direccion (0 der, 0xFF izq)
	push bc			;74f1
	ld iy,0e7a0h		;74f2
	ld b,004h		;74f6
suelta_busca:		; Busca hueco libre
	ld a,(iy+004h)		;74f8   ; +0x04 tipo
	and a			;74fb
	jr z,suelta_pon		;74fc
	ld de,00010h		;74fe   ; fichas de 16 bytes
	add iy,de		;7501   ; la siguiente
	djnz suelta_busca		;7503
	pop bc			;7505
	pop iy		;7506
	xor a			;7508
	ret			;7509
suelta_pon:		; La pone
	ld (iy+004h),l		;750a   ; +0x04 tipo
	pop bc			;750d
	ld (iy+000h),b		;750e   ; +0x00 Y del sprite
	ld (iy+001h),c		;7511   ; +0x01 X del sprite
	ld (iy+007h),h		;7514   ; +0x07 direccion (0 der, 0xFF izq)
	pop iy		;7517
	ld a,00ah		;7519
	call 05868h		;751b   ; pide_sonido: Efecto A
	scf			;751e   ; Cy = 1
	ret			;751f
jefe_b:		; Jefe de tipo 2 (b03:A17F): nace abajo (Y 0xAF, X 0xC0)
	ld a,(iy+005h)		;7520   ; +0x05 estado
	and a			;7523
	jr nz,jefe_b_anda		;7524
jefe_b_nace:		; Nace
	inc (iy+005h)		;7526   ; +0x05 estado
	ld (iy+00ah),0afh		;7529   ; +0x0A Y
	ld (iy+00bh),0c0h		;752d   ; +0x0B X
	ld a,005h		;7531
	ld (iy+006h),a		;7533   ; +0x06 cuadros
	ld (iy+009h),a		;7536   ; +0x09 recarga
	ld (iy+008h),003h		;7539   ; +0x08 cuenta
	ld a,0ech		;753d
	ld (iy+040h),a		;753f   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;7542   ; +0x50 pieza 4: Y
	ld (iy+00dh),00ah		;7545   ; +0x0D paso
	jp jefe_b_dibujo_dir		;7549   ; jefe_b_dibujo_dir: Segun la direccion
jefe_b_anda:		; Estado 1: anda y salta hacia el jugador; suelta piezas 0x1C cada 20 pasos
	cp 001h		;754c
	jr nz,jefe_b_salto		;754e
	call toca_jefe		;7550   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;7553   ; +0x06 cuadros
	jp nz,jefe_b_golpes		;7556   ; jefe_b_golpes: Algun tiro le da?
	ld a,(iy+009h)		;7559   ; +0x09 recarga
	ld (iy+006h),a		;755c   ; +0x06 cuadros
	call jefe_bordes		;755f   ; jefe_bordes: De lado un punto
	jr c,jefe_b_salta		;7562
	ld b,(ix+00bh)		;7564   ; +0x0B X
	ld a,(0e235h)		;7567   ; 0xE235 turno en la fase especial
	and a			;756a
	jr z,jefe_b_mira		;756b
	ld b,(ix+02bh)		;756d
jefe_b_mira:		; Hacia el jugador
	ld a,(iy+00bh)		;7570   ; +0x0B X
	cp b			;7573
	jr c,jefe_b_direccion		;7574
	ld a,(iy+007h)		;7576   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7579
	jr nz,jefe_b_salta		;757a
	jr jefe_b_suelta		;757c
jefe_b_direccion:		; Su direccion
	ld a,(iy+007h)		;757e   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7581
	jr z,jefe_b_salta		;7582
jefe_b_suelta:		; Cada 20 pasos una pieza 0x1C
	dec (iy+00dh)		;7584   ; +0x0D paso
	jr nz,jefe_b_golpes		;7587
	ld (iy+00dh),014h		;7589   ; +0x0D paso
	ld l,01ch		;758d
	call suelta_pieza		;758f   ; suelta_pieza: Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
	jr jefe_b_golpes		;7592
jefe_b_salta:		; A saltar: 0x60 cuadros
	inc (iy+005h)		;7594   ; +0x05 estado
	ld (iy+006h),060h		;7597   ; +0x06 cuadros
	jp jefe_b_golpes		;759b   ; jefe_b_golpes: Algun tiro le da?
jefe_b_salto:		; Estado 2: salta
	cp 002h		;759e
	jr nz,jefe_b_herido		;75a0
	call toca_jefe		;75a2   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;75a5   ; +0x06 cuadros
	jr z,jefe_b_vuelve		;75a8
	ld a,(0e642h)		;75aa   ; 0xE642 contador de cuadros 2
	and 004h		;75ad
	srl a		;75af
	srl a		;75b1
	ld (iy+00ch),a		;75b3   ; +0x0C paso del dibujo
	jr jefe_b_golpes		;75b6
jefe_b_vuelve:		; Da la vuelta
	ld (iy+006h),005h		;75b8   ; +0x06 cuadros
	ld (iy+005h),001h		;75bc   ; +0x05 estado
	ld a,(iy+007h)		;75c0   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;75c3
	ld (iy+007h),a		;75c4   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_b_golpes		;75c7
jefe_b_herido:		; Estado 3: herido
	dec (iy+006h)		;75c9   ; +0x06 cuadros
	jr nz,jefe_b_parpadeo		;75cc
	ld (iy+005h),001h		;75ce   ; +0x05 estado
	ld a,(iy+009h)		;75d2   ; +0x09 recarga
	ld (iy+006h),a		;75d5   ; +0x06 cuadros
	inc (iy+00fh)		;75d8   ; +0x0F golpes
	ld a,009h		;75db
	call 05868h		;75dd   ; pide_sonido: Efecto A
	ld a,(iy+00fh)		;75e0   ; +0x0F golpes
	cp 004h		;75e3
	jp c,jefe_b_dibujo_dir		;75e5   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;75e8   ; jefe_vencido: El jefe vencido
jefe_b_parpadeo:		; Parpadeo
	ld a,(iy+006h)		;75eb   ; +0x06 cuadros
	and 010h		;75ee
	srl a		;75f0   ; /2
	srl a		;75f2   ; /4
	srl a		;75f4   ; /8
	srl a		;75f6
	add a,002h		;75f8
	ld (iy+00ch),a		;75fa   ; +0x0C paso del dibujo
	jp jefe_b_dibujo_dir		;75fd   ; jefe_b_dibujo_dir: Segun la direccion
jefe_b_golpes:		; Algun tiro le da? (b15:7626)
	push ix		;7600
	ld ix,0e740h		;7602   ; 0xE740 objetos del tablero
	ld b,006h		;7606
jefe_b_golpes_bucle:		; Los seis
	push bc			;7608
	call jefe_b_golpe		;7609   ; jefe_b_golpe: El tiro IX le da
	pop bc			;760c
	jr c,jefe_b_herido_ya		;760d
	ld de,00010h		;760f   ; fichas de 16 bytes
	add ix,de		;7612   ; la siguiente
	djnz jefe_b_golpes_bucle		;7614
	pop ix		;7616
	jr jefe_b_dibujo		;7618
jefe_b_herido_ya:		; Herido: estado 3, 128 cuadros
	pop ix		;761a
	ld (iy+005h),003h		;761c   ; +0x05 estado
	ld (iy+006h),080h		;7620   ; +0x06 cuadros
	jr jefe_b_dibujo		;7624
jefe_b_golpe:		; El tiro IX le da
	ld a,(ix+004h)		;7626   ; +0x04 tipo (0x10 + objeto)
	and a			;7629
	ret z			;762a
	ld b,(iy+00ah)		;762b   ; +0x0A Y
	ld a,(ix+000h)		;762e   ; +0x00 Y del sprite
	sub b			;7631
	cp 004h		;7632
	jr c,jefe_b_golpe_no		;7634
	cp 00ah		;7636
	jr nc,jefe_b_golpe_no		;7638
	ld a,(iy+007h)		;763a   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;763d
	jr nz,jefe_b_golpe_x		;763e
	ld b,(iy+00bh)		;7640   ; +0x0B X
	ld a,(ix+001h)		;7643   ; +0x01 X del sprite
	sub b			;7646
	cp 014h		;7647
	jr c,jefe_b_golpe_no		;7649
	cp 01eh		;764b
	jr nc,jefe_b_golpe_no		;764d
	ld a,(ix+007h)		;764f   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;7652
	jr nz,jefe_b_golpe_pierde		;7653
	ld a,(ix+005h)		;7655   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;7658
	jr nz,jefe_b_golpe_pierde		;765a
jefe_b_golpe_si:		; Rebota, Cy
	ld (ix+004h),016h		;765c   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;7660   ; +0x06 cuadros
	scf			;7664   ; Cy = 1
	ret			;7665
jefe_b_golpe_pierde:		; Se pierde
	ld (ix+004h),000h		;7666   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;766a   ; +0x00 Y del sprite
jefe_b_golpe_no:		; NC
	xor a			;766e
	ret			;766f
jefe_b_golpe_x:		; En X
	ld a,(iy+00bh)		;7670   ; +0x0B X
	ld b,(ix+001h)		;7673   ; +0x01 X del sprite
	sub b			;7676
	cp 002h		;7677
	jr c,jefe_b_golpe_no		;7679
	cp 00ch		;767b
	jr nc,jefe_b_golpe_no		;767d
	ld a,(ix+007h)		;767f   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	and a			;7682
	jr z,jefe_b_golpe_pierde		;7683
	ld a,(ix+005h)		;7685   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;7688
	jr nz,jefe_b_golpe_no		;768a
	jr jefe_b_golpe_si		;768c
jefe_b_dibujo:		; El dibujo (paso de 0xE642)
	ld a,(0e642h)		;768e   ; 0xE642 contador de cuadros 2
	and 010h		;7691
	srl a		;7693   ; /2
	srl a		;7695   ; /4
	srl a		;7697   ; /8
	srl a		;7699
	ld (iy+00ch),a		;769b   ; +0x0C paso del dibujo
jefe_b_dibujo_dir:		; Segun la direccion (b15:76E4, 76EC)
	ld a,(iy+007h)		;769e   ; +0x07 direccion (0 der, 0xFF izq)
	ld hl,076e4h		;76a1
	and a			;76a4
	jr z,jefe_b_dibujo_pon		;76a5
	ld hl,076ech		;76a7
jefe_b_dibujo_pon:		; Pinta
	ld a,(iy+00ch)		;76aa   ; +0x0C paso del dibujo
	add a,a			;76ad
	call 0938dh		;76ae   ; b02 tabla_byte: A =
	ld (iy+002h),a		;76b1   ; +0x02 dibujo
	add a,004h		;76b4
	ld (iy+012h),a		;76b6   ; +0x12 dibujo del segundo
	inc hl			;76b9
	ld a,(hl)			;76ba
	ld (iy+022h),a		;76bb
	add a,004h		;76be
	ld (iy+032h),a		;76c0
	ld a,(iy+00ah)		;76c3   ; +0x0A Y
	ld (iy+000h),a		;76c6   ; +0x00 Y del sprite
	ld (iy+010h),a		;76c9   ; +0x10 Y del segundo sprite
	ld (iy+020h),a		;76cc   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;76cf
	ld a,(iy+00bh)		;76d2   ; +0x0B X
	ld (iy+001h),a		;76d5   ; +0x01 X del sprite
	ld (iy+011h),a		;76d8
	add a,010h		;76db
	ld (iy+021h),a		;76dd   ; +0x21 pieza 2: X
	ld (iy+031h),a		;76e0
	ret			;76e3

; ----------------------------------------------------------------------
; DATOS jefe_b_dibujos: Los dibujos del jefe 2 por direccion
;   0x76e4..0x76f4  (16 bytes)
DATA_jefe_b_dibujos:
	defb 080h,0a0h,088h,0a8h,090h,0b0h,098h,0b8h,0e0h,0c0h,0e8h,0c8h,0f0h,0d0h,0f8h,0d8h	; 76e4  ................

; ======================================================================
; CODIGO 0x76f4..0x7847  (339 bytes)
; ======================================================================


jefe_c:		; Jefe de tipo 5 (b03:A17F)
	ld a,(iy+005h)		;76f4   ; +0x05 estado
	and a			;76f7
	jr nz,jefe_c_vuela		;76f8
	jp jefe_b_nace		;76fa   ; jefe_b_nace: Nace
jefe_c_vuela:		; Estado 1: vuela en curva (b15:7847)
	cp 001h		;76fd
	jr nz,jefe_c_ataca		;76ff
	call toca_jefe		;7701   ; toca_jefe: Con la caja pequena
	dec (iy+006h)		;7704   ; +0x06 cuadros
	jr nz,jefe_c_curva		;7707
	ld (iy+006h),002h		;7709   ; +0x06 cuadros
	call jefe_bordes		;770d   ; jefe_bordes: De lado un punto
jefe_c_curva:		; Al acabar la curva, hacia el jugador
	ld a,(iy+00eh)		;7710   ; +0x0E paso de la curva
	cp 020h		;7713
	jr nz,jefe_c_paso		;7715
	ld (iy+00eh),000h		;7717   ; +0x0E paso de la curva
	ld b,(ix+00bh)		;771b   ; +0x0B X
	ld a,(0e235h)		;771e   ; 0xE235 turno en la fase especial
	and a			;7721
	jr z,jefe_c_mira		;7722
	ld b,(ix+02bh)		;7724
jefe_c_mira:		; Direccion
	ld a,(iy+00bh)		;7727   ; +0x0B X
	cp b			;772a
	jr c,jefe_c_izq		;772b
	ld (iy+007h),000h		;772d   ; +0x07 direccion (0 der, 0xFF izq)
	jr jefe_c_cuenta		;7731
jefe_c_izq:		; Izquierda
	ld (iy+007h),0ffh		;7733   ; +0x07 direccion (0 der, 0xFF izq)
jefe_c_cuenta:		; Cuenta al azar
	dec (iy+008h)		;7737   ; +0x08 cuenta
	jr nz,jefe_c_paso		;773a
	ld a,r		;773c   ; al azar (el registro R)
	and 007h		;773e
	add a,002h		;7740
	ld (iy+008h),a		;7742   ; +0x08 cuenta
	ld (iy+005h),002h		;7745   ; +0x05 estado
	ld (iy+00eh),000h		;7749   ; +0x0E paso de la curva
	jr jefe_c_dibujo		;774d
jefe_c_paso:		; Paso de la curva
	ld a,(iy+00eh)		;774f   ; +0x0E paso de la curva
	ld hl,07847h		;7752
jefe_c_y:		; Y + la curva
	call 0938dh		;7755   ; b02 tabla_byte: A =
	ld b,(iy+00ah)		;7758   ; +0x0A Y
	add a,b			;775b
	ld (iy+00ah),a		;775c   ; +0x0A Y
	inc (iy+00eh)		;775f   ; +0x0E paso de la curva
	ld a,(0e642h)		;7762   ; 0xE642 contador de cuadros 2
	and 008h		;7765
	srl a		;7767   ; /2
	srl a		;7769   ; /4
	srl a		;776b   ; /8
	ld (iy+00ch),a		;776d   ; +0x0C paso del dibujo
	jr jefe_c_dibujo		;7770
jefe_c_ataca:		; Estado 2: ataca
	cp 002h		;7772
	jp nz,jefe_c_baja		;7774   ; jefe_c_baja: Estado 3
	call toca_jefe		;7777   ; toca_jefe: Con la caja pequena
	call jefe_bordes		;777a   ; jefe_bordes: De lado un punto
	ld a,(0e642h)		;777d   ; 0xE642 contador de cuadros 2
	and 008h		;7780
	srl a		;7782   ; /2
	srl a		;7784   ; /4
	srl a		;7786   ; /8
	ld (iy+00ch),a		;7788   ; +0x0C paso del dibujo
	ld a,(iy+00eh)		;778b   ; +0x0E paso de la curva
	cp 02ch		;778e
	jr nz,jefe_c_golpes		;7790
	ld (iy+00eh),000h		;7792   ; +0x0E paso de la curva
	ld (iy+005h),001h		;7796   ; +0x05 estado
	jp jefe_c_dibujo		;779a   ; jefe_c_dibujo: Dibujo
jefe_c_golpes:		; Golpes de los tiros
	push ix		;779d
	ld ix,0e740h		;779f   ; 0xE740 objetos del tablero
	ld b,006h		;77a3
jefe_c_golpes_bucle:		; Los seis
	push bc			;77a5
	call jefe_c_golpe		;77a6   ; jefe_c_golpe: El tiro IX le da
	jr c,jefe_c_herido		;77a9
	ld de,00010h		;77ab   ; fichas de 16 bytes
	add ix,de		;77ae   ; la siguiente
	pop bc			;77b0
	djnz jefe_c_golpes_bucle		;77b1
jefe_c_curva_2:		; La otra curva (b15:7867)
	pop ix		;77b3
	ld hl,07867h		;77b5
	ld a,(iy+00eh)		;77b8   ; +0x0E paso de la curva
	jr jefe_c_y		;77bb
jefe_c_dibujo:		; Dibujo
	jp jefe_b_dibujo_dir		;77bd   ; jefe_b_dibujo_dir: Segun la direccion
jefe_c_herido:		; Herido
	pop bc			;77c0
	ld (iy+005h),003h		;77c1   ; +0x05 estado
	ld (iy+006h),080h		;77c5   ; +0x06 cuadros
	jr jefe_c_curva_2		;77c9
jefe_c_golpe:		; El tiro IX le da (los que suben no)
	ld a,(ix+004h)		;77cb   ; +0x04 tipo (0x10 + objeto)
	and a			;77ce
	ret z			;77cf
	ld a,(ix+007h)		;77d0   ; +0x07 direccion (0 izq, 1 der, 2 arriba, 3 abajo)
	cp 002h		;77d3
	jr z,jefe_c_golpe_y		;77d5
	xor a			;77d7
	ret			;77d8
jefe_c_golpe_y:		; En Y
	ld b,(iy+000h)		;77d9   ; +0x00 Y del sprite
	ld a,(ix+000h)		;77dc   ; +0x00 Y del sprite
	sub b			;77df
	cp 004h		;77e0
	jr c,jefe_c_golpe_x		;77e2
	cp 00eh		;77e4
	jr c,jefe_c_golpe_x		;77e6
	xor a			;77e8
	ret			;77e9
jefe_c_golpe_x:		; En X
	ld b,(iy+001h)		;77ea   ; +0x01 X del sprite
	ld a,(ix+001h)		;77ed   ; +0x01 X del sprite
	sub b			;77f0
	cp 008h		;77f1
	jr c,jefe_c_golpe_si		;77f3
	cp 018h		;77f5
	jr c,jefe_c_golpe_si		;77f7
	xor a			;77f9
	ret			;77fa
jefe_c_golpe_si:		; Volando: rebota (Cy); clavado: se pierde
	ld a,(ix+005h)		;77fb   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;77fe
	jr z,jefe_c_rebota		;7800
	ld (ix+004h),000h		;7802   ; +0x04 tipo (0x10 + objeto)
	ld (ix+000h),0ech		;7806   ; +0x00 Y del sprite
	xor a			;780a
	ret			;780b
jefe_c_rebota:		; Rebota
	ld (ix+004h),016h		;780c   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;7810   ; +0x06 cuadros
	scf			;7814   ; Cy = 1
	ret			;7815
jefe_c_baja:		; Estado 3: baja hasta 0xAF
	ld a,(iy+00ah)		;7816   ; +0x0A Y
	cp 0afh		;7819
	jr nc,jefe_c_herido_cuenta		;781b
	inc (iy+00ah)		;781d   ; +0x0A Y
jefe_c_herido_cuenta:		; Cuenta
	dec (iy+006h)		;7820   ; +0x06 cuadros
	jp nz,jefe_b_parpadeo		;7823   ; jefe_b_parpadeo: Parpadeo
	ld (iy+005h),002h		;7826   ; +0x05 estado
	ld a,(iy+009h)		;782a   ; +0x09 recarga
	ld (iy+006h),a		;782d   ; +0x06 cuadros
	ld (iy+00eh),000h		;7830   ; +0x0E paso de la curva
	inc (iy+00fh)		;7834   ; +0x0F golpes
	ld a,009h		;7837
	call 05868h		;7839   ; pide_sonido: Efecto A
	ld a,(iy+00fh)		;783c   ; +0x0F golpes
	cp 003h		;783f
	jp c,jefe_b_dibujo_dir		;7841   ; jefe_b_dibujo_dir: Segun la direccion
	jp jefe_vencido		;7844   ; jefe_vencido: El jefe vencido

; ----------------------------------------------------------------------
; DATOS jefe_c_curvas: Las curvas del jefe 5
;   0x7847..0x7893  (76 bytes)
DATA_jefe_c_curvas:
	defb 0fdh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h	; 7847  ................
	defb 000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,002h,002h,002h,003h	; 7857  ................
	defb 0fch,0fch,0fch,0fch,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh	; 7867  ................
	defb 0ffh,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,001h,001h,001h,002h,002h,002h	; 7877  ................
	defb 002h,002h,003h,003h,003h,003h,003h,003h,004h,004h,004h,004h	; 7887  ............

; ======================================================================
; CODIGO 0x7893..0x7b15  (642 bytes)
; ======================================================================


jefe_bordes:		; De lado un punto; en los bordes (0x10, 0xDF) da la vuelta; Cy si ha llegado
	ld b,001h		;7893
	ld a,(iy+007h)		;7895   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7898
	jr nz,jefe_bordes_mira		;7899
	ld b,0ffh		;789b
jefe_bordes_mira:		; Mira los bordes
	ld a,(iy+00bh)		;789d   ; +0x0B X
	cp 010h		;78a0
	jr c,jefe_borde_izq		;78a2
	cp 0e0h		;78a4
	jr nc,jefe_borde_der		;78a6
	add a,b			;78a8
	ld (iy+00bh),a		;78a9   ; +0x0B X
	xor a			;78ac
	ret			;78ad
jefe_borde_izq:		; El de la izquierda
	ld (iy+00bh),010h		;78ae   ; +0x0B X
	ld (iy+007h),0ffh		;78b2   ; +0x07 direccion (0 der, 0xFF izq)
	scf			;78b6   ; Cy = 1
	ret			;78b7
jefe_borde_der:		; El de la derecha
	ld (iy+00bh),0dfh		;78b8   ; +0x0B X
	ld (iy+007h),000h		;78bc   ; +0x07 direccion (0 der, 0xFF izq)
	scf			;78c0   ; Cy = 1
	ret			;78c1
toca_jefe_grande:		; Choque con los jugadores con la caja grande (8 puntos a cada lado)
	ld de,0f8d8h		;78c2
	ld hl,008f8h		;78c5
	jr toca_jefe_mira		;78c8
toca_jefe:		; Con la caja pequena
	ld de,0f8e8h		;78ca
	ld hl,008e8h		;78cd
toca_jefe_mira:		; El jugador del turno
	ld b,(ix+00ah)		;78d0   ; +0x0A Y de los pies
	ld c,(ix+00bh)		;78d3   ; +0x0B X
	ld a,(0e235h)		;78d6   ; 0xE235 turno en la fase especial
	and a			;78d9
	jr z,toca_jefe_caja		;78da
	ld b,(ix+02ah)		;78dc
	ld c,(ix+02bh)		;78df
toca_jefe_caja:		; Dentro de la caja: muere
	ld a,(iy+00ah)		;78e2   ; +0x0A Y
	sub b			;78e5
	cp e			;78e6
	ret c			;78e7
	cp d			;78e8
	ret nc			;78e9
	ld a,(iy+00bh)		;78ea   ; +0x0B X
	sub c			;78ed
	cp h			;78ee
	jr c,jefe_mata_jugador		;78ef
	cp l			;78f1
	ret c			;78f2
jefe_mata_jugador:		; El jugador muere (0xE61B)
	ld a,001h		;78f3
	ld (0e61bh),a		;78f5   ; 0xE61B vida perdida o tiempo acabado
	ret			;78f8

; ----------------------------------------------------------------------
; ===== Las piezas que sueltan los jefes =====
; ----------------------------------------------------------------------
pieza_1b:		; Pieza 0x1B (b03:A0BC): cae con su curva (b15:7B46); con 0xE240 en 8 o mas, se borra
	ld a,(0e240h)		;78f9
	cp 008h		;78fc
	jp nc,pieza_fuera		;78fe   ; pieza_fuera: Borra la pieza IY
	ld a,(iy+005h)		;7901   ; +0x05 estado
	and a			;7904
	jr nz,pieza_1b_cae		;7905
	inc (iy+005h)		;7907   ; +0x05 estado
	ld a,r		;790a   ; al azar (el registro R)
	and 003h		;790c
	cp 003h		;790e
	jr nz,pieza_1b_pon		;7910
	ld a,002h		;7912
pieza_1b_pon:		; Guarda
	ld (iy+00eh),a		;7914   ; +0x0E paso de la curva
pieza_1b_cae:		; Cae
	cp 001h		;7917
	jp nz,pieza_1b_dibujo		;7919   ; pieza_1b_dibujo: Dibujo 0xE0 + paso
	ld hl,07b46h		;791c
	ld a,(iy+006h)		;791f   ; +0x06 cuadros
	cp 020h		;7922
	jr c,pieza_1b_curva		;7924
	ld a,(iy+000h)		;7926   ; +0x00 Y del sprite
	cp 0b2h		;7929
	jr c,pieza_1b_baja		;792b
	ld (iy+000h),0b2h		;792d   ; +0x00 Y del sprite
	inc (iy+005h)		;7931   ; +0x05 estado
	ld (iy+006h),000h		;7934   ; +0x06 cuadros
	jr pieza_1b_dibujo		;7938
pieza_1b_baja:		; 4 puntos
	ld a,(iy+000h)		;793a   ; +0x00 Y del sprite
	add a,004h		;793d
	ld (iy+000h),a		;793f   ; +0x00 Y del sprite
	jr pieza_1b_dibujo		;7942
pieza_1b_curva:		; La curva
	call 0938dh		;7944   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;7947   ; +0x00 Y del sprite
	add a,b			;794a
	ld (iy+000h),a		;794b   ; +0x00 Y del sprite
	inc (iy+006h)		;794e   ; +0x06 cuadros
	jr pieza_1b_dibujo		;7951
pieza_1b_dibujo:		; Dibujo 0xE0 + paso
	ld a,(0e642h)		;7953   ; 0xE642 contador de cuadros 2
	and 010h		;7956
	srl a		;7958
	add a,0e0h		;795a
	ld (iy+002h),a		;795c   ; +0x02 dibujo
	ld a,(iy+005h)		;795f   ; +0x05 estado
	jp pieza_18_vuela		;7962   ; pieza_18_vuela: Vuela
pieza_1a:		; Pieza 0x1A: sube y baja (b15:7B66)
	ld a,(iy+005h)		;7965   ; +0x05 estado
	and a			;7968
	jr nz,pieza_1a_paso		;7969
	ld a,(iy+000h)		;796b   ; +0x00 Y del sprite
	sub 008h		;796e
	ld (iy+000h),a		;7970   ; +0x00 Y del sprite
	ld (iy+00eh),001h		;7973   ; +0x0E paso de la curva
	jr pieza_18_nace		;7977
pieza_1a_paso:		; Paso
	inc (iy+006h)		;7979   ; +0x06 cuadros
	ld a,(iy+006h)		;797c   ; +0x06 cuadros
	cp 030h		;797f
	jr c,pieza_1a_curva		;7981
	xor a			;7983
	ld (iy+006h),a		;7984   ; +0x06 cuadros
pieza_1a_curva:		; La curva
	ld hl,07b66h		;7987
	call 0938dh		;798a   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;798d   ; +0x00 Y del sprite
	add a,b			;7990
	ld (iy+000h),a		;7991   ; +0x00 Y del sprite
	jp pieza_x		;7994   ; pieza_x: Y de lado
pieza_18:		; Piezas 0x18, 0x19 y 0x1C: dibujo 0x70 y su vuelo
	ld a,(iy+005h)		;7997   ; +0x05 estado
	and a			;799a
	jr nz,pieza_18_vuela		;799b
pieza_18_nace:		; Nace
	inc (iy+005h)		;799d   ; +0x05 estado
	ld (iy+002h),070h		;79a0   ; +0x02 dibujo
	ld (iy+006h),000h		;79a4   ; +0x06 cuadros
	ld a,(iy+004h)		;79a8   ; +0x04 tipo
	cp 019h		;79ab
	jr nz,pieza_x		;79ad
	ld (iy+00eh),001h		;79af   ; +0x0E paso de la curva
	jr pieza_x		;79b3
pieza_18_vuela:		; Vuela
	cp 001h		;79b5
	jr nz,pieza_18_otra		;79b7
	ld a,(iy+004h)		;79b9   ; +0x04 tipo
	cp 01ch		;79bc
	jp z,pieza_x		;79be   ; pieza_x: Y de lado
	inc (iy+006h)		;79c1   ; +0x06 cuadros
	ld a,(iy+006h)		;79c4   ; +0x06 cuadros
	cp 00eh		;79c7
	jr c,pieza_18_curva		;79c9
	ld a,(iy+000h)		;79cb   ; +0x00 Y del sprite
	cp 0b2h		;79ce
	jr c,pieza_18_3		;79d0
	ld (iy+006h),000h		;79d2   ; +0x06 cuadros
	inc (iy+005h)		;79d6   ; +0x05 estado
	jr pieza_x		;79d9
pieza_18_3:		; 3 puntos
	ld a,003h		;79db
	jr pieza_18_y		;79dd
pieza_18_curva:		; De b15:7B15
	ld hl,07b15h		;79df
	call 0938dh		;79e2   ; b02 tabla_byte: A =
pieza_18_y:		; Y + A
	ld b,(iy+000h)		;79e5   ; +0x00 Y del sprite
	add a,b			;79e8
	ld (iy+000h),a		;79e9   ; +0x00 Y del sprite
	jr pieza_x		;79ec
pieza_18_otra:		; Las otras curvas (b15:7B26, 7B36)
	ld hl,07b26h		;79ee
	ld a,(iy+00eh)		;79f1   ; +0x0E paso de la curva
	and a			;79f4
	jr z,pieza_18_paso		;79f5
	ld hl,07b36h		;79f7
	cp 001h		;79fa
	jr z,pieza_18_paso		;79fc
	ld hl,07b46h		;79fe
	ld a,(iy+006h)		;7a01   ; +0x06 cuadros
	and 01fh		;7a04
	jr pieza_18_y2		;7a06
pieza_18_paso:		; Paso
	ld a,(iy+006h)		;7a08   ; +0x06 cuadros
	and 00fh		;7a0b
pieza_18_y2:		; Y + la curva
	call 0938dh		;7a0d   ; b02 tabla_byte: A =
	ld b,(iy+000h)		;7a10   ; +0x00 Y del sprite
	add a,b			;7a13
	ld (iy+000h),a		;7a14   ; +0x00 Y del sprite
	inc (iy+006h)		;7a17   ; +0x06 cuadros
pieza_x:		; Y de lado: 1 o 2 puntos (cada 4 pasos)
	inc (iy+008h)		;7a1a   ; +0x08 cuenta
	ld a,(iy+00eh)		;7a1d   ; +0x0E paso de la curva
	cp 001h		;7a20
	jr nz,pieza_x_paso		;7a22
	ld a,(iy+008h)		;7a24   ; +0x08 cuenta
	and 001h		;7a27
	and a			;7a29
	jr z,pieza_x_1		;7a2a
	jr pieza_x_2		;7a2c
pieza_x_paso:		; Paso
	ld a,(iy+008h)		;7a2e   ; +0x08 cuenta
	and 003h		;7a31
	cp 003h		;7a33
	jr nz,pieza_x_1		;7a35
pieza_x_2:		; 2 puntos
	ld b,002h		;7a37
	ld a,(iy+007h)		;7a39   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7a3c
	jr nz,pieza_x_pon		;7a3d
	ld b,0feh		;7a3f
	jr pieza_x_pon		;7a41
pieza_x_1:		; 1 punto
	ld b,001h		;7a43
	ld a,(iy+007h)		;7a45   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7a48
	jr nz,pieza_x_pon		;7a49
	ld b,0ffh		;7a4b
pieza_x_pon:		; Guarda; fuera de los bordes se borra
	ld a,(iy+001h)		;7a4d   ; +0x01 X del sprite
	add a,b			;7a50
	ld (iy+001h),a		;7a51   ; +0x01 X del sprite
	cp 00ch		;7a54
	jr c,pieza_fuera_2		;7a56
	cp 0e4h		;7a58
	jr c,pieza_choques		;7a5a
pieza_fuera_2:		; Se borra
	jp pieza_fuera		;7a5c   ; pieza_fuera: Borra la pieza IY
pieza_choques:		; La 0x1B se puede romper con los tiros; las demas matan al tocar
	ld a,(iy+004h)		;7a5f   ; +0x04 tipo
	cp 01bh		;7a62
	jr nz,pieza_mata		;7a64
	push ix		;7a66
	ld ix,0e740h		;7a68   ; 0xE740 objetos del tablero
	ld b,006h		;7a6c
pieza_choques_bucle:		; Los seis tiros
	push bc			;7a6e
	call pieza_tiro		;7a6f   ; pieza_tiro: El tiro IX
	jr c,pieza_choques_fin		;7a72
	ld de,00010h		;7a74   ; fichas de 16 bytes
	add ix,de		;7a77   ; la siguiente
	pop bc			;7a79
	djnz pieza_choques_bucle		;7a7a
	pop ix		;7a7c
	jr pieza_mata		;7a7e
pieza_choques_fin:		; Fin
	pop bc			;7a80
	pop ix		;7a81
	jp pieza_fuera		;7a83   ; pieza_fuera: Borra la pieza IY
pieza_tiro:		; El tiro IX
	ld a,(ix+004h)		;7a86   ; +0x04 tipo (0x10 + objeto)
	and a			;7a89
	jr nz,pieza_tiro_y		;7a8a
	ret			;7a8c
pieza_tiro_y:		; En Y
	ld a,(iy+000h)		;7a8d   ; +0x00 Y del sprite
	ld b,(ix+000h)		;7a90   ; +0x00 Y del sprite
	sub b			;7a93
	cp 008h		;7a94
	jr c,pieza_tiro_x		;7a96
	cp 0f8h		;7a98
	jr nc,pieza_tiro_x		;7a9a
	xor a			;7a9c
	ret			;7a9d
pieza_tiro_x:		; En X
	ld a,(iy+001h)		;7a9e   ; +0x01 X del sprite
	ld b,(ix+001h)		;7aa1   ; +0x01 X del sprite
	sub b			;7aa4
	cp 00ah		;7aa5
	jr c,pieza_tiro_vuela		;7aa7
	cp 0f6h		;7aa9
	jr nc,pieza_tiro_vuela		;7aab
	xor a			;7aad
	ret			;7aae
pieza_tiro_vuela:		; Solo volando
	ld a,(ix+005h)		;7aaf   ; +0x05 paso (0 nuevo, 1 vuela, 2-3 clavado, 4 sobre otro)
	cp 001h		;7ab2
	jr z,pieza_rota		;7ab4
	xor a			;7ab6
	ret			;7ab7
pieza_rota:		; El tiro rebota, sonido 5, 0xE240
	ld (ix+004h),016h		;7ab8   ; +0x04 tipo (0x10 + objeto)
	ld (ix+006h),000h		;7abc   ; +0x06 cuadros
	ld a,005h		;7ac0
	call 05868h		;7ac2   ; pide_sonido: Efecto A
	ld a,(0e240h)		;7ac5
	inc a			;7ac8
	ld (0e240h),a		;7ac9
	scf			;7acc   ; Cy = 1
	ret			;7acd
pieza_mata:		; La caja: 0x0A/0xF6 la 0x1B, 0x04/0xFC las demas
	ld a,(iy+004h)		;7ace   ; +0x04 tipo
	cp 01bh		;7ad1
	jr nz,pieza_mata_caja		;7ad3
	ld hl,00af6h		;7ad5
	jr pieza_mata_j1		;7ad8
pieza_mata_caja:		; Caja pequena
	ld hl,004fch		;7ada
pieza_mata_j1:		; El jugador 1
	ld a,(ix+000h)		;7add   ; +0x00 Y del sprite
	ld b,(iy+000h)		;7ae0   ; +0x00 Y del sprite
	sub b			;7ae3
	cp h			;7ae4
	jr c,pieza_mata_x		;7ae5
	cp l			;7ae7
	jr c,pieza_mata_j2		;7ae8
pieza_mata_x:		; En X
	ld a,(ix+001h)		;7aea   ; +0x01 X del sprite
	ld b,(iy+001h)		;7aed   ; +0x01 X del sprite
	sub b			;7af0
	cp h			;7af1
	jr c,pieza_mata_si		;7af2
	cp l			;7af4
	jr c,pieza_mata_j2		;7af5
pieza_mata_si:		; Muere
	jp jefe_mata_jugador		;7af7   ; jefe_mata_jugador: El jugador muere
pieza_mata_j2:		; El jugador 2
	ld a,(ix+020h)		;7afa   ; +0x20 jugador 2: Y
	ld b,(iy+000h)		;7afd   ; +0x00 Y del sprite
	sub b			;7b00
	cp h			;7b01
	jr c,pieza_mata_x2		;7b02
	cp l			;7b04
	ret c			;7b05
pieza_mata_x2:		; En X
	ld a,(ix+021h)		;7b06
	ld b,(iy+001h)		;7b09   ; +0x01 X del sprite
	sub b			;7b0c
	cp h			;7b0d
	jr c,pieza_mata_si2		;7b0e
	cp l			;7b10
	ret c			;7b11
pieza_mata_si2:		; Muere
	jp jefe_mata_jugador		;7b12   ; jefe_mata_jugador: El jugador muere

; ----------------------------------------------------------------------
; DATOS piezas_curvas: Las curvas de las piezas (b15:7B15, 7B26, 7B36, 7B46,
;   7B66)
;   0x7b15..0x7b96  (129 bytes)
DATA_piezas_curvas:
	defb 000h,000h,000h,001h,001h,001h,001h,002h,002h,002h,003h,003h,003h,003h,003h,003h	; 7b15  ................
	defb 003h,0fdh,0fdh,0feh,0feh,0ffh,0ffh,000h,000h,000h,000h,001h,001h,002h,002h,003h	; 7b25  ................
	defb 003h,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0ffh,0ffh,001h,001h,002h,002h,003h,003h,003h	; 7b35  ................
	defb 003h,0fdh,0fdh,0fdh,0fdh,0fdh,0fdh,0feh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,000h	; 7b45  ................
	defb 000h,000h,000h,001h,001h,001h,002h,002h,002h,002h,002h,003h,003h,003h,003h,003h	; 7b55  ................
	defb 003h,0fdh,0fdh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,001h	; 7b65  ................
	defb 001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,002h,002h,002h,002h,001h	; 7b75  ................
	defb 001h,001h,001h,000h,000h,000h,000h,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0fdh	; 7b85  ................
	defb 0fdh	; 7b95

; ======================================================================
; CODIGO 0x7b96..0x7f48  (946 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== El ultimo jefe y el final =====
; ----------------------------------------------------------------------
jefe_final:		; Jefe de tipo 6 (la fase 0x33): estados 0-9, con los textos del final (b02:82DE, b02:83B3) y la musica 0x0C
	ld a,(iy+005h)		;7b96   ; +0x05 estado
	and a			;7b99
	jr nz,jefe_final_1		;7b9a
	inc (iy+005h)		;7b9c   ; +0x05 estado
	ld (iy+00ah),058h		;7b9f   ; +0x0A Y
	ld (iy+00bh),020h		;7ba3   ; +0x0B X
	ld (iy+007h),0ffh		;7ba7   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),00ah		;7bab   ; +0x08 cuenta
	ld (iy+009h),040h		;7baf   ; +0x09 recarga
	ld (iy+006h),003h		;7bb3   ; +0x06 cuadros
	ld (iy+00eh),004h		;7bb7   ; +0x0E paso de la curva
	ld a,(iy+004h)		;7bbb   ; +0x04 tipo
	cp 007h		;7bbe
	jp nz,jefe_final_cuenta		;7bc0   ; jefe_final_cuenta: Cuenta al azar
	ld (iy+007h),000h		;7bc3   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+00bh),0d0h		;7bc7   ; +0x0B X
	ld (iy+00eh),003h		;7bcb   ; +0x0E paso de la curva
	ld (iy+00ah),068h		;7bcf   ; +0x0A Y
	jp jefe_final_cuenta		;7bd3   ; jefe_final_cuenta: Cuenta al azar
jefe_final_1:		; Estado 1
	cp 001h		;7bd6
	jr nz,jefe_final_2		;7bd8
	dec (iy+006h)		;7bda   ; +0x06 cuadros
	jr nz,jefe_final_cuenta		;7bdd
	ld a,(iy+00eh)		;7bdf   ; +0x0E paso de la curva
	ld (iy+006h),a		;7be2   ; +0x06 cuadros
	ld b,001h		;7be5
	ld a,(iy+007h)		;7be7   ; +0x07 direccion (0 der, 0xFF izq)
	and a			;7bea
	jr nz,jefe_final_x		;7beb
	ld b,0ffh		;7bed
jefe_final_x:		; Se mueve de lado
	ld a,(iy+00bh)		;7bef   ; +0x0B X
	add a,b			;7bf2
	ld (iy+00bh),a		;7bf3   ; +0x0B X
	dec (iy+009h)		;7bf6   ; +0x09 recarga
	jr nz,jefe_final_cuenta		;7bf9
	ld (iy+009h),040h		;7bfb   ; +0x09 recarga
	ld a,(iy+007h)		;7bff   ; +0x07 direccion (0 der, 0xFF izq)
	cpl			;7c02
	ld (iy+007h),a		;7c03   ; +0x07 direccion (0 der, 0xFF izq)
jefe_final_cuenta:		; Cuenta al azar
	dec (iy+008h)		;7c06   ; +0x08 cuenta
	jr nz,jefe_final_paso		;7c09
	ld a,r		;7c0b   ; al azar (el registro R)
	and 01fh		;7c0d
	add a,020h		;7c0f
	ld (iy+008h),a		;7c11   ; +0x08 cuenta
	ld l,01bh		;7c14
	call suelta_pieza		;7c16   ; suelta_pieza: Una cosa de tipo L en 0xE7A0 en el sitio y direccion del jefe
	ld (iy+005h),002h		;7c19   ; +0x05 estado
	ld (iy+006h),030h		;7c1d   ; +0x06 cuadros
jefe_final_paso:		; Paso
	inc (iy+00fh)		;7c21   ; +0x0F golpes
	ld a,(iy+00fh)		;7c24   ; +0x0F golpes
	cp 008h		;7c27
	jp c,jefe_final_salta		;7c29   ; jefe_final_salta: Con 0xE240 en 8 o mas, estado 3
	ld (iy+00fh),000h		;7c2c   ; +0x0F golpes
	inc (iy+00ch)		;7c30   ; +0x0C paso del dibujo
	jp jefe_final_salta		;7c33   ; jefe_final_salta: Con 0xE240 en 8 o mas, estado 3
jefe_final_2:		; Estado 2
	cp 002h		;7c36
	jr nz,jefe_final_3		;7c38
	dec (iy+006h)		;7c3a   ; +0x06 cuadros
	jr nz,jefe_final_2b		;7c3d
	ld (iy+006h),003h		;7c3f   ; +0x06 cuadros
	ld (iy+005h),001h		;7c43   ; +0x05 estado
	jp jefe_final_salta		;7c47   ; jefe_final_salta: Con 0xE240 en 8 o mas, estado 3
jefe_final_2b:		; Sigue
	ld b,002h		;7c4a
	jp jefe_final_sprite_tabla		;7c4c   ; jefe_final_sprite_tabla: La tabla
jefe_final_3:		; Estado 3: sube hasta 0x30
	cp 003h		;7c4f
	jr nz,jefe_final_4		;7c51
	ld a,(iy+00ah)		;7c53   ; +0x0A Y
	cp 030h		;7c56
	jr nc,jefe_final_sube		;7c58
	ld (iy+005h),004h		;7c5a   ; +0x05 estado
	jp jefe_final_sprite		;7c5e   ; jefe_final_sprite: El dibujo del jefe final
jefe_final_sube:		; Sube
	dec (iy+00ah)		;7c61   ; +0x0A Y
	jp jefe_final_dibuja		;7c64   ; jefe_final_dibuja: Al dibujo
jefe_final_4:		; Estado 4: el texto letra a letra (b0:4A81)
	cp 004h		;7c67
	jr nz,jefe_final_5		;7c69
	ld a,(iy+004h)		;7c6b   ; +0x04 tipo
	cp 007h		;7c6e
	jp z,jefe_final_sprite		;7c70   ; jefe_final_sprite: El dibujo del jefe final
	ld a,(0e013h)		;7c73   ; 0xE013 segunda vuelta
	and a			;7c76
	jr nz,jefe_final_texto_2		;7c77
	ld hl,00164h		;7c79
	ld de,0827ah		;7c7c
jefe_final_texto:		; Guarda casilla y texto
	ld (iy+006h),l		;7c7f   ; +0x06 cuadros
	ld (iy+007h),h		;7c82   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),e		;7c85   ; +0x08 cuenta
	ld (iy+009h),d		;7c88   ; +0x09 recarga
	ld a,l			;7c8b
	ld (0e628h),a		;7c8c   ; 0xE628 columna del texto
	inc (iy+005h)		;7c8f   ; +0x05 estado
	jp jefe_final_dibuja		;7c92   ; jefe_final_dibuja: Al dibujo
jefe_final_texto_2:		; El de b02:82DE
	ld hl,00164h		;7c95
	ld de,082deh		;7c98
	jr jefe_final_texto		;7c9b
jefe_final_letra:		; Una letra
	ld l,(iy+006h)		;7c9d   ; +0x06 cuadros
	ld h,(iy+007h)		;7ca0   ; +0x07 direccion (0 der, 0xFF izq)
	ld e,(iy+008h)		;7ca3   ; +0x08 cuenta
	ld d,(iy+009h)		;7ca6   ; +0x09 recarga
	call 04a81h		;7ca9   ; letra_si_toca: Cada 8 cuadros
	ld (iy+006h),l		;7cac   ; +0x06 cuadros
	ld (iy+007h),h		;7caf   ; +0x07 direccion (0 der, 0xFF izq)
	ld (iy+008h),e		;7cb2   ; +0x08 cuenta
	ld (iy+009h),d		;7cb5   ; +0x09 recarga
	ret			;7cb8
jefe_final_5:		; Estado 5
	cp 005h		;7cb9
	jr nz,jefe_final_6		;7cbb
	call jefe_final_letra		;7cbd   ; jefe_final_letra: Una letra
	jp c,jefe_final_sprite		;7cc0   ; jefe_final_sprite: El dibujo del jefe final
	inc (iy+005h)		;7cc3   ; +0x05 estado
	ld a,(0e013h)		;7cc6   ; 0xE013 segunda vuelta
	and a			;7cc9
	jp nz,jefe_final_musica		;7cca   ; jefe_final_musica: Silencio, musica 0x0C, 0xE240 = 9
	ld a,002h		;7ccd
	ld (0e61ch),a		;7ccf   ; 0xE61C fase superada
	jp jefe_final_dibuja		;7cd2   ; jefe_final_dibuja: Al dibujo
jefe_final_musica:		; Silencio, musica 0x0C, 0xE240 = 9
	call 058a8h		;7cd5   ; silencio: Calla todo
	ld a,00ch		;7cd8
	call 0587fh		;7cda   ; pide_musica: Musica A
	ld a,009h		;7cdd
	ld (0e240h),a		;7cdf
	jp jefe_final_sprite		;7ce2   ; jefe_final_sprite: El dibujo del jefe final
jefe_final_6:		; Estado 6: el texto de b02:83B3
	cp 006h		;7ce5
	jr nz,jefe_final_7		;7ce7
	ld hl,00164h		;7ce9
	ld de,083b3h		;7cec
	call 05121h		;7cef
	ld hl,001a4h		;7cf2
	ld de,083b3h		;7cf5
	call 05121h		;7cf8
	ld hl,001e4h		;7cfb
	ld de,083b3h		;7cfe
	call 05121h		;7d01
	ld hl,001edh		;7d04
	ld de,0830ah		;7d07
	call 05121h		;7d0a
	inc (iy+005h)		;7d0d   ; +0x05 estado
	ld (iy+00fh),040h		;7d10   ; +0x0F golpes
	jp jefe_final_dibuja		;7d14   ; jefe_final_dibuja: Al dibujo
jefe_final_7:		; Estado 7
	cp 007h		;7d17
	jr nz,jefe_final_8		;7d19
	dec (iy+00fh)		;7d1b   ; +0x0F golpes
	jp nz,jefe_final_dibuja		;7d1e   ; jefe_final_dibuja: Al dibujo
	ld hl,000ech		;7d21
	ld de,083c9h		;7d24
	call 09338h		;7d27   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,001e4h		;7d2a
	ld de,083b3h		;7d2d
	call 05121h		;7d30
	ld hl,001e4h		;7d33
	ld de,08312h		;7d36
	jp jefe_final_texto		;7d39   ; jefe_final_texto: Guarda casilla y texto
jefe_final_8:		; Estado 8: parpadeo (b02:81D8)
	cp 008h		;7d3c
	jr nz,jefe_final_9		;7d3e
	call 081d8h		;7d40   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;7d43   ; jefe_final_letra: Una letra
	jp c,jefe_final_dibuja		;7d46   ; jefe_final_dibuja: Al dibujo
	inc (iy+005h)		;7d49   ; +0x05 estado
	ld (iy+00fh),00ah		;7d4c   ; +0x0F golpes
	ld (iy+003h),000h		;7d50   ; +0x03 trozo (paso)
	ld (iy+00eh),000h		;7d54   ; +0x0E paso de la curva
	ld hl,0012fh		;7d58
	ld de,0842eh		;7d5b
	call 09338h		;7d5e   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jp jefe_final_dibuja		;7d61   ; jefe_final_dibuja: Al dibujo
jefe_final_9:		; Estado 9
	cp 009h		;7d64
	jp nz,jefe_final_10		;7d66   ; jefe_final_10: Estado 0x0A
	dec (iy+00fh)		;7d69   ; +0x0F golpes
	jp nz,jefe_final_dibuja		;7d6c   ; jefe_final_dibuja: Al dibujo
	ld (iy+00fh),00ah		;7d6f   ; +0x0F golpes
	ld de,08404h		;7d73
	ld a,(iy+003h)		;7d76   ; +0x03 trozo (paso)
	and a			;7d79
	jr z,jefe_final_dibujo		;7d7a
	ld de,0840bh		;7d7c
	cp 001h		;7d7f
	jr z,jefe_final_dibujo		;7d81
	ld de,08412h		;7d83
	cp 002h		;7d86
	jr z,jefe_final_dibujo		;7d88
	ld de,08419h		;7d8a
	cp 003h		;7d8d
	jr z,jefe_final_dibujo		;7d8f
	ld (iy+003h),000h		;7d91   ; +0x03 trozo (paso)
	inc (iy+00eh)		;7d95   ; +0x0E paso de la curva
	ld a,(iy+00eh)		;7d98   ; +0x0E paso de la curva
	cp 001h		;7d9b
	jr z,jefe_final_cosas		;7d9d
	cp 002h		;7d9f
	jr z,jefe_final_colores		;7da1
	ld hl,0f8c0h		;7da3
	ld bc,00010h		;7da6
	ld a,00dh		;7da9
	call 05d90h		;7dab   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0e7c0h		;7dae
	ld (hl),09fh		;7db1
	inc hl			;7db3
	ld (hl),090h		;7db4
	inc hl			;7db6
	ld (hl),040h		;7db7
	ld hl,0016eh		;7db9
	ld de,08433h		;7dbc
	call 09338h		;7dbf   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	ld hl,00224h		;7dc2
	ld de,083b3h		;7dc5
	call 05121h		;7dc8
	ld hl,00264h		;7dcb
	ld de,083b3h		;7dce
	call 05121h		;7dd1
	ld hl,001e4h		;7dd4
	ld de,083b3h		;7dd7
	call 05121h		;7dda
	ld de,0833eh		;7ddd
	ld hl,001e4h		;7de0
	jp jefe_final_texto		;7de3   ; jefe_final_texto: Guarda casilla y texto
jefe_final_dibujo:		; Dibujo en la casilla 0x016E
	inc (iy+003h)		;7de6   ; +0x03 trozo (paso)
	ld hl,0016eh		;7de9
	call 09338h		;7dec   ; b02 dibujo_letras: Un dibujo de letras en la casilla HL
	jp jefe_final_dibuja		;7def   ; jefe_final_dibuja: Al dibujo
jefe_final_cosas:		; Las cosas del final
	ld hl,0f8a0h		;7df2
	ld bc,00010h		;7df5
	ld a,009h		;7df8
	call 05d90h		;7dfa   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0e7a0h		;7dfd
	ld a,060h		;7e00
jefe_final_cosa:		; Una
	ld (hl),09fh		;7e02
	inc hl			;7e04
	ld (hl),a			;7e05
	inc hl			;7e06
	ld (hl),040h		;7e07
	jp jefe_final_dibuja		;7e09   ; jefe_final_dibuja: Al dibujo
jefe_final_colores:		; Colores de las cosas del final
	ld hl,0f8b0h		;7e0c
	ld bc,00010h		;7e0f
	ld a,001h		;7e12
	call 05d90h		;7e14   ; rellena_vram: DE bytes de la VRAM HL con A
	ld hl,0e7b0h		;7e17
	ld a,078h		;7e1a
	jr jefe_final_cosa		;7e1c
jefe_final_10:		; Estado 0x0A
	cp 00ah		;7e1e
	jr nz,jefe_final_11		;7e20
	call 081d8h		;7e22   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;7e25   ; jefe_final_letra: Una letra
	jp c,jefe_final_dibuja		;7e28   ; jefe_final_dibuja: Al dibujo
	ld hl,001e4h		;7e2b
	ld de,083b3h		;7e2e
	call 05121h		;7e31
	ld hl,00224h		;7e34
	ld de,083b3h		;7e37
	call 05121h		;7e3a
	inc (iy+005h)		;7e3d   ; +0x05 estado
	jp jefe_final_dibuja		;7e40   ; jefe_final_dibuja: Al dibujo
jefe_final_11:		; Estado 0x0B: espera a que los jugadores bajen (Y 0xA8)
	cp 00bh		;7e43
	jr nz,jefe_final_12		;7e45
	ld a,(ix+000h)		;7e47   ; +0x00 Y del sprite de arriba
	cp 0a8h		;7e4a
	jp nc,jefe_final_dibuja		;7e4c   ; jefe_final_dibuja: Al dibujo
	ld a,(ix+001h)		;7e4f   ; +0x01 X
	cp 058h		;7e52
	jr c,jefe_final_j2		;7e54
	cp 068h		;7e56
	jr c,jefe_final_texto_3		;7e58
	cp 070h		;7e5a
	jr c,jefe_final_j2		;7e5c
	cp 080h		;7e5e
	jr c,jefe_final_texto_3		;7e60
	cp 088h		;7e62
	jr c,jefe_final_j2		;7e64
	cp 098h		;7e66
	jr c,jefe_final_texto_4		;7e68
jefe_final_j2:		; El jugador 2
	ld a,(0e009h)		;7e6a   ; 0xE009 modo: 0 = 1P, 1 = 2P
	and a			;7e6d
	jr z,jefe_final_dibuja		;7e6e
	ld a,(ix+020h)		;7e70   ; +0x20 jugador 2: Y
	cp 0a8h		;7e73
	jr nc,jefe_final_dibuja		;7e75
	ld a,(ix+021h)		;7e77
	cp 058h		;7e7a
	jr c,jefe_final_j2		;7e7c
	cp 068h		;7e7e
	jr c,jefe_final_texto_3		;7e80
	cp 070h		;7e82
	jr c,jefe_final_j2		;7e84
	cp 080h		;7e86
	jr c,jefe_final_texto_3		;7e88
	cp 088h		;7e8a
	jr c,jefe_final_j2		;7e8c
	cp 098h		;7e8e
	jr c,jefe_final_texto_4		;7e90
	jr jefe_final_dibuja		;7e92
jefe_final_texto_3:		; El texto de b02:839D
	ld hl,001e4h		;7e94
	ld de,0839dh		;7e97
	ld (iy+003h),000h		;7e9a   ; +0x03 trozo (paso)
	inc (iy+005h)		;7e9e   ; +0x05 estado
	jp jefe_final_texto		;7ea1   ; jefe_final_texto: Guarda casilla y texto
jefe_final_texto_4:		; El texto de b02:8359
	inc (iy+005h)		;7ea4   ; +0x05 estado
	ld (iy+003h),001h		;7ea7   ; +0x03 trozo (paso)
	ld hl,001e4h		;7eab
	ld de,08359h		;7eae
	jp jefe_final_texto		;7eb1   ; jefe_final_texto: Guarda casilla y texto
jefe_final_12:		; Ultimo estado: texto letra a letra
	call 081d8h		;7eb4   ; b02 parpadeo_jefe: Cada 8 cuadros cambia entre los dibujos de b02
	call jefe_final_letra		;7eb7   ; jefe_final_letra: Una letra
	jr c,jefe_final_dibuja		;7eba
	ld a,(iy+003h)		;7ebc   ; +0x03 trozo (paso)
	and a			;7ebf
	jr z,jefe_final_texto_5		;7ec0
	ld a,003h		;7ec2
	ld (0e61ch),a		;7ec4   ; 0xE61C fase superada
	ret			;7ec7
jefe_final_texto_5:		; El de b02:83B3
	ld hl,001e4h		;7ec8
	ld de,083b3h		;7ecb
	call 05121h		;7ece
	ld (iy+005h),00bh		;7ed1   ; +0x05 estado
jefe_final_dibuja:		; Al dibujo
	jr jefe_final_sprite		;7ed5
jefe_final_salta:		; Con 0xE240 en 8 o mas, estado 3
	ld a,(0e240h)		;7ed7
	cp 008h		;7eda
	jr c,jefe_final_sprite		;7edc
	ld (iy+005h),003h		;7ede   ; +0x05 estado
jefe_final_sprite:		; El dibujo del jefe final (b15:7F48 o 7F51 el 7)
	ld a,(iy+00ch)		;7ee2   ; +0x0C paso del dibujo
	and 001h		;7ee5
	ld b,a			;7ee7
jefe_final_sprite_tabla:		; La tabla
	ld hl,07f48h		;7ee8
	ld a,(iy+004h)		;7eeb   ; +0x04 tipo
	cp 007h		;7eee
	jr nz,jefe_final_sprite_pon		;7ef0
	ld hl,07f51h		;7ef2
jefe_final_sprite_pon:		; Pinta
	ld a,b			;7ef5
	add a,a			;7ef6
	add a,b			;7ef7
	call 0938dh		;7ef8   ; b02 tabla_byte: A =
	ld (iy+002h),a		;7efb   ; +0x02 dibujo
	add a,004h		;7efe
	ld (iy+012h),a		;7f00   ; +0x12 dibujo del segundo
	inc hl			;7f03
	ld a,(hl)			;7f04
	ld (iy+022h),a		;7f05
	add a,004h		;7f08
	ld (iy+032h),a		;7f0a
	inc hl			;7f0d
	ld a,(hl)			;7f0e
	ld (iy+042h),a		;7f0f   ; +0x42 pieza 3: dibujo
	add a,004h		;7f12
	ld (iy+052h),a		;7f14   ; +0x52 pieza 4: dibujo
	ld a,(iy+00ah)		;7f17   ; +0x0A Y
	ld (iy+000h),a		;7f1a   ; +0x00 Y del sprite
	ld (iy+010h),a		;7f1d   ; +0x10 Y del segundo sprite
	add a,010h		;7f20
	ld (iy+020h),a		;7f22   ; +0x20 pieza 2: Y
	ld (iy+030h),a		;7f25
	ld (iy+040h),a		;7f28   ; +0x40 pieza 3: Y
	ld (iy+050h),a		;7f2b   ; +0x50 pieza 4: Y
	ld a,(iy+00bh)		;7f2e   ; +0x0B X
	ld (iy+001h),a		;7f31   ; +0x01 X del sprite
	ld (iy+011h),a		;7f34
	sub 008h		;7f37
	ld (iy+021h),a		;7f39   ; +0x21 pieza 2: X
	ld (iy+031h),a		;7f3c
	add a,010h		;7f3f
	ld (iy+041h),a		;7f41   ; +0x41 pieza 3: X
	ld (iy+051h),a		;7f44   ; +0x51 pieza 4: X
	ret			;7f47

; ----------------------------------------------------------------------
; DATOS jefe_final_dibujos: Los dibujos del jefe final (3 bytes por paso)
;   0x7f48..0x7f5a  (18 bytes)
DATA_jefe_final_dibujos:
	defb 080h,0b0h,0c8h,088h,0b8h,0d0h,090h,0c0h,0d8h,098h,0b0h,0c8h,0a0h,0b8h,0d0h,0a8h	; 7f48  ................
	defb 0c0h,0d8h	; 7f58

; ======================================================================
; CODIGO 0x7f5a..0x7ffe  (164 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== La explosion del jefe =====
; ----------------------------------------------------------------------
explosion_jefe:		; Cosa 0x1E: 16 trozos desde el centro del jefe, cada uno con su modo de movimiento (b02:801E); a los 0x90 cuadros, fase superada
	ld a,(iy+003h)		;7f5a   ; +0x03 trozo (paso)
	and a			;7f5d
	jr nz,explosion_mueve		;7f5e
	ld b,010h		;7f60
	push iy		;7f62
	ld l,(iy+00ah)		;7f64   ; +0x0A Y
	ld h,(iy+00bh)		;7f67   ; +0x0B X
explosion_trozo:		; Cada trozo en el sitio del jefe
	ld (iy+00ah),l		;7f6a   ; +0x0A Y
	ld (iy+00bh),h		;7f6d   ; +0x0B X
	ld (iy+00ch),l		;7f70   ; +0x0C paso del dibujo
	ld (iy+00dh),h		;7f73   ; +0x0D paso
	ld (iy+00eh),l		;7f76   ; +0x0E paso de la curva
	ld (iy+00fh),h		;7f79   ; +0x0F golpes
	ld (iy+007h),a		;7f7c   ; +0x07 direccion (0 der, 0xFF izq)
	inc a			;7f7f
	ld (iy+009h),a		;7f80   ; +0x09 recarga
	inc a			;7f83
	ld (iy+003h),001h		;7f84   ; +0x03 trozo (paso)
	ld (iy+006h),000h		;7f88   ; +0x06 cuadros
	ld (iy+008h),000h		;7f8c   ; +0x08 cuenta
	ld (iy+002h),070h		;7f90   ; +0x02 dibujo
	ld de,00010h		;7f94   ; fichas de 16 bytes
	add iy,de		;7f97   ; la siguiente
	djnz explosion_trozo		;7f99
	xor a			;7f9b
	ld (0e62ah),a		;7f9c
	ld hl,0f8a0h		;7f9f
	ld bc,00100h		;7fa2
	ld a,00eh		;7fa5
	call 05d90h		;7fa7   ; rellena_vram: DE bytes de la VRAM HL con A
	pop iy		;7faa
	ret			;7fac
explosion_mueve:		; Los 16 trozos se mueven (b02:801E) y parpadean
	push iy		;7fad
	ld b,010h		;7faf
	push bc			;7fb1
	call 0801eh		;7fb2   ; b02 mueve_por_tabla: Mueve la pieza IY segun su modo
	inc (iy+003h)		;7fb5   ; +0x03 trozo (paso)
	ld a,(iy+003h)		;7fb8   ; +0x03 trozo (paso)
	push af			;7fbb
	cp 014h		;7fbc
	jr c,explosion_parpadeo		;7fbe
	call 08029h		;7fc0   ; b02 mueve_por_tabla_2: Lo mismo con IY + 2
explosion_parpadeo:		; Pasado el cuadro 0x14, uno si y uno no
	pop af			;7fc3
	cp 014h		;7fc4
	jr c,explosion_pos		;7fc6
	and 001h		;7fc8
	jr nz,explosion_pos_2		;7fca
explosion_pos:		; Posicion
	ld e,(iy+00ah)		;7fcc   ; +0x0A Y
	ld d,(iy+00bh)		;7fcf   ; +0x0B X
	jr explosion_sprite		;7fd2
explosion_pos_2:		; La otra
	ld e,(iy+00ch)		;7fd4   ; +0x0C paso del dibujo
	ld d,(iy+00dh)		;7fd7   ; +0x0D paso
explosion_sprite:		; Su sprite; fuera de la pantalla se apaga
	ld (iy+000h),e		;7fda   ; +0x00 Y del sprite
	ld (iy+001h),d		;7fdd   ; +0x01 X del sprite
	ld a,(iy+00ah)		;7fe0   ; +0x0A Y
	cp 0b8h		;7fe3
	jr nc,explosion_trozo_fuera		;7fe5
	cp 020h		;7fe7
	jr c,explosion_trozo_fuera		;7fe9
	ld a,(iy+00bh)		;7feb   ; +0x0B X
	cp 008h		;7fee
	jr c,explosion_trozo_fuera		;7ff0
	cp 0e8h		;7ff2
	jr c,$+10		;7ff4
explosion_trozo_fuera:		; Fuera (Y 0xEC); sigue en b02:8000 (la instruccion de 7FFE esta partida)
	ld a,0ech		;7ff6
	ld (iy+00ah),a		;7ff8   ; +0x0A Y
	defb 0fdh,077h,00ch		;7ffb

; ----------------------------------------------------------------------
; DATOS instruccion_partida_b15: Los dos primeros bytes de `ld de,0010h` (11
;   10): el 00 es el primer byte del banco 2 (b02:8000)
;   0x7ffe..0x8000  (2 bytes)
L_7FFE:
	defb 011h,010h	; 7ffe
