plzsys 0.00                              
   1        ! pass2.p: /lib/as2 and /lib/asz2 0x2d5e..0x362c (PLZ/SYS), module pass2 of the overlay of pass 2 (u8as: e.pass2.),
   2          with its data 0x5eb8..0x5f76: the location counter, the errors of a line, the main loop over the records of the
   3          intermediate file (translate, pass2), the error lines of the listing (outputerrpc) !
   4        
   5        pass2 MODULE
   6        
   7        CONSTANT
   8          CR := %0D
   9          TRUE := %FF
  10          FALSE := 0
  11          UNIX := 1
  12        
  13        TYPE
  14          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  15          PSYM ^SYM
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17          REC RECORD [kind b1 BYTE f2 f4 WORD b6 b7 BYTE f8 fa WORD bc bd BYTE]
  18          PREC ^REC
  19        
  20        EXTERNAL
  21          zero PROCEDURE RETURNS (WORD)
  22          putch PROCEDURE (BYTE BYTE)
  23          putdec PROCEDURE (BYTE INTEGER)
  24          puthex PROCEDURE (BYTE WORD)
  25          listerrors PROCEDURE
  26          oputlocnt PROCEDURE (BYTE WORD)
  27          listlocntr PROCEDURE
  28          translateinstr PROCEDURE (WORD)
  29          listcr PROCEDURE (WORD)
  30          nextline PROCEDURE
  31          getifilebyte PROCEDURE RETURNS (BYTE)
  32          getifileword PROCEDURE RETURNS (WORD)
  33          initop PROCEDURE (PREC)
  34          gettag PROCEDURE (BYTE PREC) RETURNS (BYTE)
  35          sectioncheck PROCEDURE
  36          putlistbyte PROCEDURE (BYTE BYTE)
  37          oputldbyte PROCEDURE (BYTE BYTE BYTE)
  38          putlistword PROCEDURE (BYTE WORD)
  39          oputldword PROCEDURE (BYTE BYTE WORD)
  40          putlistlong PROCEDURE (BYTE WORD WORD)
  41          oputldlong PROCEDURE (BYTE BYTE WORD WORD)
  42          listline PROCEDURE (WORD)
  43          oputendmod PROCEDURE
  44          dumpinit PROCEDURE
  45          findsymbol PROCEDURE (WORD) RETURNS (PREC)
  46          oputbegsec PROCEDURE (BYTE)
  47          oputmess PROCEDURE
  48          getoperand PROCEDURE (BYTE)
  49          p518c PROCEDURE (BYTE)
  50          getwordfield PROCEDURE (BYTE)
  51          p5398 PROCEDURE (BYTE)
  52          oputrep PROCEDURE (BYTE)
  53          listch PROCEDURE (BYTE)
  54          oputmod PROCEDURE
  55          oputsyms PROCEDURE
  56          flushlfile PROCEDURE
  57          listdecword PROCEDURE (WORD BYTE)
  58          listword PROCEDURE (WORD)
  59          transjprinst PROCEDURE RETURNS (WORD)
  60          plineb ARRAY [48 BYTE]
  61          ERRCNT WORD
  62          ifilecount WORD
  63          mlist BYTE
  64          pcprnt BYTE
  65          print BYTE
  66          sectab ARRAY [15 SECT]
  67          objcount WORD
  68          locntr WORD
  69          listcol BYTE
  70          errflg BYTE
  71          instrerrflg BYTE
  72          listflag BYTE
  73          lastline BYTE
  74          readiline BYTE
  75          currentsection BYTE
  76          currentarea BYTE
  77          errorbuffer ARRAY [20 BYTE]
  78          errpcbuffer ARRAY [20 WORD]
  79          errcount BYTE
  80          endseg BYTE
  81          initlimit BYTE
  82          newline BYTE
  83          stmtcol BYTE
  84          ttyflag BYTE
  85          bexflag BYTE
  86          onelineflag BYTE
  87          onelncount BYTE
  88          pageflag BYTE
  89          repflag BYTE
  90          offsetpart ARRAY [10 REC]
  91        
  92        GLOBAL
  93          x5eb8 PREC
  94          x5eba WORD
  95          x5ebc WORD
  96          x5ebe BYTE
  97          x5ebf BYTE
  98          x5ec0 PREC
  99          x5ec2 BYTE
 100          x5ec3 BYTE
 101          x5ec4 BYTE
 102          x5ec5 ARRAY [* BYTE] := 'LOC    OBJ CODE    STMT SOURCE STATEMENT%R%R'
 103          x5eef BYTE
 104          bvalflg BYTE
 105          forceflg BYTE
 106          addrmode BYTE
 107          savlocntr WORD
 108          savflg BYTE
 109          x5ef7 ARRAY [* BYTE] := '             **** ERROR '
 110        
 111        GLOBAL
 112          outputlocntr PROCEDURE (k BYTE, w WORD)
 113          ENTRY
 114   1        IF x5ec2 <> 0 ORIF k <> addrmode ORIF w <> locntr THEN
 115   2          x5ec2 := 0
 116   3          locntr := w
 117   4          addrmode := k
 118   5          IF savflg = 0 THEN
 119   6            savflg := TRUE
 120   7            savlocntr := w
 121              FI
 122   8          IF addrmode = 'A' THEN oputlocnt(%11, locntr) ELSE oputlocnt(%10, locntr) FI
 123            FI
 124  11      END outputlocntr
 125        
 126          forcelocntr PROCEDURE
 127          LOCAL
 128            save BYTE
 129          ENTRY
 130   1        IF forceflg = TRUE THEN
 131   2          save := currentarea
 132   3          currentarea := x5eef
 133   4          listlocntr
 134   5          currentarea := save
 135            FI
 136   6      END forcelocntr
 137        
 138          saverror PROCEDURE (c BYTE)
 139          LOCAL
 140            i BYTE
 141          ENTRY
 142   1        i := 0
 143   2        errflg := TRUE
 144   3        IF c <> TRUE ANDIF pcprnt = 0 THEN
 145              DO
 146   4            IF errorbuffer[i] = c ORIF i = errcount THEN EXIT FI
 147   5            i += 1
 148              OD
 149            ELSE
 150   6          i := errcount
 151            FI
 152   7        IF errcount < 20 ANDIF i = errcount THEN
 153   8          errorbuffer[errcount] := c
 154   9          errpcbuffer[errcount] := zero
 155  10          errcount += 1
 156            FI
 157  11      END saverror
 158        
 159          instructiontag PROCEDURE (w WORD)
 160          ENTRY
 161   1        translateinstr(w)
 162   2        IF newline = 0 THEN
 163   3          IF bexflag = 0 THEN listcr(1) FI
 164            ELSE
 165   5          nextline
 166   6          x5ebe := 0
 167            FI
 168   7      END instructiontag
 169        
 170          errortag PROCEDURE
 171          ENTRY
 172   1        saverror(getifilebyte)
 173   2      END errortag
 174        
 175          getinitag PROCEDURE
 176          ENTRY
 177   1        x5ec0 := #offsetpart[0]
 178   2        initop(x5ec0)
 179   3        IF gettag(x5ec3, x5ec0) = 0 THEN FI
 180   4        IF x5ec0^.kind
 181   5        CASE %31 THEN outputlocntr('R', x5ec0^.f4)
 182   6        CASE %30 THEN outputlocntr('A', x5ec0^.f4)
 183            CASE %32 THEN
 184   7          x5ebe := TRUE
 185   8          forceflg := 0
 186   9          sectioncheck
 187  10          putlistbyte(%32, BYTE x5ec0^.f4)
 188  11          oputldbyte(%32, x5ec0^.b6, BYTE x5ec0^.f4)
 189            CASE %34 THEN
 190  12          x5ebe := TRUE
 191  13          forceflg := 0
 192  14          sectioncheck
 193  15          putlistword(%34, x5ec0^.f4)
 194  16          oputldword(%34, x5ec0^.b6, x5ec0^.f4)
 195            CASE %36 THEN
 196  17          x5ebe := TRUE
 197  18          forceflg := 0
 198  19          sectioncheck
 199  20          putlistlong(%36, x5ec0^.f2, x5ec0^.f4)
 200  21          oputldlong(%36, 0, x5ec0^.f2, x5ec0^.f4)
 201            ELSE
 202  22          forcelocntr
 203  23          saverror(%FE)
 204            FI
 205  24      END getinitag
 206        
 207          translate PROCEDURE
 208          LOCAL
 209            n BYTE
 210            w WORD
 211          ENTRY
 212   1        instrerrflg := 0
 213            DO
 214   2          x5ec3 := getifilebyte
 215   3          IF x5ec3
 216   4          CASE %1B THEN errortag
 217              CASE %15 %1A THEN
 218   5            forcelocntr
 219   6            IF x5ec3 = %15 THEN x5ebc := getifileword FI
 220   8            IF newline = 0 THEN
 221   9              IF x5ebe = TRUE ANDIF bexflag = 0 THEN listcr(1) FI
 222  11              x5ebc -= 1
 223  12              IF errflg = TRUE THEN
 224  13                listerrors
 225  14                errflg := 0
 226                  FI
 227                FI
 228  15            newline := TRUE
 229  16            x5ebe := 0
 230  17            IF x5ec3 = %15 ANDIF onelineflag = TRUE THEN
 231  18              IF WORD onelncount > x5ebc THEN
 232  19                onelncount -= BYTE x5ebc
 233                  ELSE
 234  20                listline(x5ebc - WORD onelncount)
 235  21                onelineflag := 0
 236  22                onelncount := 0
 237                  FI
 238                ELSE
 239  23              IF x5ec3 = %15 THEN
 240  24                listline(x5ebc)
 241                  ELSE
 242  25                listline(1)
 243  26                onelineflag := TRUE
 244  27                onelncount += 1
 245                  FI
 246                FI
 247              CASE %1C %2A THEN
 248  28            forceflg := TRUE
 249  29            w := getifileword
 250  30            IF x5ec3 = %2A THEN w += sectab[currentsection].i FI
 251  32            x5eef := currentarea
 252  33            savflg := TRUE
 253  34            savlocntr := w
 254              CASE %16 THEN
 255  35            sectioncheck
 256  36            forcelocntr
 257  37            w := getifileword
 258  38            instructiontag(w)
 259  39            IF endseg = TRUE THEN
 260  40              endseg := 0
 261  41              oputendmod
 262  42              EXIT
 263                FI
 264              CASE %27 THEN
 265  43            w := transjprinst
 266  44            sectioncheck
 267  45            forcelocntr
 268  46            instructiontag(w)
 269  47            IF endseg = TRUE THEN
 270  48              endseg := 0
 271  49              oputendmod
 272  50              EXIT
 273                FI
 274  51          CASE %2B THEN sectab[getifilebyte].i := 0
 275              CASE %03 THEN
 276  52            forcelocntr
 277  53            dumpinit
 278  54            oputendmod
 279  55            EXIT
 280              CASE %0F THEN
 281  56            x5ec2 := TRUE
 282  57            currentsection := getifilebyte
 283  58            x5eb8 := findsymbol(sectab[currentsection].a)
 284  59            currentarea := BYTE x5eb8^.f4
 285  60            oputbegsec(currentsection)
 286              CASE %19 THEN
 287  61            x5ec3 := getifilebyte
 288  62            IF x5ec3
 289  63            CASE 0 THEN listflag := 0
 290  64            CASE %40 THEN listflag := TRUE
 291                CASE 1 THEN
 292  65              ttyflag := 0
 293  66              stmtcol := %13
 294  67              IF UNIX = 0 THEN initlimit := %0D ELSE initlimit := %0F FI
 295                CASE %41 THEN
 296  70              ttyflag := TRUE
 297  71              stmtcol := %0F
 298  72              IF UNIX = 0 THEN initlimit := 8 ELSE initlimit := %0A FI
 299  75            CASE 2 THEN bexflag := 0
 300  76            CASE %42 THEN bexflag := TRUE
 301  77            CASE %80 THEN pageflag := TRUE
 302                FI
 303  78          CASE %0C THEN oputmess
 304              CASE %1D THEN
 305  79            x5ebe := TRUE
 306  80            sectioncheck
 307  81            getoperand(0)
 308  82            bvalflg := TRUE
 309  83            p518c(0)
 310  84            bvalflg := 0
 311              CASE %1E THEN
 312  85            x5ebe := TRUE
 313  86            sectioncheck
 314  87            getoperand(0)
 315  88            getwordfield(0)
 316              CASE %1F THEN
 317  89            x5ebe := TRUE
 318  90            sectioncheck
 319  91            getoperand(0)
 320  92            p5398(0)
 321              CASE %41 THEN
 322  93            x5ebe := TRUE
 323  94            sectioncheck
 324  95            x5ec3 := getifilebyte
 325  96            n := getifilebyte
 326                DO
 327  97              n := getifilebyte
 328  98              oputldbyte(%32, 0, n)
 329  99              putlistbyte(%32, n)
 330 100              x5ec3 -= 1
 331 101              IF x5ec3 = 0 THEN EXIT FI
 332                OD
 333              CASE %13 THEN
 334 102            x5ebf := bexflag
 335 103            bexflag := TRUE
 336              CASE %12 THEN
 337 104            bexflag := x5ebf
 338 105            x5ebe := 0
 339              CASE %40 THEN
 340 106            n := getifilebyte
 341 107            oputrep(n)
 342 108            repflag := TRUE
 343              ELSE
 344 109            getinitag
 345              FI
 346            OD
 347 110      END translate
 348        
 349          pass2 PROCEDURE
 350          ENTRY
 351   1        ifilecount := 0
 352   2        objcount := 0
 353   3        IF mlist <> 0 ORIF print <> 0 THEN readiline := TRUE ELSE readiline := 0 FI
 354   6        listcr(2)
 355   7        x5ec4 := 0
 356            DO
 357   8          listch(plineb[x5ec4])
 358   9          IF plineb[x5ec4] = CR THEN EXIT FI
 359  10          x5ec4 += 1
 360            OD
 361  11        x5ec4 := 0
 362            DO
 363  12          listch(x5ec5[x5ec4])
 364  13          x5ec4 += 1
 365  14          IF x5ec4 = 42 THEN EXIT FI
 366            OD
 367  15        listcol := 0
 368  16        oputmod
 369  17        oputsyms
 370  18        locntr := 0
 371  19        savlocntr := 0
 372  20        addrmode := 'R'
 373  21        x5ec2 := TRUE
 374  22        translate
 375  23        flushlfile
 376  24      END pass2
 377        
 378          outputerrpc PROCEDURE (code BYTE, line WORD)
 379          LOCAL
 380            i BYTE
 381            f BYTE
 382          ENTRY
 383   1        IF listflag = 0 THEN
 384   2          listflag := TRUE
 385   3          f := TRUE
 386            ELSE
 387   4          f := 0
 388            FI
 389   5        ERRCNT += 1
 390   6        IF readiline = 0 THEN listline(%FFFF) FI
 391   8        IF print = 0 ORIF f = TRUE THEN
 392   9          i := 0
 393              DO
 394  10            IF i >= lastline THEN EXIT FI
 395  11            putch(2, plineb[i])
 396  12            IF f = TRUE THEN listch(plineb[i]) FI
 397  14            i += 1
 398              OD
 399            FI
 400  15        i := 0
 401            DO
 402  16          listch(x5ef7[i])
 403  17          IF print = 0 THEN putch(2, x5ef7[i]) FI
 404  19          i += 1
 405  20          IF i = 24 THEN EXIT FI
 406            OD
 407  21        listdecword(WORD code, TRUE)
 408  22        IF code = TRUE ORIF pcprnt <> 0 THEN
 409  23          listch('/')
 410  24          listword(line)
 411            FI
 412  25        IF print = 0 THEN
 413  26          putdec(2, INTEGER code)
 414  27          IF code = TRUE ORIF pcprnt <> 0 THEN
 415  28            putch(2, '/')
 416  29            puthex(2, line)
 417              FI
 418  30          putch(2, CR)
 419            FI
 420  31        listcr(1)
 421  32        IF f = TRUE THEN listflag := 0 FI
 422  34        errflg := 0
 423  35      END outputerrpc
 424        END pass2
