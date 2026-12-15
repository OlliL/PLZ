plzsys 0.00                              
   1        ! zobj.p: /lib/asz2 0x5efa..0x6a82 (PLZ/SYS), module zobj of the overlay of pass 2 of asz2 (u8asz2: e.zobj), with its
   2          data 0x63de..0x67ba: the output in zobj (the object of the PLZ tools, -z): the object buffer (unit 6), runs of bytes
   3          and of words (records A, space, exclamation mark), the relocation items (B, E, F G H I J, #, $, %, quote), the
   4          section, origin and data records, the symbols and sections and the head of the module; the files of pass 2 opened
   5          (inip2f: no relocation file). The procedures the other modules call carry the names of sout.p. !
   6        
   7        zobj MODULE
   8        
   9        CONSTANT
  10          TRUE := %FF
  11          FALSE := 0
  12        
  13        TYPE
  14          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  15          PSYM ^SYM
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17          NAME ARRAY [128 BYTE]
  18          NR RECORD [h ARRAY [8 BYTE] name NAME]
  19          PNR ^NR
  20        
  21        EXTERNAL
  22          fixsecsize PROCEDURE (WORD) RETURNS (WORD)
  23          ofilerr PROCEDURE (BYTE)
  24          findsym2 PROCEDURE (WORD) RETURNS (PSYM)
  25          getifilebyte PROCEDURE RETURNS (BYTE)
  26          writefile PROCEDURE (BYTE ^BYTE WORD)
  27          wtab ARRAY [2 WORD]
  28          nextpos WORD
  29          obj BYTE
  30          nextsect BYTE
  31          sectab ARRAY [15 SECT]
  32          segmode BYTE
  33          objbuffer ARRAY [128 BYTE]
  34          objcount WORD
  35          fopen PROCEDURE (BYTE ^BYTE BYTE)
  36          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  37          readfile PROCEDURE (BYTE ^BYTE WORD)
  38          lstfnb ARRAY [71 BYTE]
  39          objfnb ARRAY [73 BYTE]
  40          ifilebuf ARRAY [256 BYTE]
  41          ifileflg BYTE
  42          mlist BYTE
  43        
  44        GLOBAL
  45          osymcnt WORD
  46          bssoffset WORD
  47          bssiz BYTE
  48          x63e4 PNR
  49          codeoffset ^NAME
  50          codesiz PSYM
  51          x63ea BYTE
  52          x63eb BYTE
  53          dataoffset WORD
  54          datasiz ^WORD
  55          x63f0 ARRAY [255 BYTE]
  56          x64f0 ARRAY [255 WORD]
  57          x66ee BYTE := 1
  58          x66ef BYTE
  59          x66f0 WORD
  60        
  61        GLOBAL
  62          pz5efa PROCEDURE (c BYTE)
  63          ENTRY
  64   1        IF obj = TRUE THEN
  65   2          objbuffer[objcount] := c
  66   3          objcount += 1
  67   4          IF objcount = %80 THEN
  68   5            writefile(6, #objbuffer[0], %80)
  69   6            objcount := 0
  70              FI
  71            FI
  72   7      END pz5efa
  73        
  74          pz5f4a PROCEDURE (w WORD)
  75          ENTRY
  76   1        pz5efa(BYTE (w / 256))
  77   2        pz5efa(BYTE w)
  78   3      END pz5f4a
  79        
  80          pz5f70 PROCEDURE
  81          ENTRY
  82   1        IF x66ee > 1 THEN
  83   2          pz5efa('A')
  84   3          pz5efa(x66ee)
  85            FI
  86   4        pz5efa(' ')
  87   5        x63eb := 0
  88            DO
  89   6          pz5efa(x63f0[x63eb])
  90   7          x63eb += 1
  91   8          IF x63eb = x66ee THEN EXIT FI
  92            OD
  93   9      END pz5f70
  94        
  95          pz5fbe PROCEDURE
  96          ENTRY
  97   1        IF x66ee > 1 THEN
  98   2          pz5efa('A')
  99   3          pz5efa(x66ee)
 100            FI
 101   4        pz5efa('!')
 102   5        x63eb := 0
 103            DO
 104   6          pz5f4a(x64f0[x63eb])
 105   7          x63eb += 1
 106   8          IF x63eb = x66ee THEN EXIT FI
 107            OD
 108   9      END pz5fbe
 109        
 110          pz6010 PROCEDURE (k BYTE)
 111          ENTRY
 112   1        IF x66ef
 113   2        CASE %32 THEN pz5f70
 114   3        CASE %34 THEN pz5fbe
 115            FI
 116   4        x66ef := k
 117   5      END pz6010
 118        
 119          oputldbyte PROCEDURE (op BYTE, s BYTE, c BYTE)
 120          ENTRY
 121   1        IF op
 122            CASE %32 THEN
 123   2          IF x66ef = %32 THEN
 124   3            x63f0[x66ee] := c
 125   4            x66ee += 1
 126   5            IF x66ee = %FF THEN
 127   6              pz6010(%32)
 128   7              x66ef := 0
 129                FI
 130              ELSE
 131   8            pz6010(%32)
 132   9            x63f0[0] := c
 133  10            x66ee := 1
 134              FI
 135            CASE %33 THEN
 136  11          pz6010(%33)
 137  12          pz5efa('B')
 138  13          pz5efa(s)
 139  14          pz5efa(' ')
 140  15          pz5efa(c)
 141            ELSE
 142  16          ofilerr(1)
 143            FI
 144  17      END oputldbyte
 145        
 146          oputldword PROCEDURE (op BYTE, s BYTE, w WORD)
 147          ENTRY
 148   1        IF op
 149            CASE %34 THEN
 150   2          IF x66ef = %34 THEN
 151   3            x64f0[x66ee] := w
 152   4            x66ee += 1
 153   5            IF x66ee = %FF THEN
 154   6              pz6010(%34)
 155   7              x66ef := 0
 156                FI
 157              ELSE
 158   8            pz6010(%34)
 159   9            x64f0[0] := w
 160  10            x66ee := 1
 161              FI
 162            CASE %35 %75 %B5 THEN
 163  11          IF op
 164  12          CASE %35 THEN pz6010(%35)
 165              CASE %75 THEN
 166  13            pz6010(%75)
 167  14            pz5efa('G')
 168              CASE %B5 THEN
 169  15            pz6010(%B5)
 170  16            pz5efa('F')
 171              FI
 172  17          pz5efa('B')
 173  18          pz5efa(s)
 174  19          pz5efa('!')
 175  20          pz5f4a(w)
 176            ELSE
 177  21          ofilerr(3)
 178            FI
 179  22      END oputldword
 180        
 181          oputexref PROCEDURE (op BYTE, hi WORD, lo WORD)
 182          ENTRY
 183   1        pz6010(%23)
 184   2        IF op AND %80 <> 0 THEN pz5efa('H') FI
 185   4        IF op
 186            CASE %23 %A3 THEN
 187   5        CASE %63 %E3 THEN pz5efa('J')
 188   6        CASE %33 %B3 THEN pz5efa('I')
 189   7        CASE %2B THEN pz5efa('G')
 190   8        CASE %27 THEN pz5efa('F')
 191            ELSE
 192   9          ofilerr(%0F)
 193            FI
 194  10        IF hi > 0 THEN
 195  11          pz5efa('E')
 196  12          pz5f4a(hi)
 197            FI
 198  13        pz5efa('#')
 199  14        pz5f4a(lo)
 200  15      END oputexref
 201        
 202          oputldlong PROCEDURE (op BYTE, s BYTE, a WORD, b WORD)
 203          ENTRY
 204   1        pz6010(op)
 205   2        IF op
 206            CASE %36 THEN
 207            CASE %37 THEN
 208   3          pz5efa('B')
 209   4          pz5efa(s)
 210            CASE %23 THEN
 211   5          oputldword(%34, 0, 0)
 212   6          oputexref(%23, a, b)
 213   7          RETURN
 214            ELSE
 215   8          ofilerr(2)
 216            FI
 217   9        pz5efa('"')
 218  10        pz5f4a(a)
 219  11        pz5f4a(b)
 220  12      END oputldlong
 221        
 222          oputsaddr PROCEDURE (k BYTE, s BYTE, v WORD)
 223          ENTRY
 224   1        pz6010(k)
 225   2        IF k
 226            CASE 0 THEN
 227   3          pz5efa('%%')
 228   4          pz5efa(s)
 229   5          pz5f4a(v)
 230            CASE 1 THEN
 231   6          pz5efa('$')
 232   7          pz5efa(s)
 233   8          oputldword(%34, s, v)
 234            CASE 2 3 THEN
 235   9          pz5efa('$')
 236  10          pz5efa(s)
 237  11        CASE 4 THEN oputldword(%35, s, v)
 238  12        CASE 5 THEN oputldword(%34, s, v)
 239            CASE 6 THEN
 240  13          pz5efa('H')
 241  14          pz5efa('%%')
 242  15          pz5efa(s)
 243  16          pz5f4a(v)
 244            CASE 8 9 THEN
 245  17          pz5efa('H')
 246  18          pz5efa('$')
 247  19          pz5efa(s)
 248  20        CASE %0A THEN oputldbyte(%33, s, BYTE v)
 249            CASE 7 THEN
 250  21          pz5efa('H')
 251  22          pz5efa('$')
 252  23          pz5efa(s)
 253  24          oputldbyte(%32, s, BYTE v)
 254  25        CASE %0B THEN oputldbyte(%32, s, BYTE v)
 255            ELSE
 256  26          ofilerr(%0D)
 257            FI
 258  27      END oputsaddr
 259        
 260          oputbegsec PROCEDURE (s BYTE)
 261          ENTRY
 262   1        pz6010(%0F)
 263   2        pz5efa(%0F)
 264   3        pz5efa(s)
 265   4      END oputbegsec
 266        
 267          oputlocnt PROCEDURE (k BYTE, v WORD)
 268          ENTRY
 269   1        pz6010(k)
 270   2        pz5efa(k)
 271   3        pz5f4a(v)
 272   4      END oputlocnt
 273        
 274          oputmess PROCEDURE
 275          ENTRY
 276   1        pz6010(%0C)
 277   2        x63eb := getifilebyte
 278   3        pz5efa(%0C)
 279   4        pz5efa(x63eb)
 280            DO
 281   5          pz5efa(getifilebyte)
 282   6          x63eb -= 1
 283   7          IF x63eb = 0 THEN EXIT FI
 284            OD
 285   8      END oputmess
 286        
 287          oputrep PROCEDURE (n BYTE)
 288          ENTRY
 289   1        pz6010(%40)
 290   2        pz5efa(%40)
 291   3        pz5efa(n)
 292   4      END oputrep
 293        
 294          pz6508 PROCEDURE
 295          ENTRY
 296   1        x63eb := 0
 297            DO
 298   2          pz5efa(codeoffset^[x63eb])
 299   3          x63eb += 1
 300   4          IF x63eb = x63ea THEN EXIT FI
 301            OD
 302   5      END pz6508
 303        
 304          pz6546 PROCEDURE (n WORD)
 305          ENTRY
 306   1        codesiz := findsym2(n)
 307   2        x63ea := codesiz^.len AND %7F
 308   3        x63e4 := PNR codesiz
 309   4        codeoffset := #x63e4^.name
 310   5      END pz6546
 311        
 312          oputsym PROCEDURE (k BYTE, s BYTE, n WORD) RETURNS (r WORD)
 313          ENTRY
 314   1        pz6546(n)
 315   2        r := 0
 316   3        IF k
 317            CASE 4 THEN
 318   4          pz5efa(k)
 319   5          pz5efa(x63ea + 3)
 320   6          pz5efa(BYTE codesiz^.vlo)
 321   7          pz5f4a(sectab[s].f)
 322            CASE 7 THEN
 323   8          pz5efa(k)
 324   9          pz5efa(x63ea + 2)
 325  10          pz5f4a(0)
 326  11          r := 1
 327            CASE 5 6 THEN
 328  12          pz5efa(k)
 329  13          pz5efa(x63ea + 7)
 330  14          IF codesiz^.kind
 331  15          CASE %71 %6F %6E THEN codesiz := findsym2(codesiz^.vlo)
 332              FI
 333  16          pz5f4a(codesiz^.vhi)
 334  17          pz5f4a(codesiz^.vlo)
 335  18          pz5efa(0)
 336  19          pz5f4a(0)
 337            ELSE
 338  20          ofilerr(%10)
 339            FI
 340  21        pz6508
 341  22      END oputsym
 342        
 343          scansym PROCEDURE (k BYTE)
 344          LOCAL
 345            n WORD
 346            i WORD
 347            t WORD
 348            wp ^WORD
 349            a BYTE
 350            len BYTE
 351          ENTRY
 352   1        n := 0
 353   2        wp := #wtab[0]
 354   3        i := wp^
 355            DO
 356   4          IF i >= nextpos THEN EXIT FI
 357   5          codesiz := findsym2(i)
 358   6          len := codesiz^.len AND %7F
 359   7          IF codesiz^.kind
 360              CASE %6E %6B %6F %71 THEN
 361   8            IF len <> 0 THEN
 362   9              IF codesiz^.kind
 363                  CASE %6F %71 THEN
 364  10                t := codesiz^.vlo
 365  11                codesiz := findsym2(codesiz^.vlo)
 366  12              CASE %6E THEN t := codesiz^.vlo
 367                  ELSE
 368  13                t := i
 369                  FI
 370  14              a := codesiz^.attr
 371  15              IF k
 372                  CASE %0A THEN
 373                  CASE %0E THEN
 374  16                IF a AND %80 <> 0 THEN osymcnt += oputsym(%0E, 0, i) FI
 375                  CASE 5 THEN
 376  18                IF a AND 4 <> 0 ANDIF a AND %10 <> 0 THEN
 377  19                  IF a AND 1 = 0 THEN
 378  20                    osymcnt += oputsym(5, 0, i)
 379                      ELSE
 380  21                    osymcnt += oputsym(6, 0, i)
 381                      FI
 382                    FI
 383                  CASE 7 THEN
 384  22                IF a AND 8 <> 0 ANDIF a AND %20 <> 0 THEN
 385  23                  n := oputsym(7, 0, i)
 386  24                  codesiz := findsym2(t)
 387  25                  codesiz^.vlo := osymcnt
 388  26                  osymcnt := osymcnt + n
 389                    FI
 390                  FI
 391                FI
 392              FI
 393  27          i := (WORD len + 8 + 1) / 2 + i
 394            OD
 395  28      END scansym
 396        
 397          oputsyms PROCEDURE
 398          ENTRY
 399   1        bssiz := 0
 400   2        IF nextsect > 0 THEN
 401              DO
 402   3            IF sectab[bssiz].a <> %FFFF THEN osymcnt += oputsym(4, bssiz, sectab[bssiz].a) FI
 403   5            bssiz += 1
 404   6            IF bssiz = nextsect THEN EXIT FI
 405              OD
 406            FI
 407   7        scansym(7)
 408   8        scansym(5)
 409   9      END oputsyms
 410        
 411          pz68f0 PROCEDURE (n BYTE, s BYTE)
 412          ENTRY
 413            DO
 414   1          dataoffset := fixsecsize(sectab[s].f)
 415   2          sectab[s].f := dataoffset
 416   3          bssoffset := bssoffset + dataoffset
 417   4          s += 1
 418   5          IF s = n THEN EXIT FI
 419            OD
 420   6      END pz68f0
 421        
 422          oputmod PROCEDURE
 423          ENTRY
 424   1        pz68f0(nextsect, 0)
 425   2        datasiz := #wtab[0]
 426   3        pz6546(datasiz^)
 427   4        IF segmode = TRUE THEN
 428   5          pz5efa(1)
 429   6          pz5efa(x63ea + 4)
 430   7          pz5f4a(0)
 431            ELSE
 432   8          pz5efa(2)
 433   9          pz5efa(x63ea + 2)
 434            FI
 435  10        pz5f4a(bssoffset)
 436  11        pz6508
 437  12        pz5efa(%0C)
 438  13        pz5efa(1)
 439  14        pz5efa(0)
 440  15      END oputmod
 441        
 442          oputendmod PROCEDURE
 443          ENTRY
 444   1        pz6010(3)
 445   2        pz5efa(3)
 446   3      END oputendmod
 447        
 448          inip2f PROCEDURE
 449          ENTRY
 450   1        IF mlist = TRUE THEN fopen(5, #lstfnb[0], 1) FI
 451   3        IF obj = TRUE THEN fopen(6, #objfnb[0], 1) FI
 452   5        IF ifileflg = TRUE THEN
 453   6          IF SEEK(7, 0, 0, 0) <> %80 THEN ofilerr(%0E) FI
 454   8          readfile(7, #ifilebuf[0], %100)
 455            FI
 456   9        IF SEEK(4, 0, 0, 0) <> %80 THEN ofilerr(%0C) FI
 457  11      END inip2f
 458        END zobj
