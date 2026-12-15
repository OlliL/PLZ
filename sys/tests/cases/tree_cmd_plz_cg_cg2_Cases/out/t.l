plzsys 0.00                              
   1        ! Cases.p: /usr/lib/plzcg2 0x3bf6..0x3e3e (PLZ/SYS), its data 0x6362..0x639e: CASE !
   2        
   3        cases MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          WREG := 0
   8          SBYTE := 1
   9          MREG := 2
  10          MIR := 3
  11          SWORD := 3
  12          SLONG := 7
  13          ISJP := %27
  14          ICASE := %28
  15        
  16        TYPE
  17          PDESC ^DESC
  18          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  19          PSPEC ^SPEC
  20          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  21          PNODE ^NODE
  22          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  23        
  24        EXTERNAL
  25          puttb PROCEDURE (BYTE)
  26          puttw PROCEDURE (WORD)
  27          fatal PROCEDURE (BYTE)
  28          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  29          gen4 PROCEDURE (BYTE BYTE PDESC PDESC PDESC PDESC)
  30          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  31          setreg PROCEDURE (PDESC WORD)
  32          setbase PROCEDURE (PDESC WORD)
  33          setval PROCEDURE (PDESC WORD)
  34          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  35          freedesc PROCEDURE (PDESC)
  36          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  37          pushregs PROCEDURE
  38          popregs PROCEDURE
  39          findreg PROCEDURE (BYTE BYTE BYTE) RETURNS (WORD)
  40          usereg PROCEDURE (WORD BYTE)
  41          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  42          freespec PROCEDURE (PSPEC)
  43          zcbyte PROCEDURE RETURNS (BYTE)
  44          zcpos PROCEDURE RETURNS (WORD)
  45          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  46          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  47          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  48          adrsize BYTE
  49          dconst DESC
  50          dlabel DESC
  51        
  52        INTERNAL
  53          sccsid ARRAY [* BYTE] := '@[$]Cases.p%T1.1 11/05/81 12:06:03 - 87wega3.2c.%00'
  54        
  55        GLOBAL
  56        
  57          ! The table copied: values and addresses. !
  58          casetab PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
  59          LOCAL
  60            n WORD
  61            adr WORD
  62            size BYTE
  63          ENTRY
  64   1        size := nodesize(p)
  65   2        n := nodeval(p)
  66   3        setval(#dconst, n)
  67   4        gen2(ICASE, size, #dconst, NIL)
  68            DO
  69   5          IF n = 0 THEN EXIT FI
  70   6          IF size
  71              CASE SBYTE THEN
  72   7            puttb(zcbyte)
  73              CASE SWORD THEN
  74   8            puttb(zcbyte)
  75   9            puttb(zcbyte)
  76              CASE SLONG THEN
  77  10            puttb(zcbyte)
  78  11            puttb(zcbyte)
  79  12            puttb(zcbyte)
  80  13            puttb(zcbyte)
  81              FI
  82  14          adr := WORD zcbyte * %0100
  83  15          adr += WORD zcbyte
  84  16          puttw(zcpos + adr)
  85  17          n -= 1
  86            OD
  87  18      END casetab
  88        
  89          casejump PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
  90          LOCAL
  91            reg WORD
  92            s1 PSPEC
  93            o2 PDESC
  94            o3 PDESC
  95          ENTRY
  96   1        s1 := newspec(WREG, nodesize(p), SNONE, 0, 0)
  97   2        pushregs
  98   3        r := eval(son(p, 0), s1)
  99   4        popregs
 100   5        r := coerce(r, s1)
 101   6        reg := findreg(adrsize, 0, 1)
 102   7        IF reg = 0 THEN fatal(43) FI
 103   9        usereg(reg, 0)
 104  10        o2 := newdesc(MIR, adrsize)
 105  11        setbase(o2, reg)
 106  12        reg := findreg(SWORD, 0, 0)
 107  13        IF reg = 0 THEN fatal(43) FI
 108  15        usereg(reg, 0)
 109  16        o3 := newdesc(MREG, SWORD)
 110  17        setreg(o3, reg)
 111  18        setval(#dlabel, nodeval(p))
 112  19        gen4(ISJP, nodesize(p), r, o2, o3, #dlabel)
 113  20        freespec(s1)
 114  21        freedesc(r)
 115  22        freedesc(o2)
 116  23        freedesc(o3)
 117  24        r := NIL
 118  25      END casejump
 119        
 120        END cases
