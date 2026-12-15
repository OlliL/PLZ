plzsys 0.00                              
   1        ! Displace.p: /usr/lib/plzcg2 0x620e..0x6ba4 (PLZ/SYS), its data 0x69f6..0x6a6a: address + index: ZDISP !
   2        
   3        displace MODULE
   4        
   5        CONSTANT
   6          IADD := 0
   7          SNONE := 0
   8          TNONE := 0
   9          MIMM := 1
  10          MREG := 2
  11          WSRC := 2
  12          MIR := 3
  13          MDA := 4
  14          TFRAME := 4
  15          MX := 5
  16          WADR := 5
  17          MBA := 6
  18          MBX := 7
  19          RLOHALF := %40
  20        
  21        TYPE
  22          PDESC ^DESC
  23          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  24          PSPEC ^SPEC
  25          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  26          PNODE ^NODE
  27          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  28        
  29        EXTERNAL
  30          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  31          usedesc PROCEDURE (PDESC)
  32          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  33          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  34          dtag PROCEDURE (PDESC) RETURNS (BYTE)
  35          doff PROCEDURE (PDESC) RETURNS (WORD)
  36          dbase PROCEDURE (PDESC) RETURNS (WORD)
  37          dreg PROCEDURE (PDESC) RETURNS (WORD)
  38          dindex PROCEDURE (PDESC) RETURNS (WORD)
  39          dval PROCEDURE (PDESC) RETURNS (WORD)
  40          setmode PROCEDURE (PDESC BYTE)
  41          settag PROCEDURE (PDESC BYTE WORD)
  42          setreg PROCEDURE (PDESC WORD)
  43          setindex PROCEDURE (PDESC WORD)
  44          setatag PROCEDURE (PDESC BYTE)
  45          setval PROCEDURE (PDESC WORD)
  46          addval PROCEDURE (PDESC WORD)
  47          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  48          freedesc PROCEDURE (PDESC)
  49          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  50          orderdesc PROCEDURE (PNODE PDESC PDESC) RETURNS (PDESC PDESC)
  51          orderspc2 PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  52          pushregs PROCEDURE
  53          popregs PROCEDURE
  54          isfreereg PROCEDURE (WORD) RETURNS (BYTE)
  55          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  56          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  57          freespec PROCEDURE (PSPEC)
  58          depth PROCEDURE RETURNS (WORD)
  59          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  60          segment BYTE
  61          adrsize BYTE
  62          idxsize BYTE
  63          regfp WORD
  64          regfpo WORD
  65          sindex SPEC
  66        
  67        INTERNAL
  68          sccsid ARRAY [* BYTE] := '@[$]Displace.p%T1.1 11/05/81 12:09:45 - 87wega3.2c.%00'
  69        
  70        INTERNAL
  71        
  72          isfreer PROCEDURE (reg WORD) RETURNS (yes BYTE)
  73          ENTRY
  74   1        yes := isfreereg(reg)
  75   2      END isfreer
  76        
  77          indexreg PROCEDURE (o PDESC) RETURNS (r PDESC)
  78          LOCAL
  79            reg WORD
  80          ENTRY
  81   1        r := newdesc(MREG, idxsize)
  82   2        reg := dindex(o)
  83   3        setreg(r, reg)
  84   4      END indexreg
  85        
  86          basereg PROCEDURE (o PDESC) RETURNS (r PDESC)
  87          LOCAL
  88            reg WORD
  89          ENTRY
  90   1        r := newdesc(MREG, idxsize)
  91   2        reg := dbase(o)
  92   3        IF segment = 1 THEN reg := related(reg, RLOHALF) FI
  93   5        setreg(r, reg)
  94   6      END basereg
  95        
  96          dispda PROCEDURE (o PDESC, i PDESC) RETURNS (r PDESC)
  97          ENTRY
  98   1        IF dmode(i)
  99            CASE MIMM THEN
 100   2          addval(o, dval(i))
 101            ELSE
 102   3          pushregs
 103   4          usedesc(o)
 104   5          i := coerce(i, #sindex)
 105   6          popregs
 106   7          setmode(o, MX)
 107   8          setindex(o, dreg(i))
 108            FI
 109   9        freedesc(i)
 110  10        r := o
 111  11      END dispda
 112        
 113          dispba PROCEDURE (o PDESC, i PDESC) RETURNS (r PDESC)
 114          LOCAL
 115            b PDESC
 116          ENTRY
 117   1        IF dmode(i)
 118            CASE MIMM THEN
 119   2          addval(o, dval(i))
 120            CASE MREG THEN
 121   3          setmode(o, MBX)
 122   4          setindex(o, dreg(i))
 123            ELSE
 124   5          IF isfreer(dbase(o)) = 1 THEN
 125   6            b := basereg(o)
 126   7            gen2(IADD, idxsize, b, i)
 127   8            freedesc(b)
 128              ELSE
 129   9            pushregs
 130  10            usedesc(o)
 131  11            i := coerce(i, #sindex)
 132  12            popregs
 133  13            setmode(o, MBX)
 134  14            setindex(o, dreg(i))
 135              FI
 136            FI
 137  15        freedesc(i)
 138  16        r := o
 139  17      END dispba
 140        
 141          dispx PROCEDURE (o PDESC, i PDESC) RETURNS (r PDESC)
 142          LOCAL
 143            x PDESC
 144          ENTRY
 145   1        IF dmode(i)
 146            CASE MIMM THEN
 147   2          addval(o, dval(i))
 148            CASE MREG THEN
 149   3          x := indexreg(o)
 150   4          gen2(IADD, idxsize, i, x)
 151   5          freedesc(x)
 152   6          IF dtag(o) = TFRAME ANDIF dindex(o) = regfpo THEN addval(o, depth) FI
 153   8          setindex(o, dreg(i))
 154            ELSE
 155   9          IF isfreer(dindex(o)) = 1 THEN
 156  10            x := indexreg(o)
 157  11            gen2(IADD, idxsize, x, i)
 158  12            freedesc(x)
 159              ELSE
 160  13            pushregs
 161  14            usedesc(o)
 162  15            i := coerce(i, #sindex)
 163  16            popregs
 164  17            x := indexreg(o)
 165  18            gen2(IADD, idxsize, i, x)
 166  19            freedesc(x)
 167  20            IF dtag(o) = TFRAME ANDIF dindex(o) = regfpo THEN addval(o, depth) FI
 168  22            setindex(o, dreg(i))
 169              FI
 170            FI
 171  23        freedesc(i)
 172  24        r := o
 173  25      END dispx
 174        
 175          dispir PROCEDURE (o PDESC, i PDESC) RETURNS (r PDESC)
 176          LOCAL
 177            b PDESC
 178          ENTRY
 179   1        IF dmode(i)
 180            CASE MIMM THEN
 181   2          setmode(o, MBA)
 182   3          setval(o, dval(i))
 183            CASE MREG THEN
 184   4          IF isfreer(dbase(o)) = 1 THEN
 185   5            b := basereg(o)
 186   6            gen2(IADD, idxsize, b, i)
 187   7            freedesc(b)
 188              ELSE
 189   8            setmode(o, MBX)
 190   9            setindex(o, dreg(i))
 191              FI
 192            ELSE
 193  10          IF isfreer(dbase(o)) = 1 THEN
 194  11            b := basereg(o)
 195  12            gen2(IADD, idxsize, b, i)
 196  13            freedesc(b)
 197              ELSE
 198  14            pushregs
 199  15            usedesc(o)
 200  16            i := coerce(i, #sindex)
 201  17            popregs
 202  18            setmode(o, MBX)
 203  19            setindex(o, dreg(i))
 204              FI
 205            FI
 206  20        freedesc(i)
 207  21        r := o
 208  22      END dispir
 209        
 210          dispbx PROCEDURE (o PDESC, i PDESC) RETURNS (r PDESC)
 211          LOCAL
 212            x PDESC
 213          ENTRY
 214   1        IF dmode(i)
 215            CASE MIMM THEN
 216   2          addval(o, dval(i))
 217            CASE MREG THEN
 218   3          IF isfreer(dindex(o)) = 1 THEN
 219   4            x := indexreg(o)
 220   5            gen2(IADD, idxsize, x, i)
 221   6            freedesc(x)
 222              ELSE
 223   7            x := indexreg(o)
 224   8            gen2(IADD, idxsize, i, x)
 225   9            freedesc(x)
 226  10            setindex(o, dreg(i))
 227              FI
 228            ELSE
 229  11          IF isfreer(dindex(o)) = 1 THEN
 230  12            x := indexreg(o)
 231  13            gen2(IADD, idxsize, x, i)
 232  14            freedesc(x)
 233              ELSE
 234  15            pushregs
 235  16            usedesc(o)
 236  17            i := coerce(i, #sindex)
 237  18            popregs
 238  19            x := indexreg(o)
 239  20            gen2(IADD, idxsize, i, x)
 240  21            freedesc(x)
 241  22            setindex(o, dreg(i))
 242              FI
 243            FI
 244  23        freedesc(i)
 245  24        r := o
 246  25      END dispbx
 247        
 248        GLOBAL
 249        
 250          displace PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 251          LOCAL
 252            s1 PSPEC
 253            s2 PSPEC
 254            s3 PSPEC
 255            s4 PSPEC
 256            o1 PDESC
 257            o2 PDESC
 258            a PDESC
 259            i PDESC
 260          ENTRY
 261   1        s3 := newspec(WADR, adrsize, SNONE, 0, 1)
 262   2        s4 := newspec(WSRC, idxsize, SNONE, 0, 1)
 263   3        s1, s2 := orderspc2(p, s3, s4)
 264   4        pushregs
 265   5        o1 := eval(son(p, 0), s1)
 266   6        popregs
 267   7        pushregs
 268   8        usedesc(o1)
 269   9        o2 := eval(son(p, 1), s2)
 270  10        popregs
 271  11        a, i := orderdesc(p, o1, o2)
 272  12        pushregs
 273  13        usedesc(i)
 274  14        a := coerce(a, s3)
 275  15        popregs
 276  16        pushregs
 277  17        usedesc(a)
 278  18        i := coerce(i, s4)
 279  19        popregs
 280  20        IF dmode(a)
 281            CASE MDA THEN
 282  21          r := dispda(a, i)
 283            CASE MBA THEN
 284  22          r := dispba(a, i)
 285            CASE MIR THEN
 286  23          r := dispir(a, i)
 287            CASE MX THEN
 288  24          r := dispx(a, i)
 289            CASE MBX THEN
 290  25          r := dispbx(a, i)
 291            FI
 292  26        freespec(s1)
 293  27        freespec(s2)
 294  28      END displace
 295        
 296          ! BX has no constant part: it goes into the index. !
 297          fixbx PROCEDURE (o PDESC)
 298          LOCAL
 299            x PDESC
 300            c PDESC
 301            d WORD
 302          ENTRY
 303   1        IF o <> NIL ANDIF dmode(o) = MBX THEN
 304   2          IF dtag(o) = TFRAME ANDIF dbase(o) = regfp THEN
 305   3            d := depth
 306              ELSE
 307   4            d := 0
 308              FI
 309   5          IF dval(o) + doff(o) + d <> 0 THEN
 310   6            c := newdesc(MIMM, idxsize)
 311   7            setval(c, dval(o) + d)
 312   8            settag(c, dtag(o), doff(o))
 313   9            setatag(o, TNONE)
 314  10            settag(o, TNONE, 0)
 315  11            IF isfreer(dindex(o)) = 1 THEN
 316  12              x := indexreg(o)
 317  13              gen2(IADD, idxsize, x, c)
 318  14              freedesc(x)
 319                ELSE
 320  15              pushregs
 321  16              usedesc(o)
 322  17              c := coerce(c, #sindex)
 323  18              popregs
 324  19              x := indexreg(o)
 325  20              gen2(IADD, idxsize, c, x)
 326  21              freedesc(x)
 327  22              setindex(o, dreg(c))
 328                FI
 329  23            freedesc(c)
 330              FI
 331            FI
 332  24      END fixbx
 333        
 334        END displace
