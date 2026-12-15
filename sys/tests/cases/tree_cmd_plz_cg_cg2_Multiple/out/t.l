plzsys 0.00                              
   1        ! Multiple.p: /usr/lib/plzcg2 0x8e68..0x9922 (PLZ/SYS), its data 0x86aa..0x86e8: values of any size: comparison,
   2          assignment, pushing !
   3        
   4        multiple MODULE
   5        
   6        CONSTANT
   7          IADD := 0
   8          SNONE := 0
   9          WREG := 0
  10          SBYTE := 1
  11          SWORD := 3
  12          WADR := 5
  13          WPUSH := 6
  14          IJP := %0C
  15          ILD := %0E
  16          SMULT := %10
  17          ISUB := %23
  18          ZEQ := %24
  19          ZNE := %29
  20          ILDIR := %2B
  21          ICPSIR := %2C
  22        
  23        TYPE
  24          PDESC ^DESC
  25          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  26          PSPEC ^SPEC
  27          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  28          PNODE ^NODE
  29          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  30        
  31        EXTERNAL
  32          fatal PROCEDURE (BYTE)
  33          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  34          gen4 PROCEDURE (BYTE BYTE PDESC PDESC PDESC PDESC)
  35          usedesc PROCEDURE (PDESC)
  36          regdesc PROCEDURE (PSPEC) RETURNS (PDESC)
  37          toind PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  38          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  39          dreg PROCEDURE (PDESC) RETURNS (WORD)
  40          setreg PROCEDURE (PDESC WORD)
  41          setval PROCEDURE (PDESC WORD)
  42          freedesc PROCEDURE (PDESC)
  43          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  44          nextout PROCEDURE (PDESC) RETURNS (PDESC WORD WORD)
  45          nextsize PROCEDURE RETURNS (WORD)
  46          orderdesc PROCEDURE (PNODE PDESC PDESC) RETURNS (PDESC PDESC)
  47          orderspc2 PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  48          pushregs PROCEDURE
  49          popregs PROCEDURE
  50          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  51          freespec PROCEDURE (PSPEC)
  52          adddepth PROCEDURE (INTEGER)
  53          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  54          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  55          nodeval2 PROCEDURE (PNODE) RETURNS (WORD)
  56          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  57          nodeoff PROCEDURE (PNODE) RETURNS (WORD)
  58          segment BYTE
  59          adrsize BYTE
  60          idxsize BYTE
  61          dspoff DESC
  62          dsp DESC
  63          dresult DESC
  64          dconst DESC
  65          dccne DESC
  66          dcc DESC
  67          dlabel DESC
  68          sword SPEC
  69        
  70        INTERNAL
  71          sccsid ARRAY [* BYTE] := '@[$]Multiple.p%T1.1 11/05/81 12:14:18 - 87wega3.2c.%00'
  72        
  73        INTERNAL
  74        
  75          eqcc PROCEDURE (op BYTE) RETURNS (cc BYTE)
  76          ENTRY
  77   1        IF op
  78            CASE ZEQ THEN
  79   2          cc := %0E
  80            CASE ZNE THEN
  81   3          cc := 6
  82            ELSE
  83   4          fatal(115)
  84            FI
  85   5      END eqcc
  86        
  87        GLOBAL
  88        
  89          cmpstack PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
  90          LOCAL
  91            u1 ARRAY [4 BYTE]
  92            s1 PSPEC
  93            o1 PDESC
  94            o2 PDESC
  95            a1 PDESC
  96            a2 PDESC
  97            cnt PDESC
  98            len INTEGER
  99          ENTRY
 100   1        s := newspec(WPUSH, SMULT, SNONE, 0, 0)
 101   2        pushregs
 102   3        o1 := eval(son(p, 0), s)
 103   4        popregs
 104   5        pushregs
 105   6        o2 := eval(son(p, 1), s)
 106   7        popregs
 107   8        cnt := regdesc(#sword)
 108   9        setval(#dconst, nodeval2(p))
 109  10        gen2(ILD, SWORD, cnt, #dconst)
 110  11        s1 := newspec(WREG, adrsize, SNONE, 0, 1)
 111  12        a1 := regdesc(s1)
 112  13        a2 := regdesc(s1)
 113  14        IF nodeval2(p) AND 1 = 1 THEN
 114  15          len := INTEGER (nodeval2(p) + 1)
 115            ELSE
 116  16          len := INTEGER nodeval2(p)
 117            FI
 118  17        setval(#dconst, WORD len)
 119  18        gen2(ILD, adrsize, a1, #dsp)
 120  19        gen2(IADD, idxsize, #dspoff, #dconst)
 121  20        gen2(ILD, adrsize, a2, #dsp)
 122  21        gen2(IADD, idxsize, #dspoff, #dconst)
 123  22        a1 := toind(a1, NIL)
 124  23        a2 := toind(a2, NIL)
 125  24        gen4(ICPSIR, SBYTE, a1, a2, cnt, #dccne)
 126  25        setval(#dcc, WORD eqcc(nodesub(p)))
 127  26        setval(#dlabel, nodeval(p))
 128  27        gen2(IJP, SNONE, #dcc, #dlabel)
 129  28        adddepth((-len) * 2)
 130  29        freespec(s1)
 131  30        freedesc(o1)
 132  31        freedesc(o2)
 133  32        freedesc(a1)
 134  33        freedesc(a2)
 135  34        freedesc(cnt)
 136  35        r := NIL
 137  36      END cmpstack
 138        
 139          cmpblock PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 140          LOCAL
 141            s1 PSPEC
 142            s2 PSPEC
 143            o1 PDESC
 144            o2 PDESC
 145            cnt PDESC
 146          ENTRY
 147   1        s1 := newspec(WREG, adrsize, SNONE, 0, 1)
 148   2        s2 := newspec(WADR, adrsize, SNONE, 0, 1)
 149   3        pushregs
 150   4        o1 := eval(son(p, 0), s1)
 151   5        popregs
 152   6        pushregs
 153   7        usedesc(o1)
 154   8        o2 := eval(son(p, 1), s1)
 155   9        popregs
 156  10        pushregs
 157  11        usedesc(o2)
 158  12        o1 := coerce(o1, s1)
 159  13        o1 := coerce(o1, s2)
 160  14        popregs
 161  15        pushregs
 162  16        usedesc(o1)
 163  17        o2 := coerce(o2, s1)
 164  18        o2 := coerce(o2, s2)
 165  19        popregs
 166  20        pushregs
 167  21        usedesc(o1)
 168  22        usedesc(o2)
 169  23        cnt := regdesc(#sword)
 170  24        setval(#dconst, nodeval2(p))
 171  25        gen2(ILD, SWORD, cnt, #dconst)
 172  26        popregs
 173  27        gen4(ICPSIR, SBYTE, o1, o2, cnt, #dccne)
 174  28        setval(#dcc, WORD eqcc(nodesub(p)))
 175  29        setval(#dlabel, nodeval(p))
 176  30        gen2(IJP, SNONE, #dcc, #dlabel)
 177  31        freespec(s1)
 178  32        freespec(s2)
 179  33        freedesc(o1)
 180  34        freedesc(o2)
 181  35        freedesc(cnt)
 182  36        r := NIL
 183  37      END cmpblock
 184        
 185          moveblock PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 186          LOCAL
 187            s1 PSPEC
 188            s2 PSPEC
 189            u1 WORD
 190            o1 PDESC
 191            o2 PDESC
 192            dst PDESC
 193            src PDESC
 194            cnt PDESC
 195          ENTRY
 196   1        s1 := newspec(WREG, adrsize, SNONE, 0, 1)
 197   2        s2 := newspec(WADR, adrsize, SNONE, 0, 1)
 198   3        pushregs
 199   4        o1 := eval(son(p, 0), s1)
 200   5        popregs
 201   6        pushregs
 202   7        usedesc(o1)
 203   8        o2 := eval(son(p, 1), s1)
 204   9        popregs
 205  10        pushregs
 206  11        usedesc(o2)
 207  12        o1 := coerce(o1, s1)
 208  13        o1 := coerce(o1, s2)
 209  14        popregs
 210  15        pushregs
 211  16        usedesc(o1)
 212  17        o2 := coerce(o2, s1)
 213  18        o2 := coerce(o2, s2)
 214  19        popregs
 215  20        dst, src := orderdesc(p, o1, o2)
 216  21        pushregs
 217  22        usedesc(src)
 218  23        usedesc(dst)
 219  24        cnt := regdesc(#sword)
 220  25        setval(#dconst, nodeval(p))
 221  26        gen2(ILD, SWORD, cnt, #dconst)
 222  27        popregs
 223  28        gen4(ILDIR, SBYTE, dst, src, cnt, NIL)
 224  29        freespec(s1)
 225  30        freespec(s2)
 226  31        freedesc(dst)
 227  32        freedesc(src)
 228  33        freedesc(cnt)
 229  34        r := NIL
 230  35      END moveblock
 231        
 232          pushblock PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 233          LOCAL
 234            s1 PSPEC
 235            s2 PSPEC
 236            src PDESC
 237            dst PDESC
 238            cnt PDESC
 239            len WORD
 240            isparm BYTE
 241          ENTRY
 242   1        isparm := 0
 243   2        IF nodeoff(p) <> %FFFF THEN isparm := 1 FI
 244   4        s1 := newspec(WREG, adrsize, SNONE, 0, 1)
 245   5        s2 := newspec(WADR, adrsize, SNONE, 0, 1)
 246   6        pushregs
 247   7        src := eval(son(p, 0), s1)
 248   8        popregs
 249   9        pushregs
 250  10        src := coerce(src, s1)
 251  11        src := coerce(src, s2)
 252  12        popregs
 253  13        pushregs
 254  14        usedesc(src)
 255  15        cnt := regdesc(#sword)
 256  16        setval(#dconst, nodeval(p))
 257  17        gen2(ILD, SWORD, cnt, #dconst)
 258  18        IF nodeval(p) AND 1 = 1 THEN
 259  19          len := nodeval(p) + 1
 260            ELSE
 261  20          len := nodeval(p)
 262            FI
 263  21        IF isparm = 0 THEN
 264  22          setval(#dconst, len)
 265  23          gen2(ISUB, SWORD, #dspoff, #dconst)
 266            FI
 267  24        dst := regdesc(s1)
 268  25        gen2(ILD, adrsize, dst, #dsp)
 269  26        IF isparm = 1 THEN
 270  27          setval(#dconst, nodeoff(p))
 271  28          IF segment = 1 THEN setreg(dst, dreg(dst) + 2) FI
 272  30          gen2(IADD, SWORD, dst, #dconst)
 273  31          IF segment = 1 THEN setreg(dst, dreg(dst) - 2) FI
 274            FI
 275  33        dst := toind(dst, NIL)
 276  34        popregs
 277  35        gen4(ILDIR, SBYTE, dst, src, cnt, NIL)
 278  36        IF isparm = 0 THEN adddepth(INTEGER len) FI
 279  38        freespec(s1)
 280  39        freespec(s2)
 281  40        freedesc(src)
 282  41        freedesc(dst)
 283  42        freedesc(cnt)
 284  43        IF isparm = 1 THEN
 285  44          r := NIL
 286            ELSE
 287  45          r := #dresult
 288            FI
 289  46      END pushblock
 290        
 291          popblock PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 292          LOCAL
 293            s1 PSPEC
 294            s2 PSPEC
 295            s3 PSPEC
 296            s4 PSPEC
 297            s5 PSPEC
 298            o1 PDESC
 299            o2 PDESC
 300            src PDESC
 301            dst PDESC
 302            cnt PDESC
 303            len WORD
 304            size WORD
 305            off WORD
 306            iscall BYTE
 307            n WORD
 308            next WORD
 309          ENTRY
 310   1        iscall := 0
 311   2        s3 := newspec(WREG, adrsize, SNONE, 0, 1)
 312   3        s4 := newspec(WADR, adrsize, SNONE, 0, 1)
 313   4        s5 := newspec(WPUSH, SMULT, SNONE, 0, 0)
 314   5        s1, s2 := orderspc2(p, s3, s5)
 315   6        pushregs
 316   7        o1 := eval(son(p, 0), s1)
 317   8        popregs
 318   9        pushregs
 319  10        usedesc(o1)
 320  11        o2 := eval(son(p, 1), s2)
 321  12        popregs
 322  13        dst, src := orderdesc(p, o1, o2)
 323  14        IF src = NIL THEN
 324  15          src, size, off := nextout(src)
 325  16          iscall := 1
 326            FI
 327  17        pushregs
 328  18        dst := coerce(dst, s3)
 329  19        dst := coerce(dst, s4)
 330  20        popregs
 331  21        pushregs
 332  22        usedesc(dst)
 333  23        cnt := regdesc(#sword)
 334  24        setval(#dconst, nodeval(p))
 335  25        gen2(ILD, SWORD, cnt, #dconst)
 336  26        src := regdesc(s3)
 337  27        gen2(ILD, adrsize, src, #dsp)
 338  28        src := toind(src, NIL)
 339  29        popregs
 340  30        IF nodeval(p) AND 1 = 1 THEN
 341  31          len := nodeval(p) + 1
 342            ELSE
 343  32          len := nodeval(p)
 344            FI
 345  33        next := nextsize
 346  34        IF iscall = 1 ANDIF size AND 1 = 1 ANDIF next = 1 THEN
 347  35          n := len - 2
 348  36          setval(#dconst, n)
 349            ELSE
 350  37          n := len
 351  38          setval(#dconst, len)
 352            FI
 353  39        gen2(IADD, SWORD, #dspoff, #dconst)
 354  40        gen4(ILDIR, SBYTE, dst, src, cnt, NIL)
 355  41        adddepth(INTEGER (-n))
 356  42        freespec(s3)
 357  43        freespec(s4)
 358  44        freespec(s5)
 359  45        freedesc(src)
 360  46        freedesc(dst)
 361  47        freedesc(cnt)
 362  48        r := NIL
 363  49      END popblock
 364        
 365        END multiple
