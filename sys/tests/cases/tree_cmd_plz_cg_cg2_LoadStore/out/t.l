plzsys 0.00                              
   1        ! LoadStore.p: /usr/lib/plzcg2 0x7b9c..0x87f6 (PLZ/SYS), its data 0x84a4..0x853e: variables, constants, jumps,
   2          assignments !
   3        
   4        loadstore MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          TNONE := 0
   9          WREG := 0
  10          MIMM := 1
  11          SBYTE := 1
  12          MREG := 2
  13          TDATA := 2
  14          WSRC := 2
  15          MIR := 3
  16          SWORD := 3
  17          TEXT := 3
  18          MDA := 4
  19          TFRAME := 4
  20          MX := 5
  21          WADR := 5
  22          ICP := 6
  23          MBA := 6
  24          ICPI := 7
  25          MBX := 7
  26          SLONG := 7
  27          WSRCI := 7
  28          MSTK := 8
  29          IJP := %0C
  30          ILD := %0E
  31          IPOP := %18
  32          IST := %20
  33          ISTI := %21
  34          ILABEL := %29
  35          RHIHALF := %30
  36          RLOHALF := %40
  37          SVOID := %FF
  38        
  39        TYPE
  40          PDESC ^DESC
  41          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  42          PSPEC ^SPEC
  43          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  44          PNODE ^NODE
  45          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  46        
  47        EXTERNAL
  48          fatal PROCEDURE (BYTE)
  49          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  50          usedesc PROCEDURE (PDESC)
  51          clearreg PROCEDURE (WORD)
  52          regdesc PROCEDURE (PSPEC) RETURNS (PDESC)
  53          load PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  54          pop PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  55          overlaps PROCEDURE (PDESC PDESC) RETURNS (BYTE)
  56          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  57          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  58          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  59          dreg PROCEDURE (PDESC) RETURNS (WORD)
  60          setmode PROCEDURE (PDESC BYTE)
  61          setsize PROCEDURE (PDESC BYTE)
  62          setmem PROCEDURE (PDESC BYTE)
  63          settag PROCEDURE (PDESC BYTE WORD)
  64          setreg PROCEDURE (PDESC WORD)
  65          setbase PROCEDURE (PDESC WORD)
  66          setindex PROCEDURE (PDESC WORD)
  67          setatag PROCEDURE (PDESC BYTE)
  68          setval PROCEDURE (PDESC WORD)
  69          addval PROCEDURE (PDESC WORD)
  70          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  71          freedesc PROCEDURE (PDESC)
  72          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  73          varoff PROCEDURE (WORD) RETURNS (WORD WORD)
  74          ccof PROCEDURE (BYTE) RETURNS (BYTE)
  75          movesp PROCEDURE (WORD)
  76          height PROCEDURE (PNODE) RETURNS (BYTE)
  77          nextout PROCEDURE (PDESC) RETURNS (PDESC WORD WORD)
  78          nextsize PROCEDURE RETURNS (WORD)
  79          order4 PROCEDURE (PNODE PDESC PSPEC PDESC PSPEC) RETURNS (PDESC PSPEC PDESC PSPEC)
  80          orderspec PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  81          orderdesc PROCEDURE (PNODE PDESC PDESC) RETURNS (PDESC PDESC)
  82          pushregs PROCEDURE
  83          popregs PROCEDURE
  84          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  85          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  86          freespec PROCEDURE (PSPEC)
  87          swant PROCEDURE (PSPEC) RETURNS (BYTE)
  88          adddepth PROCEDURE (INTEGER)
  89          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  90          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  91          nodetag PROCEDURE (PNODE) RETURNS (BYTE)
  92          nodefirst PROCEDURE (PNODE) RETURNS (BYTE)
  93          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  94          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  95          addflag PROCEDURE (PNODE BYTE)
  96          segment BYTE
  97          adrsize BYTE
  98          regfp WORD
  99          regfpo WORD
 100          optshare BYTE
 101          dcc DESC
 102          dlabel DESC
 103        
 104        INTERNAL
 105          sccsid ARRAY [* BYTE] := '@[$]/plz/cg/cg2/LoadStore.p%T1.2 02/07/82 11:11:33 - 87wega3.2c.%00'
 106          wantadr ARRAY [8 BYTE] := [5 0 5 ...]
 107        
 108        GLOBAL
 109        
 110          condjump PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 111          LOCAL
 112            s1 PSPEC
 113            s2 PSPEC
 114            o2 PDESC
 115            o3 PDESC
 116            size BYTE
 117            op BYTE
 118            p1 PNODE
 119            p2 PNODE
 120          ENTRY
 121   1        p1 := son(p, 0)
 122   2        p2 := son(p, 1)
 123   3        size := nodesize(p)
 124   4        s1 := newspec(WSRC, size, SNONE, 0, 0)
 125   5        pushregs
 126   6        r := eval(p1, s1)
 127   7        IF dmode(r) = MREG ANDIF nodesize(son(p1, 0)) = SVOID ANDIF nodesize(son(p2, 0)) = SVOID THEN
 128   8          usedesc(r)
 129   9          s2 := newspec(WREG, size, SNONE, 1, 1)
 130  10          o3 := regdesc(s2)
 131  11          gen2(ILD, size, o3, r)
 132  12          freedesc(r)
 133  13          r := o3
 134  14          freespec(s2)
 135            FI
 136  15        popregs
 137  16        pushregs
 138  17        usedesc(r)
 139  18        o2 := eval(p2, s1)
 140  19        popregs
 141  20        r, s1, o2, s1 := order4(p, r, s1, o2, s1)
 142  21        IF dmode(o2) = MIMM ANDIF dmode(r) <> MIMM ANDIF size <> SLONG THEN
 143  22          r := coerce(r, s1)
 144  23          IF dmode(r) = MREG THEN
 145  24            op := ICP
 146              ELSE
 147  25            op := ICPI
 148              FI
 149  26          gen2(op, size, r, o2)
 150            ELSE
 151  27          s2 := newspec(WREG, size, SNONE, 0, 0)
 152  28          pushregs
 153  29          usedesc(o2)
 154  30          r := coerce(r, s2)
 155  31          popregs
 156  32          pushregs
 157  33          usedesc(r)
 158  34          o2 := coerce(o2, s1)
 159  35          popregs
 160  36          gen2(ICP, size, r, o2)
 161  37          freespec(s2)
 162            FI
 163  38        setval(#dcc, WORD ccof(nodesub(p)))
 164  39        setval(#dlabel, nodeval(p))
 165  40        gen2(IJP, SNONE, #dcc, #dlabel)
 166  41        freespec(s1)
 167  42        freedesc(o2)
 168  43        freedesc(r)
 169  44        r := NIL
 170  45      END condjump
 171        
 172          jump PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 173          ENTRY
 174   1        setval(#dcc, 8)
 175   2        setval(#dlabel, nodeval(p))
 176   3        gen2(IJP, SNONE, #dcc, #dlabel)
 177   4        r := NIL
 178   5      END jump
 179        
 180          label PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 181          ENTRY
 182   1        setval(#dlabel, nodeval(p))
 183   2        gen2(ILABEL, SNONE, #dlabel, NIL)
 184   3      END label
 185        
 186        INTERNAL
 187        
 188          wantind PROCEDURE (want BYTE) RETURNS (r BYTE)
 189          ENTRY
 190   1        r := wantadr[want]
 191   2      END wantind
 192        
 193        GLOBAL
 194        
 195          literal PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 196          LOCAL
 197            v WORD
 198          ENTRY
 199   1        v := nodeval(p)
 200   2        IF nodesize(p) = SBYTE THEN v := WORD (BYTE v) FI
 201   4        r := newdesc(MIMM, nodesize(p))
 202   5        setval(r, v)
 203   6      END literal
 204        
 205          variable PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 206          LOCAL
 207            reg WORD
 208            off WORD
 209          ENTRY
 210   1        IF nodetag(p)
 211            CASE TDATA TEXT THEN
 212   2          r := newdesc(MDA, nodesize(p))
 213   3          settag(r, nodetag(p), nodeval(p))
 214   4          setmem(r, 1)
 215            CASE TFRAME THEN
 216   5          reg, off := varoff(nodeval(p))
 217   6          IF optshare AND segment = 1 THEN
 218   7            r := newdesc(MBA, nodesize(p))
 219   8            settag(r, TFRAME, off)
 220   9            setbase(r, regfp)
 221  10            setatag(r, TNONE)
 222              ELSE
 223  11            r := newdesc(MX, nodesize(p))
 224  12            settag(r, TFRAME, off)
 225  13            setreg(r, regfpo)
 226  14            setatag(r, TNONE)
 227              FI
 228  15          setmem(r, 1)
 229            ELSE
 230  16          fatal(104)
 231            FI
 232  17      END variable
 233        
 234          indirect PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 235          LOCAL
 236            s1 PSPEC
 237          ENTRY
 238   1        s1 := newspec(wantind(swant(s)), adrsize, SNONE, 0, 1)
 239   2        pushregs
 240   3        r := eval(son(p, 0), s1)
 241   4        popregs
 242   5        r := coerce(r, s1)
 243   6        setmem(r, 1)
 244   7        setsize(r, nodesize(p))
 245   8        freespec(s1)
 246   9      END indirect
 247        
 248          address PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 249          LOCAL
 250            reg WORD
 251            off WORD
 252          ENTRY
 253   1        IF nodetag(p)
 254            CASE TDATA TEXT THEN
 255   2          r := newdesc(MDA, nodesize(p))
 256   3          settag(r, nodetag(p), nodeval(p))
 257            CASE TFRAME THEN
 258   4          reg, off := varoff(nodeval(p))
 259   5          IF optshare AND segment = 1 THEN
 260   6            r := newdesc(MBA, nodesize(p))
 261   7            settag(r, TFRAME, off)
 262   8            setbase(r, regfp)
 263   9            setatag(r, TNONE)
 264              ELSE
 265  10            r := newdesc(MX, nodesize(p))
 266  11            settag(r, TFRAME, off)
 267  12            setindex(r, regfpo)
 268  13            setatag(r, TNONE)
 269              FI
 270            ELSE
 271  14          fatal(100)
 272            FI
 273  15      END address
 274        
 275        INTERNAL
 276        
 277          dispof PROCEDURE (o PDESC, val WORD) RETURNS (r PDESC)
 278          ENTRY
 279   1        IF dmode(o)
 280            CASE MDA MX MBA THEN
 281   2          addval(o, val)
 282   3          r := o
 283            CASE MIR THEN
 284   4          setmode(o, MBA)
 285   5          settag(o, TNONE, 0)
 286   6          setval(o, val)
 287   7          r := o
 288            CASE MBX THEN
 289   8          addval(o, val)
 290   9          r := o
 291            ELSE
 292  10          fatal(103)
 293            FI
 294  11      END dispof
 295        
 296          longconst PROCEDURE (o PDESC) RETURNS (r PDESC)
 297          LOCAL
 298            s1 PSPEC
 299            o2 PDESC
 300            reg WORD
 301          ENTRY
 302   1        s1 := newspec(WREG, SLONG, SNONE, 0, 0)
 303   2        r := regdesc(s1)
 304   3        reg := dreg(r)
 305   4        clearreg(related(reg, RHIHALF))
 306   5        o2 := newdesc(MREG, SWORD)
 307   6        setreg(o2, related(reg, RLOHALF))
 308   7        gen2(ILD, SWORD, o2, o)
 309   8        freespec(s1)
 310   9        freedesc(o2)
 311  10      END longconst
 312        
 313        GLOBAL
 314        
 315          ! Which side of an assignment comes first: for the results of calls. !
 316          setorder PROCEDURE (p PNODE)
 317          LOCAL
 318            first BYTE
 319            p1 PNODE
 320            p2 PNODE
 321          ENTRY
 322   1        first := nodefirst(p)
 323   2        p1 := son(p, 0)
 324   3        p2 := son(p, 1)
 325   4        IF first = 0 THEN
 326   5          addflag(p2, %10)
 327   6          IF height(p2) > 1 THEN addflag(p1, %10) FI
 328            ELSE
 329   8          IF first = 1 THEN
 330   9            addflag(p1, %10)
 331  10            IF height(p1) > 1 THEN addflag(p2, %10) FI
 332              FI
 333            FI
 334  12      END setorder
 335        
 336          assign PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 337          LOCAL
 338            s1 PSPEC
 339            s2 PSPEC
 340            s3 PSPEC
 341            s4 PSPEC
 342            s5 PSPEC
 343            o1 PDESC
 344            o2 PDESC
 345            dst PDESC
 346            src PDESC
 347            o6 PDESC
 348            u1 WORD
 349            size WORD
 350            off WORD
 351            iscall BYTE
 352            next WORD
 353          ENTRY
 354   1        setorder(p)
 355   2        iscall := 0
 356   3        s3 := newspec(WADR, adrsize, SNONE, 0, 1)
 357   4        s4 := newspec(WSRCI, nodesize(p), SNONE, 0, 0)
 358   5        s1, s2 := orderspec(p, s3, s4)
 359   6        pushregs
 360   7        o1 := eval(son(p, 0), s1)
 361   8        popregs
 362   9        pushregs
 363  10        usedesc(o1)
 364  11        o2 := eval(son(p, 1), s2)
 365  12        popregs
 366  13        dst, src := orderdesc(p, o1, o2)
 367  14        IF src = NIL THEN
 368  15          src, size, off := nextout(src)
 369  16          iscall := 1
 370            FI
 371  17        pushregs
 372  18        usedesc(src)
 373  19        dst := coerce(dst, s3)
 374  20        popregs
 375  21        pushregs
 376  22        usedesc(dst)
 377  23        IF dmode(dst)
 378            CASE MBA MBX THEN
 379  24          IF dmode(src)
 380              CASE MIMM MSTK THEN
 381  25            freespec(s4)
 382  26            s4 := newspec(WREG, nodesize(p), SNONE, 0, 0)
 383              ELSE
 384              FI
 385            FI
 386  27        IF (iscall <> 1 ORIF dmode(src) <> MSTK ORIF size <> 1) ANDIF (dmode(src) <> MREG ORIF dsize(src) <> SBYTE) THEN
 387  28          src := coerce(src, s4)
 388            FI
 389  29        popregs
 390  30        IF dmode(src) = MSTK THEN
 391  31          IF nodesize(p) = SLONG ANDIF overlaps(src, dst) = 1 THEN
 392  32            s5 := newspec(WREG, SLONG, SNONE, 0, 0)
 393  33            src := pop(src, s5)
 394  34            freespec(s5)
 395              FI
 396  35          IF nodesize(p) = SBYTE THEN
 397  36            next := nextsize
 398  37            IF iscall = 1 ANDIF size = 1 ANDIF off AND 1 = 0 THEN
 399  38              s5 := newspec(WREG, SBYTE, SNONE, 1, 0)
 400  39              src := load(src, s5)
 401  40              freespec(s5)
 402                ELSE
 403  41              s5 := newspec(WREG, SBYTE, SNONE, 0, 0)
 404  42              src := pop(src, s5)
 405  43              freespec(s5)
 406                FI
 407              FI
 408            FI
 409  44        IF dmode(src)
 410            CASE MIMM THEN
 411  45          IF dsize(src) = SLONG THEN
 412  46            pushregs
 413  47            usedesc(dst)
 414  48            o6 := longconst(src)
 415  49            popregs
 416  50            gen2(IST, SLONG, dst, o6)
 417  51            freedesc(o6)
 418              ELSE
 419  52            gen2(ISTI, dsize(src), dst, src)
 420              FI
 421            CASE MSTK THEN
 422  53          IF iscall = 1 ANDIF nodesize(p) = SBYTE THEN
 423  54            gen2(IST, SBYTE, dst, src)
 424  55            IF off AND 1 = 0 ANDIF next = 0 THEN movesp(%FFFE) FI
 425              ELSE
 426  57            gen2(IPOP, nodesize(p), dst, src)
 427  58            IF iscall = 0 THEN
 428  59              IF nodesize(p)
 429                  CASE SWORD THEN
 430  60                adddepth(-2)
 431                  CASE SLONG THEN
 432  61                adddepth(-4)
 433                  FI
 434                FI
 435              FI
 436            ELSE
 437  62          gen2(IST, nodesize(p), dst, src)
 438            FI
 439  63        freespec(s3)
 440  64        freespec(s4)
 441  65        freedesc(dst)
 442  66        freedesc(src)
 443  67        r := NIL
 444  68      END assign
 445        
 446        END loadstore
