plzsys 0.00                              
   1        ! initial.p: /bin/as 0x9b56..0xa38c (PLZ/SYS), module initial of the overlay of pass 1 (u8as: e.initia (the end of the
   2          name guessed)): sections and the location counter, initial values of scalars, strings and arrays !
   3        
   4        initial MODULE
   5        
   6        CONSTANT
   7          TRUE := %FF
   8          FALSE := 0
   9        
  10        TYPE
  11          PB ^BYTE
  12          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  13          PSYM ^SYM
  14          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  15        
  16        EXTERNAL
  17          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  18          getsize PROCEDURE (WORD BYTE) RETURNS (WORD)
  19          alignpc PROCEDURE (WORD WORD) RETURNS (WORD)
  20          eolerror PROCEDURE (BYTE)
  21          advance PROCEDURE
  22          initvar PROCEDURE (WORD)
  23          haslabels PROCEDURE
  24          iputbyte PROCEDURE (BYTE)
  25          iputbyteval PROCEDURE (BYTE BYTE)
  26          advpc PROCEDURE (WORD)
  27          outpc PROCEDURE
  28          flushb PROCEDURE
  29          iputopr PROCEDURE
  30          initexpr PROCEDURE RETURNS (BYTE)
  31          sectab ARRAY [15 SECT]
  32          tok BYTE
  33          nexttok BYTE
  34          emptybrks BYTE
  35          endopbufptr WORD
  36          lc WORD
  37          locflag BYTE
  38          locmode BYTE
  39          initmode BYTE
  40          savesc BYTE
  41          sc BYTE
  42          sectdefault BYTE
  43          stararray BYTE
  44          opbuffer ARRAY [128 BYTE]
  45          tokbuf BYTE
  46          toktext ARRAY [127 BYTE]
  47          opbufptr PB
  48          findtype PROCEDURE (WORD) RETURNS (BYTE)
  49        
  50        GLOBAL
  51          ! Empties opbuffer. !
  52          resetopbuffer PROCEDURE
  53          ENTRY
  54   1        opbufptr := #opbuffer[0]
  55   2      END resetopbuffer
  56        
  57          ! lc += n, nothing written. !
  58          addtolc PROCEDURE (n WORD)
  59          ENTRY
  60   1        lc := lc + n
  61   2      END addtolc
  62        
  63          ! Keeps lc in the section (b in absolute, c in relocatable mode). !
  64          updatemode PROCEDURE
  65          ENTRY
  66   1        IF locmode = 1 THEN
  67   2          sectab[sc].b := lc
  68            ELSE
  69   3          sectab[sc].c := lc
  70            FI
  71   4      END updatemode
  72        
  73          ! Leaves the current section (its size, lc, mode kept) and enters section s. !
  74          intupdatelc PROCEDURE (s BYTE)
  75          ENTRY
  76   1        IF sc <> %FF THEN
  77   2          IF locmode = 0 ANDIF sectab[sc].f < lc THEN sectab[sc].f := lc FI
  78   4          updatemode
  79   5          sectab[sc].d := locmode
  80            FI
  81   6        sc := s
  82   7        locmode := sectab[sc].d
  83   8        IF locmode = 0 THEN
  84   9          lc := sectab[sc].c
  85            ELSE
  86  10          lc := sectab[sc].b
  87            FI
  88  11        locflag := 0
  89  12        haslabels
  90  13      END intupdatelc
  91        
  92          ! intupdatelc and record %0F with the section, when it changes. !
  93          updatelc PROCEDURE (s BYTE)
  94          ENTRY
  95   1        IF s <> sc THEN
  96   2          intupdatelc(s)
  97   3          iputbyteval(%0F, s)
  98            FI
  99   4      END updatelc
 100        
 101          ! The default section of declarations: data (f 1) or code (0); switched to at once under $SDEFAULT. !
 102          datasect PROCEDURE (f BYTE)
 103          ENTRY
 104   1        IF sectdefault = %FF THEN
 105   2          IF f <> 0 THEN updatelc(1) ELSE updatelc(0) FI
 106            FI
 107   5        savesc := f
 108   6      END datasect
 109        
 110          ! Makes lc even when the type t needs it: a fill byte (%1D, %20 %FF), or only the counter without
 111            initialisation. !
 112          alignto PROCEDURE (t WORD)
 113          ENTRY
 114   1        IF alignpc(lc, t) <> lc THEN
 115   2          IF initmode = 1 THEN
 116   3            lc += 1
 117              ELSE
 118   4            advpc(1)
 119   5            iputbyte(%1D)
 120   6            iputbyteval(%20, %FF)
 121              FI
 122            FI
 123   7      END alignto
 124        
 125          ! One initial value of size bytes (record code %1D byte, %1E word, %1F long and the expression from opbuffer); ? or
 126            an early ] leave the place uninitialised. !
 127          initval PROCEDURE (t WORD, size WORD, code BYTE)
 128          LOCAL
 129            ok BYTE
 130          ENTRY
 131   1        ok := 1
 132   2        IF tok = %96 ORIF emptybrks <> 0 THEN
 133   3          alignto(t)
 134   4          addtolc(size)
 135   5          outpc
 136   6          IF emptybrks = 0 THEN advance FI
 137            ELSE
 138   8          IF initmode = 2 THEN ok := initexpr FI
 139  10          IF ok = 0 THEN initmode := 1 FI
 140  12          IF initmode <> 1 THEN
 141  13            alignto(t)
 142  14            advpc(size)
 143  15            iputbyte(code)
 144  16            iputopr
 145  17            opbufptr := PB (endopbufptr)
 146              FI
 147            FI
 148  18      END initval
 149        
 150          ! A BYTE initial value (or only the place). !
 151          initb PROCEDURE
 152          ENTRY
 153   1        IF initmode <> 1 THEN
 154   2          initval(%73, 1, %1D)
 155   3          IF initmode <> 1 THEN RETURN FI
 156            FI
 157   4        lc += 1
 158   5      END initb
 159        
 160          ! A WORD initial value (or only the place, made even). !
 161          allocword PROCEDURE
 162          ENTRY
 163   1        IF initmode <> 1 THEN
 164   2          initval(%74, 2, %1E)
 165   3          IF initmode <> 1 THEN RETURN FI
 166            FI
 167   4        lc := alignpc(lc, %74) + 2
 168   5      END allocword
 169        
 170          ! A LONG initial value (or only the place, made even). !
 171          alloclong PROCEDURE
 172          ENTRY
 173   1        IF initmode <> 1 THEN
 174   2          initval(%75, 4, %1F)
 175   3          IF initmode <> 1 THEN RETURN FI
 176            FI
 177   4        lc := alignpc(lc, %75) + 4
 178   5      END alloclong
 179        
 180          ! The initial values of a record: its fields in order, the end made even. !
 181          recordinit PROCEDURE (t WORD)
 182          LOCAL
 183            m WORD
 184            p PSYM
 185            stop WORD
 186          ENTRY
 187   1        p := symaddr(t)
 188   2        IF initmode = 1 THEN
 189   3          addtolc(p^.vhi)
 190            ELSE
 191   4          m := p^.vlo
 192   5          stop := p^.vhi + lc
 193              DO
 194   6            IF m = 0 THEN EXIT FI
 195   7            p := symaddr(m)
 196   8            m := p^.vlo
 197   9            p := symaddr(p^.vhi)
 198  10            alignto(p^.vhi)
 199  11            initvar(p^.vhi)
 200              OD
 201  12          IF stop <> lc THEN alignto(%74) FI
 202            FI
 203  14      END recordinit
 204        
 205          ! A string initial value (record %41 and the bytes), strings that follow appended; returns the length so far,
 206            warning %51 when it is longer than max. !
 207          string PROCEDURE (max WORD, n WORD) RETURNS (r WORD)
 208          LOCAL
 209            p PB
 210            len BYTE
 211          ENTRY
 212   1        r := n
 213   2        len := tokbuf
 214   3        r += WORD len
 215   4        tokbuf := 0
 216   5        IF r > max THEN
 217   6          r := max
 218   7          eolerror(%51)
 219            FI
 220   8        advpc(WORD len)
 221   9        iputbyteval(%41, len)
 222  10        iputbyte(%20)
 223  11        p := #toktext[0]
 224            DO
 225  12          IF len <= 0 THEN EXIT FI
 226  13          iputbyte(p^)
 227  14          len -= 1
 228  15          p := INC p
 229            OD
 230  16        advance
 231  17        IF nexttok = %68 THEN r := string(max, r) FI
 232  19      END string
 233        
 234          ! One element of a list of an open array: TRUE when it was an initial value. !
 235          initscalar PROCEDURE (t WORD) RETURNS (ok BYTE)
 236          LOCAL
 237            p PSYM
 238          ENTRY
 239   1        ok := TRUE
 240   2        IF t
 241   3        CASE %73 THEN initval(%73, 1, %1D)
 242   4        CASE %74 THEN initval(%74, 2, %1E)
 243   5        CASE %75 THEN initval(%75, 4, %1F)
 244            ELSE
 245   6          p := symaddr(t)
 246   7          IF p^.kind = %78 THEN
 247   8            ok := initscalar(p^.vlo)
 248              ELSE
 249   9            eolerror(%42)
 250  10            ok := 0
 251              FI
 252            FI
 253  11        IF initmode = 1 THEN ok := 0 FI
 254  13      END initscalar
 255        
 256          ! A repeated value: record %40 with a count (255 at most), the code and the expression; returns the count left.
 257            !
 258          putrep PROCEDURE (n WORD, code BYTE, size WORD) RETURNS (r WORD)
 259          LOCAL
 260            RET_BYTE WORD
 261            tot WORD
 262          ENTRY
 263   1        RET_BYTE := %FF
 264   2        IF n < RET_BYTE THEN RET_BYTE := n FI
 265   4        tot := RET_BYTE * size
 266   5        advpc(size)
 267   6        iputbyte(%40)
 268   7        iputbyte(BYTE RET_BYTE)
 269   8        iputbyte(code)
 270   9        flushb
 271  10        addtolc(tot - size)
 272  11        r := n - RET_BYTE
 273  12      END putrep
 274        
 275          ! The initial values of an array: an open array takes its length from them (a string, a list); else no init, a
 276            string, a list, or one value for all (%40 repeats, between %13 and %12 when more than 255). !
 277          initarr PROCEDURE (t WORD)
 278          LOCAL
 279            n WORD
 280            esz WORD
 281            tot WORD
 282            d WORD
 283            code BYTE
 284            p PSYM
 285          ENTRY
 286   1        p := symaddr(t)
 287   2        t := p^.vhi
 288   3        d := p^.vlo
 289   4        p := symaddr(d)
 290   5        IF stararray = %FF THEN
 291   6          n := 0
 292   7          IF initmode
 293              CASE 4 THEN
 294   8            IF findtype(t) <> %73 THEN
 295   9              eolerror(%8D)
 296                ELSE
 297  10              n := string(%FFFF, 0)
 298                FI
 299  11            p := symaddr(d)
 300  12            p^.vhi := n
 301  13            advance
 302  14          CASE 3 THEN eolerror(%3F)
 303              CASE 2 THEN
 304  15            n := 0
 305                DO
 306  16              IF initscalar(t) = 0 THEN EXIT FI
 307  17              n += 1
 308                OD
 309  18            p := symaddr(d)
 310  19            p^.vhi := n
 311              ELSE
 312              FI
 313            ELSE
 314  20          n := p^.vhi
 315  21          esz := getsize(t, 0)
 316  22          tot := esz * n
 317  23          IF initmode
 318  24          CASE 1 THEN addtolc(tot)
 319              CASE 4 THEN
 320  25            IF tot <> n THEN
 321  26              eolerror(%8D)
 322                ELSE
 323  27              addtolc(n - string(n, 0))
 324                FI
 325  28            advance
 326              CASE 2 THEN
 327                DO
 328  29              IF n <= 0 THEN EXIT FI
 329  30              initvar(t)
 330  31              n -= 1
 331                OD
 332              CASE 3 THEN
 333  32            IF t
 334  33            CASE %73 THEN code := %1D
 335  34            CASE %74 THEN code := %1E
 336  35            CASE %75 THEN code := %1F
 337                ELSE
 338  36              code := 0
 339                FI
 340  37            IF code = 0 ORIF n < 3 THEN
 341                  DO
 342  38                IF n <= 0 THEN EXIT FI
 343  39                initvar(t)
 344  40                n -= 1
 345                  OD
 346                ELSE
 347  41              alignto(t)
 348  42              n := putrep(n, code, esz)
 349  43              IF n <> 0 THEN
 350  44                iputbyte(%13)
 351                    DO
 352  45                  n := putrep(n, code, esz)
 353  46                  IF n = 0 THEN EXIT FI
 354                    OD
 355  47                iputbyte(%12)
 356                  FI
 357  48              opbufptr := PB (endopbufptr)
 358                FI
 359              FI
 360            FI
 361  49      END initarr
 362        END initial
