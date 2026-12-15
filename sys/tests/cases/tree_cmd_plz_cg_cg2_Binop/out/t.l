plzsys 0.00                              
   1        ! Binop.p: /usr/lib/plzcg2 0x3472..0x3bf6 (PLZ/SYS), its data 0x62e6..0x6362: operators with two operands, ABS, NEG,
   2          NOT !
   3        
   4        binop MODULE
   5        
   6        CONSTANT
   7          IADD := 0
   8          SNONE := 0
   9          WREG := 0
  10          IAND := 1
  11          SBYTE := 1
  12          IBIT := 2
  13          MREG := 2
  14          WSRC := 2
  15          SWORD := 3
  16          ICOM := 5
  17          SLONG := 7
  18          IJR := %0D
  19          ILD := %0E
  20          RLOW := %10
  21          INEG := %15
  22          IOR := %17
  23          ISUB := %23
  24          IXOR := %25
  25          RHIHALF := %30
  26          ZADD := %30
  27          ZSUB := %31
  28          ZAND := %35
  29          ZIOR := %36
  30          ZXOR := %37
  31          ZABS := %38
  32          ZNEG := %39
  33          ZNOT := %3A
  34          RLOHALF := %40
  35        
  36        TYPE
  37          PDESC ^DESC
  38          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  39          PSPEC ^SPEC
  40          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  41          PNODE ^NODE
  42          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  43        
  44        EXTERNAL
  45          fatal PROCEDURE (BYTE)
  46          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  47          usedesc PROCEDURE (PDESC)
  48          clearreg PROCEDURE (WORD)
  49          regdesc PROCEDURE (PSPEC) RETURNS (PDESC)
  50          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  51          dreg PROCEDURE (PDESC) RETURNS (WORD)
  52          setreg PROCEDURE (PDESC WORD)
  53          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  54          freedesc PROCEDURE (PDESC)
  55          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  56          order4 PROCEDURE (PNODE PDESC PSPEC PDESC PSPEC) RETURNS (PDESC PSPEC PDESC PSPEC)
  57          orderspec PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  58          pushregs PROCEDURE
  59          popregs PROCEDURE
  60          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  61          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  62          freespec PROCEDURE (PSPEC)
  63          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  64          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  65          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  66          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  67          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  68          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  69          adrsize BYTE
  70          dimm1 DESC
  71          dimm4 DESC
  72          dimm7 DESC
  73          dimm15 DESC
  74          dcceq DESC
  75        
  76        INTERNAL
  77          sccsid ARRAY [* BYTE] := '@[$]Binop.p%T1.1 11/05/81 12:05:35 - 87wega3.2c.%00'
  78        
  79        INTERNAL
  80        
  81          binopinst PROCEDURE (op BYTE) RETURNS (r BYTE)
  82          ENTRY
  83   1        IF op
  84            CASE ZADD THEN
  85   2          r := IADD
  86            CASE ZSUB THEN
  87   3          r := ISUB
  88            CASE ZAND THEN
  89   4          r := IAND
  90            CASE ZIOR THEN
  91   5          r := IOR
  92            CASE ZXOR THEN
  93   6          r := IXOR
  94            ELSE
  95   7          fatal(35)
  96            FI
  97   8      END binopinst
  98        
  99          ! AND, OR, XOR of LONG: in two halves. !
 100          islogl PROCEDURE (p PNODE) RETURNS (yes BYTE)
 101          ENTRY
 102   1        yes := 0
 103   2        IF nodesize(p) = SLONG THEN
 104   3          IF nodesub(p)
 105              CASE ZAND ZIOR ZXOR THEN
 106   4            yes := 1
 107              FI
 108            FI
 109   5      END islogl
 110        
 111          twice PROCEDURE (op BYTE, o1 PDESC, o2 PDESC)
 112          LOCAL
 113            p1 PDESC
 114            p2 PDESC
 115          ENTRY
 116   1        p1 := newdesc(MREG, SWORD)
 117   2        p2 := newdesc(MREG, SWORD)
 118   3        setreg(p1, related(dreg(o1), RLOHALF))
 119   4        setreg(p2, related(dreg(o2), RLOHALF))
 120   5        gen2(op, SWORD, p1, p2)
 121   6        setreg(p1, related(dreg(o1), RHIHALF))
 122   7        setreg(p2, related(dreg(o2), RHIHALF))
 123   8        gen2(op, SWORD, p1, p2)
 124   9        freedesc(p1)
 125  10        freedesc(p2)
 126  11      END twice
 127        
 128          binspecs PROCEDURE (p PNODE, s PSPEC) RETURNS (s1 PSPEC, s2 PSPEC)
 129          ENTRY
 130   1        s1 := newspec(WREG, nodesize(p), smin(s), sbyter(s), snot0(s))
 131   2        IF islogl(p) = 1 THEN
 132   3          s2 := newspec(WREG, nodesize(p), SNONE, 0, 0)
 133            ELSE
 134   4          s2 := newspec(WSRC, nodesize(p), SNONE, 0, 0)
 135            FI
 136   5        s1, s2 := orderspec(p, s1, s2)
 137   6      END binspecs
 138        
 139        GLOBAL
 140        
 141          binary PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 142          LOCAL
 143            s1 PSPEC
 144            s2 PSPEC
 145            o2 PDESC
 146          ENTRY
 147   1        s1, s2 := binspecs(p, s)
 148   2        pushregs
 149   3        r := eval(son(p, 0), s1)
 150   4        popregs
 151   5        pushregs
 152   6        usedesc(r)
 153   7        o2 := eval(son(p, 1), s2)
 154   8        popregs
 155   9        r, s1, o2, s2 := order4(p, r, s1, o2, s2)
 156  10        pushregs
 157  11        usedesc(o2)
 158  12        r := coerce(r, s1)
 159  13        popregs
 160  14        pushregs
 161  15        usedesc(r)
 162  16        o2 := coerce(o2, s2)
 163  17        popregs
 164  18        IF islogl(p) = 1 THEN
 165  19          twice(binopinst(nodesub(p)), r, o2)
 166            ELSE
 167  20          gen2(binopinst(nodesub(p)), nodesize(p), r, o2)
 168            FI
 169  21        freespec(s1)
 170  22        freespec(s2)
 171  23        freedesc(o2)
 172  24      END binary
 173        
 174          ! ZKCUF. !
 175          uneg PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 176          LOCAL
 177            s1 PSPEC
 178            reg WORD
 179          ENTRY
 180   1        s1 := newspec(WREG, adrsize, smin(s), 1, snot0(s))
 181   2        pushregs
 182   3        r := eval(son(p, 0), s1)
 183   4        popregs
 184   5        r := coerce(r, s1)
 185   6        reg := dreg(r)
 186   7        reg := related(reg, RHIHALF)
 187   8        reg := related(reg, RLOHALF)
 188   9        clearreg(reg)
 189  10        freespec(s1)
 190  11      END uneg
 191        
 192        INTERNAL
 193        
 194          uopinst PROCEDURE (op BYTE) RETURNS (r BYTE)
 195          ENTRY
 196   1        IF op
 197            CASE ZNEG THEN
 198   2          r := INEG
 199            CASE ZNOT THEN
 200   3          r := ICOM
 201            ELSE
 202   4          fatal(36)
 203            FI
 204   5      END uopinst
 205        
 206        GLOBAL
 207        
 208          unary PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 209          LOCAL
 210            s1 PSPEC
 211            o2 PDESC
 212            size BYTE
 213            op BYTE
 214          ENTRY
 215   1        size := nodesize(p)
 216   2        s1 := newspec(WREG, size, smin(s), sbyter(s), snot0(s))
 217   3        pushregs
 218   4        r := eval(son(p, 0), s1)
 219   5        popregs
 220   6        r := coerce(r, s1)
 221   7        IF size = SLONG THEN
 222   8          o2 := newdesc(MREG, SWORD)
 223   9          setreg(o2, related(dreg(r), RHIHALF))
 224            ELSE
 225  10          o2 := r
 226            FI
 227  11        op := nodesub(p)
 228  12        IF op = ZABS THEN
 229  13          IF size
 230              CASE SBYTE THEN
 231  14            gen2(IBIT, SBYTE, o2, #dimm7)
 232              CASE SWORD SLONG THEN
 233  15            gen2(IBIT, SWORD, o2, #dimm15)
 234              FI
 235  16          IF size = SLONG THEN
 236  17            gen2(IJR, SNONE, #dcceq, #dimm4)
 237              ELSE
 238  18            gen2(IJR, SNONE, #dcceq, #dimm1)
 239  19            op := ZNEG
 240              FI
 241            FI
 242  20        IF size
 243            CASE SBYTE SWORD THEN
 244  21          gen2(uopinst(op), size, o2, NIL)
 245            CASE SLONG THEN
 246  22          IF op
 247              CASE ZNOT THEN
 248  23            gen2(ICOM, SWORD, o2, NIL)
 249  24            setreg(o2, related(dreg(o2), RLOW))
 250  25            gen2(ICOM, SWORD, o2, NIL)
 251  26            freedesc(o2)
 252              CASE ZNEG THEN
 253  27            pushregs
 254  28            usedesc(r)
 255  29            freedesc(o2)
 256  30            o2 := regdesc(s1)
 257  31            clearreg(dreg(o2))
 258  32            gen2(ISUB, SLONG, o2, r)
 259  33            popregs
 260  34            freedesc(r)
 261  35            r := o2
 262              CASE ZABS THEN
 263  36            pushregs
 264  37            usedesc(r)
 265  38            freedesc(o2)
 266  39            o2 := regdesc(s1)
 267  40            clearreg(dreg(o2))
 268  41            gen2(ISUB, SLONG, o2, r)
 269  42            gen2(ILD, SLONG, r, o2)
 270  43            popregs
 271  44            freedesc(o2)
 272              ELSE
 273              FI
 274            FI
 275  45        freespec(s1)
 276  46      END unary
 277        
 278        END binop
