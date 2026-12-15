plzsys 0.00                              
   1        ! Multiply.p: /usr/lib/plzcg2 0x9922..0xa476 (PLZ/SYS), its data 0x86e8..0x8728: MULT and DIV !
   2        
   3        multiply MODULE
   4        
   5        CONSTANT
   6          IADD := 0
   7          SNONE := 0
   8          WREG := 0
   9          ZLDC := 0
  10          SBYTE := 1
  11          MREG := 2
  12          WSRC := 2
  13          SWORD := 3
  14          ICP := 6
  15          SLONG := 7
  16          IDIV := 9
  17          IJR := %0D
  18          ILD := %0E
  19          RLOW := %10
  20          IMULT := %14
  21          RWHOLE := %20
  22          ISUB := %23
  23          ITEST := %24
  24          RHIHALF := %30
  25          ZDIV := %33
  26          ZMOD := %34
  27          RLOHALF := %40
  28        
  29        TYPE
  30          PDESC ^DESC
  31          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  32          PSPEC ^SPEC
  33          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  34          PNODE ^NODE
  35          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  36        
  37        EXTERNAL
  38          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  39          usedesc PROCEDURE (PDESC)
  40          clearreg PROCEDURE (WORD)
  41          signext PROCEDURE (WORD)
  42          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  43          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  44          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  45          dreg PROCEDURE (PDESC) RETURNS (WORD)
  46          setsize PROCEDURE (PDESC BYTE)
  47          setreg PROCEDURE (PDESC WORD)
  48          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  49          freedesc PROCEDURE (PDESC)
  50          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  51          order4 PROCEDURE (PNODE PDESC PSPEC PDESC PSPEC) RETURNS (PDESC PSPEC PDESC PSPEC)
  52          orderspec PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  53          pushregs PROCEDURE
  54          popregs PROCEDURE
  55          usereg PROCEDURE (WORD BYTE)
  56          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  57          regsize PROCEDURE (WORD) RETURNS (BYTE)
  58          larger PROCEDURE (BYTE BYTE) RETURNS (BYTE)
  59          doubled PROCEDURE (BYTE) RETURNS (BYTE)
  60          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  61          freespec PROCEDURE (PSPEC)
  62          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  63          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  64          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  65          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  66          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  67          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  68          nodesign PROCEDURE (PNODE) RETURNS (BYTE)
  69          nodefirst PROCEDURE (PNODE) RETURNS (BYTE)
  70          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  71          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  72          dimm1 DESC
  73          dimm2 DESC
  74          dimm4 DESC
  75          dimm6 DESC
  76          dcctrue DESC
  77          dccult DESC
  78          dccmi DESC
  79        
  80        INTERNAL
  81          sccsid ARRAY [* BYTE] := '@[$]Multiply.p%T1.1 11/05/81 12:14:47 - 87wega3.2c.%00'
  82        
  83        INTERNAL
  84        
  85          mulspecs PROCEDURE (p PNODE, s PSPEC) RETURNS (s1 PSPEC, s2 PSPEC)
  86          LOCAL
  87            size BYTE
  88            dsize BYTE
  89            byter BYTE
  90          ENTRY
  91   1        size := nodesize(p)
  92   2        IF size = SBYTE THEN
  93   3          byter := 1
  94   4          dsize := SLONG
  95            ELSE
  96   5          byter := sbyter(s)
  97   6          dsize := doubled(size)
  98            FI
  99   7        s1 := newspec(WREG, size, larger(dsize, smin(s)), byter, snot0(s))
 100   8        IF size = SBYTE THEN
 101   9          s2 := newspec(WREG, size, SWORD, 1, 0)
 102            ELSE
 103  10          s2 := newspec(WSRC, size, SNONE, 0, 0)
 104            FI
 105  11        s1, s2 := orderspec(p, s1, s2)
 106  12      END mulspecs
 107        
 108          mulopnd PROCEDURE (o PDESC, s PSPEC, p PNODE) RETURNS (r PDESC)
 109          LOCAL
 110            reg WORD
 111          ENTRY
 112   1        r := coerce(o, s)
 113   2        IF dsize(r) = SBYTE THEN
 114   3          reg := dreg(r)
 115   4          reg := related(reg, RWHOLE)
 116   5          IF nodesign(p) = 1 THEN
 117   6            signext(reg)
 118              ELSE
 119   7            clearreg(related(reg, RHIHALF))
 120              FI
 121   8          setreg(r, reg)
 122   9          setsize(r, SWORD)
 123            FI
 124  10      END mulopnd
 125        
 126          mulres PROCEDURE (o PDESC, p PNODE)
 127          LOCAL
 128            reg WORD
 129          ENTRY
 130   1        reg := dreg(o)
 131   2        reg := related(reg, RLOHALF)
 132   3        IF nodesize(p) = SBYTE THEN reg := related(reg, RLOHALF) FI
 133   5        setreg(o, reg)
 134   6        setsize(o, regsize(reg))
 135   7      END mulres
 136        
 137          usehigh PROCEDURE (o PDESC)
 138          LOCAL
 139            reg WORD
 140          ENTRY
 141   1        IF dmode(o) = MREG THEN
 142   2          reg := dreg(o)
 143   3          IF regsize(reg) = SBYTE THEN reg := related(reg, RWHOLE) FI
 144   5          IF related(reg, RLOW) <> 0 THEN RETURN FI
 145            FI
 146   6        usedesc(o)
 147   7      END usehigh
 148        
 149          whole PROCEDURE (o PDESC)
 150          LOCAL
 151            reg WORD
 152          ENTRY
 153   1        reg := dreg(o)
 154   2        reg := related(reg, RWHOLE)
 155   3        setreg(o, reg)
 156   4        setsize(o, regsize(reg))
 157   5      END whole
 158        
 159        GLOBAL
 160        
 161          multiply PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 162          LOCAL
 163            s1 PSPEC
 164            s2 PSPEC
 165            o2 PDESC
 166          ENTRY
 167   1        s1, s2 := mulspecs(p, s)
 168   2        pushregs
 169   3        r := eval(son(p, 0), s1)
 170   4        popregs
 171   5        pushregs
 172   6        usedesc(r)
 173   7        o2 := eval(son(p, 1), s2)
 174   8        popregs
 175   9        r, s1, o2, s2 := order4(p, r, s1, o2, s2)
 176  10        pushregs
 177  11        usehigh(o2)
 178  12        r := mulopnd(r, s1, p)
 179  13        popregs
 180  14        usedesc(r)
 181  15        o2 := mulopnd(o2, s2, p)
 182  16        whole(r)
 183  17        gen2(IMULT, dsize(o2), r, o2)
 184  18        mulres(r, p)
 185  19        freespec(s1)
 186  20        freespec(s2)
 187  21        freedesc(o2)
 188  22      END multiply
 189        
 190        INTERNAL
 191        
 192          divfirst PROCEDURE (o PDESC, s PSPEC, p PNODE) RETURNS (r PDESC)
 193          LOCAL
 194            reg WORD
 195          ENTRY
 196   1        IF nodefirst(p) = 1 ANDIF dmode(o) = MREG THEN
 197   2          r := coerce(o, s)
 198   3          reg := dreg(r)
 199   4          reg := related(reg, RWHOLE)
 200   5          IF nodesize(p) = SBYTE THEN reg := related(reg, RWHOLE) FI
 201   7          usereg(reg, 0)
 202            ELSE
 203   8          r := o
 204   9          usedesc(r)
 205            FI
 206  10      END divfirst
 207        
 208          dividend PROCEDURE (o PDESC, s PSPEC, p PNODE) RETURNS (r PDESC)
 209          LOCAL
 210            reg WORD
 211          ENTRY
 212   1        r := coerce(o, s)
 213   2        reg := dreg(r)
 214   3        reg := related(reg, RWHOLE)
 215   4        IF nodesign(p) = 1 THEN
 216   5          signext(reg)
 217            ELSE
 218   6          clearreg(related(reg, RHIHALF))
 219            FI
 220   7        IF nodesize(p) = SBYTE THEN
 221   8          reg := related(reg, RWHOLE)
 222   9          IF nodesign(p) = 1 THEN
 223  10            signext(reg)
 224              ELSE
 225  11            clearreg(related(reg, RHIHALF))
 226              FI
 227            FI
 228  12        setreg(r, reg)
 229  13        setsize(r, regsize(reg))
 230  14      END dividend
 231        
 232          divisor PROCEDURE (o PDESC, sign BYTE)
 233          LOCAL
 234            reg WORD
 235          ENTRY
 236   1        IF dsize(o) = SBYTE THEN
 237   2          reg := dreg(o)
 238   3          reg := related(reg, RWHOLE)
 239   4          IF sign = 1 THEN
 240   5            signext(reg)
 241              ELSE
 242   6            clearreg(related(reg, RHIHALF))
 243              FI
 244   7          setreg(o, reg)
 245   8          setsize(o, regsize(reg))
 246            FI
 247   9      END divisor
 248        
 249          ! The quotient in the low, the remainder in the high half. !
 250          divres PROCEDURE (o PDESC, p PNODE)
 251          LOCAL
 252            reg WORD
 253          ENTRY
 254   1        reg := dreg(o)
 255   2        IF nodesub(p) = ZMOD THEN
 256   3          reg := related(reg, RHIHALF)
 257            ELSE
 258   4          reg := related(reg, RLOHALF)
 259            FI
 260   5        IF nodesize(p) = SBYTE THEN reg := related(reg, RLOHALF) FI
 261   7        setreg(o, reg)
 262   8        setsize(o, regsize(reg))
 263   9      END divres
 264        
 265          ! An unsigned division by a number with its sign bit set. !
 266          udivide PROCEDURE (o1 PDESC, o2 PDESC, p PNODE)
 267          LOCAL
 268            lo PDESC
 269            hi PDESC
 270            size BYTE
 271          ENTRY
 272   1        size := dsize(o2)
 273   2        lo := newdesc(MREG, size)
 274   3        setreg(lo, related(dreg(o1), RLOHALF))
 275   4        hi := newdesc(MREG, size)
 276   5        setreg(hi, related(dreg(o1), RHIHALF))
 277   6        gen2(ITEST, size, o2, NIL)
 278   7        gen2(IJR, SNONE, #dccmi, #dimm2)
 279   8        gen2(IDIV, size, o1, o2)
 280   9        IF nodesub(p) = ZDIV THEN
 281  10          IF size = SLONG THEN
 282  11            gen2(IJR, SNONE, #dcctrue, #dimm6)
 283              ELSE
 284  12            gen2(IJR, SNONE, #dcctrue, #dimm4)
 285              FI
 286  13          gen2(ICP, size, lo, o2)
 287  14          IF size = SLONG THEN
 288  15            gen2(IJR, SNONE, #dccult, #dimm2)
 289              ELSE
 290  16            gen2(IJR, SNONE, #dccult, #dimm1)
 291              FI
 292  17          gen2(IADD, size, hi, #dimm1)
 293  18          gen2(ILD, size, lo, hi)
 294            ELSE
 295  19          gen2(IJR, SNONE, #dcctrue, #dimm4)
 296  20          gen2(ICP, size, lo, o2)
 297  21          gen2(IJR, SNONE, #dccult, #dimm1)
 298  22          gen2(ISUB, size, lo, o2)
 299  23          gen2(ILD, size, hi, lo)
 300            FI
 301  24        freedesc(lo)
 302  25        freedesc(hi)
 303  26      END udivide
 304        
 305          divspecs PROCEDURE (p PNODE, s PSPEC) RETURNS (s1 PSPEC, s2 PSPEC)
 306          LOCAL
 307            size BYTE
 308            dsize BYTE
 309            byter BYTE
 310          ENTRY
 311   1        size := nodesize(p)
 312   2        IF size = SBYTE THEN
 313   3          byter := 1
 314   4          dsize := SLONG
 315            ELSE
 316   5          byter := sbyter(s)
 317   6          dsize := doubled(size)
 318            FI
 319   7        s1 := newspec(WREG, size, larger(size, dsize), byter, snot0(s))
 320   8        IF size = SBYTE THEN
 321   9          s2 := newspec(WREG, SBYTE, SWORD, 1, 0)
 322            ELSE
 323  10          IF nodesign(p) = 0 THEN
 324  11            s2 := newspec(WREG, size, SNONE, 0, 0)
 325              ELSE
 326  12            s2 := newspec(WSRC, size, SNONE, 0, 0)
 327              FI
 328            FI
 329  13        s1, s2 := orderspec(p, s1, s2)
 330  14      END divspecs
 331        
 332          divnum PROCEDURE (p PNODE) RETURNS (r PNODE)
 333          ENTRY
 334   1        IF nodefirst(p) = 1 THEN
 335   2          r := son(p, 1)
 336            ELSE
 337   3          r := son(p, 0)
 338            FI
 339   4      END divnum
 340        
 341        GLOBAL
 342        
 343          divide PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 344          LOCAL
 345            s1 PSPEC
 346            s2 PSPEC
 347            o2 PDESC
 348            size BYTE
 349            v INTEGER
 350            q PNODE
 351          ENTRY
 352   1        s1, s2 := divspecs(p, s)
 353   2        pushregs
 354   3        r := eval(son(p, 0), s1)
 355   4        popregs
 356   5        pushregs
 357   6        r := divfirst(r, s1, p)
 358   7        o2 := eval(son(p, 1), s2)
 359   8        popregs
 360   9        r, s1, o2, s2 := order4(p, r, s1, o2, s2)
 361  10        pushregs
 362  11        usedesc(o2)
 363  12        r := dividend(r, s1, p)
 364  13        popregs
 365  14        usedesc(r)
 366  15        o2 := coerce(o2, s2)
 367  16        divisor(o2, nodesign(p))
 368  17        size := nodesize(p)
 369  18        IF nodesign(p) = 1 THEN
 370  19          IF size = SBYTE THEN size := SWORD FI
 371  21          gen2(IDIV, size, r, o2)
 372            ELSE
 373  22          q := divnum(p)
 374  23          IF nodeop(q) = ZLDC THEN
 375  24            IF nodesize(p)
 376                CASE SBYTE THEN
 377  25              v := 1
 378                CASE SWORD THEN
 379  26              v := INTEGER nodeval(q)
 380                CASE SLONG THEN
 381  27              v := 1
 382                FI
 383  28            IF v >= 0 THEN
 384  29              IF size = SBYTE THEN size := SWORD FI
 385  31              gen2(IDIV, size, r, o2)
 386                ELSE
 387  32              udivide(r, o2, p)
 388                FI
 389              ELSE
 390  33            udivide(r, o2, p)
 391              FI
 392            FI
 393  34        divres(r, p)
 394  35        freespec(s1)
 395  36        freespec(s2)
 396  37        freedesc(o2)
 397  38      END divide
 398        
 399        END multiply
