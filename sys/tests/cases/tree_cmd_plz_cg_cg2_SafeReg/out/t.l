plzsys 0.00                              
   1        ! SafeReg.p: /usr/lib/plzcg2 0x5922..0x59d2 (PLZ/SYS), its data 0x65da..0x660c: the registers R8 to R13 in the frame !
   2        
   3        safereg MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          TFRAME := 4
   8          MX := 5
   9          ILDM := %13
  10          ISTMS := %33
  11        
  12        TYPE
  13          PDESC ^DESC
  14          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  15        
  16        EXTERNAL
  17          gen4raw PROCEDURE (BYTE BYTE PDESC PDESC PDESC PDESC)
  18          settag PROCEDURE (PDESC BYTE WORD)
  19          setreg PROCEDURE (PDESC WORD)
  20          setindex PROCEDURE (PDESC WORD)
  21          setval PROCEDURE (PDESC WORD)
  22          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  23          freedesc PROCEDURE (PDESC)
  24          regfpo WORD
  25          dsaved DESC
  26          dconst DESC
  27        
  28        INTERNAL
  29          sccsid ARRAY [* BYTE] := '@[$]SafeReg.p%T1.1 11/05/81 12:19:08 - 87wega3.2c.%00'
  30        
  31        GLOBAL
  32        
  33          ! load 0: back. !
  34          saveframe PROCEDURE (load BYTE)
  35          LOCAL
  36            o1 PDESC
  37            o2 PDESC
  38            o3 PDESC
  39          ENTRY
  40   1        o1 := #dsaved
  41   2        setreg(o1, %0202)
  42   3        o2 := newdesc(MX, SNONE)
  43   4        settag(o2, TFRAME, WORD (-%0C))
  44   5        setindex(o2, regfpo)
  45   6        o3 := #dconst
  46   7        setval(o3, 5)
  47   8        IF load = 0 THEN
  48   9          gen4raw(ILDM, SNONE, o1, o2, o3, NIL)
  49            ELSE
  50  10          gen4raw(ISTMS, SNONE, o2, o1, o3, NIL)
  51            FI
  52  11        freedesc(o2)
  53  12      END saveframe
  54        
  55        END safereg
