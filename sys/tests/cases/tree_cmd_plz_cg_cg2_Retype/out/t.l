plzsys 0.00                              
   1        ! Retype.p: /usr/lib/plzcg2 0xbe68..0xc22a (PLZ/SYS), its data 0x96e0..0x97bc: the sizes of constants, conversions and
   2          operators !
   3        
   4        retype MODULE
   5        
   6        CONSTANT
   7          ZLDC := 0
   8          SBYTE := 1
   9          SWORD := 3
  10          SLONG := 7
  11          SMULT := %10
  12          ZCALL := %16
  13          SCONST := %30
  14          SFLEX := %31
  15          SCONV := %32
  16          SLCALL := %33
  17          ZS2I := %3C
  18          ZB2W := %3D
  19          ZW2B := %3E
  20          ZW2L := %3F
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
  31          SVOID := %FF
  32        
  33        TYPE
  34          PNODE ^NODE
  35          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  36        
  37        EXTERNAL
  38          fatal PROCEDURE (BYTE)
  39          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  40          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  41          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  42          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  43          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  44          setnsize PROCEDURE (PNODE BYTE)
  45        
  46        INTERNAL
  47          sccsid ARRAY [* BYTE] := '@[$]Retype.p%T1.1 11/05/81 12:18:46 - 87wega3.2c.%00'
  48        
  49        INTERNAL
  50        
  51          cnvfrom PROCEDURE (p PNODE) RETURNS (size BYTE)
  52          ENTRY
  53   1        IF nodesub(p)
  54            CASE ZB2W ZB2L ZB2S ZS2I ZS2LI ZS2B THEN
  55   2          size := SBYTE
  56            CASE ZW2B ZW2L ZI2LI ZI2S THEN
  57   3          size := SWORD
  58            CASE ZL2W ZL2B ZLI2S ZLI2I THEN
  59   4          size := SLONG
  60            ELSE
  61   5          fatal(160)
  62            FI
  63   6      END cnvfrom
  64        
  65          cnvto PROCEDURE (p PNODE) RETURNS (size BYTE)
  66          ENTRY
  67   1        IF nodesub(p)
  68            CASE ZW2B ZL2B ZS2B ZI2S ZLI2S ZB2S THEN
  69   2          size := SBYTE
  70            CASE ZB2W ZL2W ZS2I ZLI2I THEN
  71   3          size := SWORD
  72            CASE ZB2L ZW2L ZS2LI ZI2LI THEN
  73   4          size := SLONG
  74            ELSE
  75   5          fatal(160)
  76            FI
  77   6      END cnvto
  78        
  79          constsize PROCEDURE (p PNODE) RETURNS (size BYTE)
  80          ENTRY
  81   1        IF nodeop(p)
  82            CASE ZLDC THEN
  83   2          IF nodeval(p) < %0100 THEN
  84   3            size := %22
  85              ELSE
  86   4            size := %21
  87              FI
  88            ELSE
  89   5          fatal(161)
  90            FI
  91   6      END constsize
  92        
  93          isfixed PROCEDURE (size BYTE) RETURNS (yes BYTE)
  94          ENTRY
  95   1        IF size
  96            CASE SBYTE SWORD SLONG SMULT THEN
  97   2          yes := 1
  98            ELSE
  99   3          yes := 0
 100            FI
 101   4      END isfixed
 102        
 103          smaller PROCEDURE (a BYTE, b BYTE) RETURNS (r BYTE)
 104          ENTRY
 105   1        IF a < b THEN
 106   2          r := a
 107            ELSE
 108   3          r := b
 109            FI
 110   4      END smaller
 111        
 112          realsize PROCEDURE (size BYTE) RETURNS (r BYTE)
 113          ENTRY
 114   1        IF size
 115            CASE %22 THEN
 116   2          r := SBYTE
 117            CASE %21 THEN
 118   3          r := SWORD
 119            CASE %20 THEN
 120   4          r := SWORD
 121            CASE SBYTE SWORD SLONG THEN
 122   5          r := size
 123            ELSE
 124   6          fatal(162)
 125            FI
 126   7      END realsize
 127        
 128          common PROCEDURE (a BYTE, b BYTE) RETURNS (r BYTE)
 129          ENTRY
 130   1        IF isfixed(b) = 1 THEN
 131   2          r := b
 132            ELSE
 133   3          IF isfixed(a) = 1 THEN
 134   4            r := a
 135              ELSE
 136   5            r := realsize(smaller(a, b))
 137              FI
 138            FI
 139   6      END common
 140        
 141          sonsize PROCEDURE (p PNODE) RETURNS (size BYTE)
 142          LOCAL
 143            k BYTE
 144            q PNODE
 145            s BYTE
 146          ENTRY
 147   1        size := SVOID
 148   2        k := 0
 149            DO
 150   3          q := son(p, k)
 151   4          IF q = NIL THEN EXIT FI
 152   5          s := nodesize(q)
 153   6          IF s
 154              CASE SCONV THEN
 155   7            size := cnvto(q)
 156              CASE SLCALL THEN
 157   8            size := SLONG
 158              CASE SCONST THEN
 159   9            size := smaller(size, constsize(q))
 160              CASE SFLEX THEN
 161  10            size := smaller(size, sonsize(q))
 162              ELSE
 163  11            size := s
 164              FI
 165  12          IF isfixed(size) = 1 THEN EXIT FI
 166  13          k += 1
 167            OD
 168  14      END sonsize
 169        
 170        GLOBAL
 171        
 172          retype PROCEDURE (p PNODE, size BYTE)
 173          LOCAL
 174            s BYTE
 175            k BYTE
 176          ENTRY
 177   1        IF nodeop(p)
 178            CASE ZCALL THEN
 179   2          IF size = SLCALL THEN setnsize(p, SLONG) FI
 180   4          s := %20
 181            ELSE
 182   5          s := nodesize(p)
 183   6          IF s
 184              CASE SCONST THEN
 185   7            setnsize(p, realsize(size))
 186              CASE SCONV THEN
 187   8            s := cnvfrom(p)
 188   9            setnsize(p, cnvto(p))
 189              CASE SFLEX THEN
 190  10            s := common(size, sonsize(p))
 191  11            setnsize(p, s)
 192              FI
 193            FI
 194  12        k := 0
 195            DO
 196  13          IF son(p, k) = NIL THEN EXIT FI
 197  14          retype(son(p, k), s)
 198  15          k += 1
 199            OD
 200  16      END retype
 201        
 202        END retype
