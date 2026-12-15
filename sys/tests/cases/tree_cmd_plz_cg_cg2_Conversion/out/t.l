plzsys 0.00                              
   1        ! Conversion.p: /usr/lib/plzcg2 0xa476..0xa922 (PLZ/SYS), its data 0x8728..0x8804: from one type to another !
   2        
   3        conversion MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          WREG := 0
   8          SBYTE := 1
   9          MREG := 2
  10          SWORD := 3
  11          SLONG := 7
  12          IEXTS := %0A
  13          RWHOLE := %20
  14          IXOR := %25
  15          RHIHALF := %30
  16          ZS2I := %3C
  17          ZB2W := %3D
  18          ZW2B := %3E
  19          ZW2L := %3F
  20          RLOHALF := %40
  21          ZL2W := %40
  22          ZB2L := %41
  23          ZL2B := %42
  24          ZI2LI := %43
  25          ZS2LI := %44
  26          ZI2S := %45
  27          ZLI2S := %46
  28          ZLI2I := %47
  29          ZB2S := %48
  30          ZS2B := %49
  31        
  32        TYPE
  33          PDESC ^DESC
  34          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  35          PSPEC ^SPEC
  36          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  37          PNODE ^NODE
  38          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  39          RNG RECORD [lo BYTE hi BYTE code BYTE how BYTE]
  40        
  41        EXTERNAL
  42          fatal PROCEDURE (BYTE)
  43          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  44          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  45          dreg PROCEDURE (PDESC) RETURNS (WORD)
  46          setsize PROCEDURE (PDESC BYTE)
  47          setreg PROCEDURE (PDESC WORD)
  48          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  49          freedesc PROCEDURE (PDESC)
  50          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  51          pushregs PROCEDURE
  52          popregs PROCEDURE
  53          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  54          regsize PROCEDURE (WORD) RETURNS (BYTE)
  55          larger PROCEDURE (BYTE BYTE) RETURNS (BYTE)
  56          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  57          freespec PROCEDURE (PSPEC)
  58          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  59          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  60          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  61          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  62          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  63          ranges ARRAY [40 RNG]
  64        
  65        INTERNAL
  66          sccsid ARRAY [* BYTE] := '@[$]Conversion.p%T1.1 11/05/81 12:08:20 - 87wega3.2c.%00'
  67        
  68        INTERNAL
  69        
  70          cnvspec PROCEDURE (op BYTE, s PSPEC) RETURNS (r PSPEC)
  71          LOCAL
  72            size BYTE
  73            min BYTE
  74            byter BYTE
  75          ENTRY
  76   1        IF op
  77            CASE ZB2W ZB2L ZS2I ZS2LI THEN
  78   2          size := SBYTE
  79            CASE ZW2B ZW2L ZI2S ZI2LI THEN
  80   3          size := SWORD
  81            CASE ZL2B ZL2W ZLI2S ZLI2I THEN
  82   4          size := SLONG
  83            ELSE
  84   5          fatal(65)
  85            FI
  86   6        IF op
  87            CASE ZB2W ZS2I THEN
  88   7          min := SWORD
  89   8          byter := sbyter(s)
  90            CASE ZB2L ZW2L ZS2LI ZI2LI THEN
  91   9          min := SLONG
  92  10          byter := sbyter(s)
  93            CASE ZL2W ZLI2I THEN
  94  11          min := SNONE
  95  12          byter := sbyter(s)
  96            CASE ZW2B ZL2B ZI2S ZLI2S THEN
  97  13          min := SNONE
  98  14          byter := 1
  99            FI
 100  15        r := newspec(WREG, size, larger(smin(s), min), byter, snot0(s))
 101  16      END cnvspec
 102        
 103          cnvreg PROCEDURE (op BYTE, o PDESC) RETURNS (r PDESC)
 104          LOCAL
 105            reg WORD
 106          ENTRY
 107   1        reg := dreg(o)
 108   2        IF op
 109            CASE ZB2W ZW2L ZS2I ZI2LI THEN
 110   3          reg := related(reg, RWHOLE)
 111            CASE ZB2L ZS2LI THEN
 112   4          reg := related(reg, RWHOLE)
 113   5          reg := related(reg, RWHOLE)
 114            CASE ZW2B ZL2W ZI2S ZLI2I THEN
 115   6          reg := related(reg, RLOHALF)
 116            CASE ZL2B ZLI2S THEN
 117   7          reg := related(reg, RLOHALF)
 118   8          reg := related(reg, RLOHALF)
 119            ELSE
 120   9          fatal(65)
 121            FI
 122  10        setreg(o, reg)
 123  11        setsize(o, regsize(reg))
 124  12        r := o
 125  13      END cnvreg
 126        
 127          cnvcode PROCEDURE (op BYTE, o PDESC)
 128          LOCAL
 129            o2 PDESC
 130            reg WORD
 131            r WORD
 132            size BYTE
 133          ENTRY
 134   1        o2 := newdesc(MREG, SNONE)
 135   2        reg := dreg(o)
 136   3        IF op
 137            CASE ZB2L THEN
 138   4          r := related(reg, RLOHALF)
 139   5          r := related(r, RHIHALF)
 140   6          setreg(o2, r)
 141   7          setsize(o2, SBYTE)
 142   8          gen2(IXOR, SBYTE, o2, o2)
 143            FI
 144   9        IF op
 145            CASE ZB2W ZB2L ZW2L THEN
 146  10          r := related(reg, RHIHALF)
 147  11          setreg(o2, r)
 148  12          setsize(o2, regsize(r))
 149  13          gen2(IXOR, regsize(r), o2, o2)
 150            FI
 151  14        IF op
 152            CASE ZS2LI THEN
 153  15          r := related(reg, RLOHALF)
 154  16          size := SBYTE
 155  17          setreg(o2, r)
 156  18          setsize(o2, SWORD)
 157  19          gen2(IEXTS, size, o2, NIL)
 158            FI
 159  20        IF op
 160            CASE ZS2I ZS2LI ZI2LI THEN
 161  21          setreg(o2, reg)
 162  22          setsize(o2, regsize(reg))
 163  23          size := regsize(related(reg, RHIHALF))
 164  24          gen2(IEXTS, size, o2, NIL)
 165            FI
 166  25        freedesc(o2)
 167  26      END cnvcode
 168        
 169        GLOBAL
 170        
 171          convert PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 172          LOCAL
 173            s1 PSPEC
 174            op BYTE
 175          ENTRY
 176   1        op := nodesub(p)
 177   2        IF op
 178            CASE ZB2S ZS2B THEN
 179   3          r := eval(son(p, 0), s)
 180            ELSE
 181   4          s1 := cnvspec(op, s)
 182   5          pushregs
 183   6          r := eval(son(p, 0), s1)
 184   7          popregs
 185   8          r := coerce(r, s1)
 186   9          r := cnvreg(op, r)
 187  10          cnvcode(op, r)
 188  11          freespec(s1)
 189            FI
 190  12      END convert
 191        
 192          findrange PROCEDURE (pre BYTE, b BYTE) RETURNS (k BYTE)
 193          ENTRY
 194   1        IF pre = %3E THEN
 195   2          k := %17
 196            ELSE
 197   3          k := 0
 198            FI
 199            DO
 200   4          IF ranges[k].hi >= b THEN EXIT FI
 201   5          k += 1
 202            OD
 203   6        IF ranges[k].lo > b THEN k := %27 FI
 204   8      END findrange
 205        
 206        END conversion
