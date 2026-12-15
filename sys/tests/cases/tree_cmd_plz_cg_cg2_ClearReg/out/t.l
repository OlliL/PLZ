plzsys 0.00                              
   1        ! ClearReg.p: /usr/lib/plzcg2 0x3e3e..0x4120 (PLZ/SYS), its data 0x639e..0x63ea: a register to 0, the sign into it,
   2          its use for a value !
   3        
   4        clearreg MODULE
   5        
   6        CONSTANT
   7          RHIGH := 0
   8          SBYTE := 1
   9          MREG := 2
  10          SWORD := 3
  11          SLONG := 7
  12          IEXTS := %0A
  13          SQUAD := %0F
  14          RWHOLE := %20
  15          IXOR := %25
  16          RHIHALF := %30
  17          RLOHALF := %40
  18        
  19        TYPE
  20          PDESC ^DESC
  21          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  22          PSPEC ^SPEC
  23          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  24        
  25        EXTERNAL
  26          fatal PROCEDURE (BYTE)
  27          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  28          setreg PROCEDURE (PDESC WORD)
  29          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  30          freedesc PROCEDURE (PDESC)
  31          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  32          regsize PROCEDURE (WORD) RETURNS (BYTE)
  33          regnum PROCEDURE (WORD) RETURNS (BYTE)
  34          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  35          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  36          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  37        
  38        INTERNAL
  39          sccsid ARRAY [* BYTE] := '@[$]ClearReg.p%T1.1 11/05/81 12:06:21 - 87wega3.2c.%00'
  40        
  41        GLOBAL
  42        
  43          clearreg PROCEDURE (reg WORD)
  44          LOCAL
  45            o PDESC
  46            u1 WORD
  47          ENTRY
  48   1        IF reg = 0 THEN fatal(46) FI
  49   3        IF regsize(reg)
  50            CASE SBYTE THEN
  51   4          o := newdesc(MREG, SBYTE)
  52   5          setreg(o, reg)
  53   6          gen2(IXOR, SBYTE, o, o)
  54            CASE SWORD THEN
  55   7          o := newdesc(MREG, SWORD)
  56   8          setreg(o, reg)
  57   9          gen2(IXOR, SWORD, o, o)
  58            CASE SLONG THEN
  59  10          o := newdesc(MREG, SLONG)
  60  11          setreg(o, related(reg, RHIHALF))
  61  12          gen2(IXOR, SWORD, o, o)
  62  13          setreg(o, related(reg, RLOHALF))
  63  14          gen2(IXOR, SWORD, o, o)
  64            FI
  65  15        freedesc(o)
  66  16      END clearreg
  67        
  68          signext PROCEDURE (reg WORD)
  69          LOCAL
  70            o PDESC
  71            u1 WORD
  72          ENTRY
  73   1        IF reg = 0 THEN fatal(47) FI
  74   3        IF regsize(reg)
  75            CASE SWORD THEN
  76   4          o := newdesc(MREG, SWORD)
  77   5          setreg(o, reg)
  78   6          gen2(IEXTS, SBYTE, o, NIL)
  79            CASE SLONG THEN
  80   7          o := newdesc(MREG, SLONG)
  81   8          setreg(o, reg)
  82   9          gen2(IEXTS, SWORD, o, NIL)
  83            CASE SQUAD THEN
  84  10          o := newdesc(MREG, SQUAD)
  85  11          setreg(o, related(reg, RHIHALF))
  86  12          gen2(IEXTS, SLONG, o, NIL)
  87            ELSE
  88  13          fatal(48)
  89            FI
  90  14        freedesc(o)
  91  15      END signext
  92        
  93        INTERNAL
  94        
  95          ! R0 .. R7: their halves are registers. !
  96          hasbytes PROCEDURE (reg WORD) RETURNS (yes BYTE)
  97          LOCAL
  98            grp BYTE
  99          ENTRY
 100   1        yes := 0
 101   2        IF reg <> 0 THEN
 102   3          grp := BYTE (reg / %0100)
 103   4          IF grp < 2 THEN yes := 1 FI
 104            FI
 105   6      END hasbytes
 106        
 107        GLOBAL
 108        
 109          ! The register or a larger one that holds it is what s asks for. !
 110          fits PROCEDURE (reg WORD, s PSPEC) RETURNS (yes BYTE)
 111          LOCAL
 112            size BYTE
 113            min BYTE
 114          ENTRY
 115   1        yes := 0
 116   2        IF reg <> 0 ANDIF (sbyter(s) <> 1 ORIF hasbytes(reg) <> 0) ANDIF (snot0(s) <> 1 ORIF regnum(reg) <> 0) THEN
 117   3          size := regsize(reg)
 118   4          min := smin(s)
 119              DO
 120   5            IF size >= min THEN EXIT FI
 121   6            reg := related(reg, RHIGH)
 122   7            reg := related(reg, RWHOLE)
 123   8            size := regsize(reg)
 124   9            IF reg = 0 THEN RETURN FI
 125              OD
 126  10          yes := 1
 127            FI
 128  11      END fits
 129        
 130        END clearreg
