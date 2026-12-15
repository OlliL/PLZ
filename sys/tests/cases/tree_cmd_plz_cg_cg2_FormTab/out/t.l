plzsys 0.00                              
   1        ! FormTab.p: /usr/lib/plzcg2 0x71d8..0x7b70 (PLZ/SYS), its data 0x6f4e..0x846a: the parameters and results of the
   2          procedure: registers and places in the frame !
   3        
   4        formtab MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          SBYTE := 1
   9          MREG := 2
  10          MIR := 3
  11          SWORD := 3
  12          TFRAME := 4
  13          MX := 5
  14          SLONG := 7
  15          MSTK := 8
  16          IINC := %0B
  17          ILD := %0E
  18          ILDM := %13
  19          IPUSH := %19
  20        
  21        TYPE
  22          PDESC ^DESC
  23          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  24          FORM RECORD [num BYTE size WORD pos WORD reg WORD off WORD]
  25          PFORM ^FORMS
  26          FORMS ARRAY [256 FORM]
  27        
  28        EXTERNAL
  29          fatal PROCEDURE (BYTE)
  30          gen2raw PROCEDURE (BYTE BYTE PDESC PDESC)
  31          gen4raw PROCEDURE (BYTE BYTE PDESC PDESC PDESC PDESC)
  32          setmode PROCEDURE (PDESC BYTE)
  33          setsize PROCEDURE (PDESC BYTE)
  34          setmem PROCEDURE (PDESC BYTE)
  35          settag PROCEDURE (PDESC BYTE WORD)
  36          setreg PROCEDURE (PDESC WORD)
  37          setbase PROCEDURE (PDESC WORD)
  38          setindex PROCEDURE (PDESC WORD)
  39          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  40          freedesc PROCEDURE (PDESC)
  41          movesp PROCEDURE (WORD)
  42          initstkoff PROCEDURE
  43          evenstkoff PROCEDURE
  44          takeparm PROCEDURE (WORD BYTE) RETURNS (WORD WORD)
  45          initparms PROCEDURE
  46          regsize PROCEDURE (WORD) RETURNS (BYTE)
  47          bytereg PROCEDURE (WORD) RETURNS (WORD)
  48          ishigh PROCEDURE (WORD) RETURNS (BYTE)
  49          segment BYTE
  50          adrsize BYTE
  51          parmbase WORD
  52          regfpo WORD
  53          regsp WORD
  54          dimm3 DESC
  55          dimm8 DESC
  56          loclen WORD
  57        
  58        INTERNAL
  59          sccsid ARRAY [* BYTE] := '@[$]FormTab.p%T1.3 02/03/82 15:16:41 - 87wega3.2c.%00'
  60          y6F80 ARRAY [126 BYTE]
  61          inframe BYTE  ! always 0: the parameters in registers are saved in the frame !
  62          ninparms BYTE
  63          nresults BYTE
  64          ! the parameters of the procedure from 1: size, place in the Z code, register (%FFFF: on the stack), offset !
  65          inparms FORMS
  66          results FORMS  ! its results !
  67          inlen WORD
  68          reslen WORD
  69          savelen WORD
  70        
  71        GLOBAL
  72        
  73          initforms PROCEDURE
  74          ENTRY
  75   1        ninparms := 0
  76   2        nresults := 0
  77   3        inlen := 0
  78   4        reslen := 0
  79   5      END initforms
  80        
  81          addinparm PROCEDURE (num BYTE, size WORD, pos WORD)
  82          ENTRY
  83   1        ninparms += 1
  84   2        inparms[ninparms].num := num
  85   3        inparms[ninparms].size := size
  86   4        inparms[ninparms].pos := pos
  87   5        size += size AND 1
  88   6        inlen += size
  89   7      END addinparm
  90        
  91          addresult PROCEDURE (num BYTE, size WORD, pos WORD)
  92          ENTRY
  93   1        nresults += 1
  94   2        results[nresults].num := num
  95   3        results[nresults].size := size
  96   4        results[nresults].pos := pos
  97   5        size += size AND 1
  98   6        reslen += size
  99   7      END addresult
 100        
 101          placeforms PROCEDURE
 102          LOCAL
 103            k BYTE
 104            size WORD
 105            reg WORD
 106            x5 WORD
 107            len WORD
 108            u1 WORD
 109            off WORD
 110            step BYTE
 111            n BYTE
 112            kind BYTE
 113            tab PFORM
 114          ENTRY
 115   1        step := 1
 116   2        x5 := 0
 117   3        len := 0
 118            DO
 119   4          IF step
 120              CASE 1 THEN
 121   5            k := 1
 122   6            initparms
 123   7            initstkoff
 124   8            savelen := 0
 125   9            tab := #inparms
 126  10            n := ninparms
 127  11            kind := 0
 128              CASE 2 THEN
 129  12            k := 1
 130  13            initparms
 131  14            evenstkoff
 132  15            savelen := 0
 133  16            tab := #results
 134  17            n := nresults
 135  18            kind := 1
 136              ELSE
 137  19            EXIT
 138              FI
 139              DO
 140  20            IF k > n THEN EXIT FI
 141  21            size := tab^[k].size
 142  22            reg, off := takeparm(size, kind)
 143  23            tab^[k].reg := reg
 144  24            IF reg = %FFFF THEN tab^[k].off := off FI
 145  26            k += 1
 146              OD
 147  27          k := n
 148              DO
 149  28            IF k < 1 THEN EXIT FI
 150  29            IF tab^[k].reg = %FFFF THEN
 151  30              k -= 1
 152                ELSE
 153  31              size := tab^[k].size
 154  32              len += size
 155  33              savelen += size
 156  34              tab^[k].off := -len
 157  35              IF size = 1 THEN
 158  36                len += 1
 159  37                savelen += 1
 160                  FI
 161  38              k -= 1
 162                FI
 163              OD
 164  39          step += 1
 165            OD
 166  40      END placeforms
 167        
 168          pushparm PROCEDURE (reg WORD, size WORD)
 169          LOCAL
 170            o1 PDESC
 171            u1 WORD
 172            sp PDESC
 173            o3 PDESC
 174            o4 PDESC
 175            o5 PDESC
 176          ENTRY
 177   1        sp := newdesc(MSTK, adrsize)
 178   2        setmem(sp, 1)
 179   3        setbase(sp, regsp)
 180   4        o1 := newdesc(MREG, regsize(reg))
 181   5        setreg(o1, reg)
 182   6        IF size
 183            CASE 1 THEN
 184   7          IF ishigh(reg) = 1 THEN
 185   8            o3 := newdesc(MREG, SBYTE)
 186   9            setreg(o3, bytereg(5))
 187  10            setreg(o1, bytereg(reg))
 188  11            gen2raw(ILD, SBYTE, o3, o1)
 189  12            setreg(o3, 6)
 190  13            setsize(o3, SWORD)
 191  14            gen2raw(IPUSH, SWORD, sp, o3)
 192  15            freedesc(o3)
 193              ELSE
 194  16            reg += 1
 195  17            setreg(o1, reg)
 196  18            setsize(o1, SWORD)
 197  19            gen2raw(IPUSH, SWORD, sp, o1)
 198              FI
 199  20          freedesc(o1)
 200  21          freedesc(sp)
 201            CASE 2 THEN
 202  22          gen2raw(IPUSH, SWORD, sp, o1)
 203  23          freedesc(o1)
 204  24          freedesc(sp)
 205            CASE 4 THEN
 206  25          gen2raw(IPUSH, SLONG, sp, o1)
 207  26          freedesc(o1)
 208  27          freedesc(sp)
 209            CASE 8 THEN
 210  28          freedesc(o1)
 211  29          freedesc(sp)
 212  30          sp := newdesc(MREG, SWORD)
 213  31          setreg(sp, %0102)
 214  32          o5 := newdesc(MREG, adrsize)
 215  33          IF segment = 1 THEN
 216  34            setreg(o5, 2)
 217              ELSE
 218  35            setreg(o5, 4)
 219              FI
 220  36          o3 := newdesc(MREG, adrsize)
 221  37          setreg(o3, regsp)
 222  38          gen2raw(ILD, adrsize, o5, o3)
 223  39          o4 := #dimm8
 224  40          gen2raw(IINC, adrsize, o5, o4)
 225  41          setmode(o5, MIR)
 226  42          o4 := #dimm3
 227  43          gen4raw(ILDM, SNONE, o5, sp, o4, NIL)
 228  44          freedesc(sp)
 229  45          freedesc(o3)
 230  46          freedesc(o5)
 231            ELSE
 232  47          freedesc(o1)
 233  48          freedesc(sp)
 234            FI
 235  49      END pushparm
 236        
 237          pushparms PROCEDURE
 238          LOCAL
 239            k BYTE
 240            reg WORD
 241            size WORD
 242            u1 WORD
 243          ENTRY
 244   1        k := ninparms
 245            DO
 246   2          IF k < 1 THEN EXIT FI
 247   3          reg := inparms[k].reg
 248   4          size := inparms[k].size
 249   5          IF reg = %FFFF THEN
 250   6            k -= 1
 251              ELSE
 252   7            pushparm(reg, size)
 253   8            k -= 1
 254              FI
 255            OD
 256   9        movesp(savelen)
 257  10      END pushparms
 258        
 259        INTERNAL
 260        
 261          loadres PROCEDURE (off WORD, reg WORD, size WORD)
 262          LOCAL
 263            sz BYTE
 264            o1 PDESC
 265            o2 PDESC
 266            o3 PDESC
 267            u1 WORD
 268          ENTRY
 269   1        IF reg
 270            CASE %0C THEN
 271   2          reg := %0A
 272            CASE %0104 THEN
 273   3          reg := %0102
 274            CASE %010C THEN
 275   4          reg := %010A
 276            CASE %0108 THEN
 277   5          IF size
 278              CASE 8 THEN
 279   6            reg := %0102
 280              ELSE
 281   7            fatal(255)
 282              FI
 283            FI
 284   8        IF size
 285            CASE 1 THEN
 286   9          sz := SBYTE
 287            CASE 2 THEN
 288  10          sz := SWORD
 289            CASE 4 THEN
 290  11          sz := SLONG
 291            CASE 8 THEN
 292  12          sz := SNONE
 293            ELSE
 294  13          fatal(255)
 295            FI
 296  14        o1 := newdesc(MREG, sz)
 297  15        setreg(o1, reg)
 298  16        o2 := newdesc(MX, sz)
 299  17        off := off - %0C - loclen
 300  18        settag(o2, TFRAME, off)
 301  19        setindex(o2, regfpo)
 302  20        IF size
 303            CASE 1 THEN
 304  21          setsize(o1, SWORD)
 305  22          setreg(o1, bytereg(reg))
 306  23          gen2raw(ILD, SBYTE, o1, o2)
 307            CASE 2 4 THEN
 308  24          gen2raw(ILD, sz, o1, o2)
 309            CASE 8 THEN
 310  25          o3 := #dimm3
 311  26          gen4raw(ILDM, SNONE, o1, o2, o3, NIL)
 312            ELSE
 313  27          fatal(255)
 314            FI
 315  28        freedesc(o1)
 316  29        freedesc(o2)
 317  30      END loadres
 318        
 319        GLOBAL
 320        
 321          loadress PROCEDURE
 322          LOCAL
 323            k BYTE
 324            reg WORD
 325            off WORD
 326            size WORD
 327          ENTRY
 328   1        k := 1
 329            DO
 330   2          IF k > nresults THEN EXIT FI
 331   3          reg := results[k].reg
 332   4          IF reg = %FFFF THEN EXIT FI
 333   5          off := results[k].off
 334   6          size := results[k].size
 335   7          loadres(off, reg, size)
 336   8          k += 1
 337            OD
 338   9      END loadress
 339        
 340          ! From the place of a variable in the Z code to its offset in the frame. !
 341          varoff PROCEDURE (pos WORD) RETURNS (reg WORD, off WORD)
 342          LOCAL
 343            k BYTE
 344            r WORD
 345            o WORD
 346            p WORD
 347          ENTRY
 348   1        reg := %FFFF
 349   2        IF pos >= 0 ANDIF pos < loclen THEN
 350   3          off := %FFF4 - loclen + pos
 351            ELSE
 352   4          IF pos >= loclen ANDIF loclen + inlen > pos THEN
 353   5            k := 1
 354                DO
 355   6              IF k > ninparms THEN EXIT FI
 356   7              p := inparms[k].pos
 357   8              IF p <= pos ANDIF inparms[k].size + p > pos THEN
 358   9                o := inparms[k].off
 359  10                r := inparms[k].reg
 360  11                IF INTEGER o >= 0 THEN
 361  12                  off := o + parmbase + (pos - p)
 362  13                  RETURN
 363                    FI
 364  14                off := o - %0C - loclen + (pos - p)
 365  15                IF inframe <> 0 THEN RETURN FI
 366  16                reg := r
 367  17                RETURN
 368                  FI
 369  18              k += 1
 370                OD
 371  19            fatal(254)
 372              ELSE
 373  20            IF loclen + inlen <= pos ANDIF loclen + inlen + reslen > pos THEN
 374  21              k := 1
 375                  DO
 376  22                IF k > nresults THEN EXIT FI
 377  23                p := results[k].pos
 378  24                IF p <= pos ANDIF results[k].size + p > pos THEN
 379  25                  o := results[k].off
 380  26                  IF INTEGER o >= 0 THEN
 381  27                    off := o + parmbase + (pos - p)
 382  28                    RETURN
 383                      FI
 384  29                  off := o - %0C - loclen + (pos - p)
 385  30                  RETURN
 386                    FI
 387  31                k += 1
 388                  OD
 389  32              fatal(254)
 390                ELSE
 391  33              fatal(254)
 392                FI
 393              FI
 394            FI
 395  34      END varoff
 396        
 397        END formtab
