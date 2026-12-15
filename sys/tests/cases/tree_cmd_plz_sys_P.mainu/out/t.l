plzsys 0.00                              
   1        ! P.mainu.p: /usr/bin/plzsys 0x59a2..0x6372 (PLZ/SYS), its data 0x760c..0x7818: the main program: the options, the
   2          files, the end !
   3        
   4        mainu MODULE
   5        
   6        CONSTANT
   7          U80 := 0
   8          U8000S := 1
   9          U8000NS := 2
  10        
  11        TYPE
  12          PB ^BYTE
  13          LINE ARRAY [137 BYTE]
  14          PLINE ^LINE
  15        
  16        EXTERNAL
  17          finish PROCEDURE
  18          empty1 PROCEDURE
  19          empty2 PROCEDURE
  20          empty3 PROCEDURE
  21          copy PROCEDURE (PB PB WORD)
  22          quit PROCEDURE
  23          hashstat PROCEDURE (BYTE)
  24          numtext PROCEDURE (WORD PB BYTE BYTE) RETURNS (PB BYTE)
  25          chkio PROCEDURE (BYTE)
  26          opentmp PROCEDURE (PB)
  27          deltmp PROCEDURE
  28          put PROCEDURE (BYTE PB WORD)
  29          nextch PROCEDURE
  30          inittypes PROCEDURE
  31          pctfull PROCEDURE RETURNS (BYTE)
  32          subptr PROCEDURE (PB PB) RETURNS (WORD)
  33          PUTSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  34          OPEN PROCEDURE (BYTE PB BYTE) RETURNS (BYTE)
  35          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  36          DELETE PROCEDURE (BYTE PB) RETURNS (BYTE)
  37          CLOSE PROCEDURE (BYTE) RETURNS (BYTE)
  38          TRUNC PROCEDURE (BYTE) RETURNS (BYTE)
  39          Exit PROCEDURE (WORD)
  40          compmod PROCEDURE
  41          nerrors WORD
  42          nwarnings WORD
  43          target PB
  44          targetlen WORD
  45          machine BYTE
  46          evenalign BYTE
  47          bytelow BYTE
  48          noext BYTE
  49          debug BYTE
  50          debugcon BYTE
  51          tracing BYTE
  52          dumping BYTE
  53          lumsg BYTE
  54          lusrc BYTE
  55          lulst BYTE
  56          luz BYTE
  57          luerr BYTE
  58          line PLINE
  59          linetarg PB
  60          linename PB
  61          linelen WORD
  62          erropt BYTE
  63          codebuf ARRAY [1000 BYTE]
  64          lutrace BYTE
  65          versionp PB
  66          datasize WORD
  67        
  68        INTERNAL
  69          sccsid ARRAY [* BYTE] := '@[$]P.mainu.p%T1.1 11/05/81 10:42:40 - 87wega3.2c.%00'
  70          listopt BYTE  ! -l !
  71          verbose BYTE  ! -v !
  72        
  73        GLOBAL
  74          iorc BYTE
  75          iocnt WORD
  76        
  77        INTERNAL
  78          errname ARRAY [64 BYTE]
  79        
  80        GLOBAL
  81          codesize WORD
  82        
  83        INTERNAL
  84          statopt BYTE  ! -s !
  85          argptr PB
  86          pnam1 PB := #codebuf[0]
  87          zname PB := #codebuf[0]  ! the name of the Z code file: -o, else the source with .z !
  88          pnam2 PB := #codebuf[0]
  89          srcname PB := #codebuf[0]
  90          nameend PB  ! the p of .p at the end of the name !
  91          txend ARRAY [114 BYTE] := [%65 %6E %64 %20 %6F %66 %20 %63 %6F %6D %70 %69 %6C %61 %74 %69 %6F %6E %3A %20 %20 %20
  92              %30 %20 %65 %72 %72 %6F %72 %28 %73 %29 %20 %20 %20 %20 %20 %20 %30 %20 %77 %61 %72 %6E %69 %6E %67 %28 %73 %29
  93              %0D %20 %20 %20 %20 %30 %20 %64 %61 %74 %61 %20 %62 %79 %74 %65 %73 %20 %20 %20 %20 %20 %20 %30 %20 %7A %2D %63
  94              %6F %64 %65 %20 %62 %79 %74 %65 %73 %20 %20 %20 %20 %73 %79 %6D %62 %6F %6C %20 %74 %61 %62 %6C %65 %20 %20 %30
  95              %25 %20 %66 %75 %6C %6C %0D 0]
  96          txdata PB := #txend[%33]  ! the places of the numbers in txend !
  97          txcode PB := #txend[%45]
  98          txnerr PB := #txend[%13]
  99          txnwarn PB := #txend[%23]
 100          txfull PB := #txend[%67]
 101          txoption ARRAY [* BYTE] := 'plzsys: illegal option: '
 102          txnofile ARRAY [* BYTE] := 'plzsys: file not found: '
 103          txnoname ARRAY [* BYTE] := 'plzsys: no file name%R'
 104          txabort ARRAY [* BYTE] := 'plzsys: abort%R'
 105          txu8000 ARRAY [* BYTE] := 'U8000'
 106          txsm4 ARRAY [* BYTE] := '-SM-4'
 107          txnull ARRAY [* BYTE] := '/dev/null '
 108          crbyte BYTE := %0D
 109        
 110        INTERNAL
 111        
 112          ! Closes the files; deletes the temporary file and, without errors, the error file; with errors the Z code file is
 113            emptied. !
 114          closeall PROCEDURE
 115          ENTRY
 116   1        iorc := CLOSE(lusrc)
 117   2        iorc := CLOSE(lulst)
 118   3        IF nerrors <> 0 ANDIF dumping = 0 ANDIF tracing = 0 THEN
 119   4          iorc := SEEK(luz, 0, 0, 0)
 120   5          iorc := TRUNC(luz)
 121            FI
 122   6        iorc := CLOSE(luz)
 123   7        deltmp
 124   8        IF tracing = 1 THEN iorc := CLOSE(lutrace) FI
 125  10        IF erropt = 1 THEN
 126  11          IF nerrors + nwarnings > 0 THEN
 127  12            iorc := CLOSE(luerr)
 128              ELSE
 129  13            iorc := DELETE(luerr, #errname[0])
 130  14            iorc := CLOSE(luerr)
 131              FI
 132            FI
 133  15        empty2
 134  16      END closeall
 135        
 136        GLOBAL
 137        
 138          ! Ends the compilation with a message. !
 139          giveup PROCEDURE
 140          LOCAL
 141            rc BYTE
 142            n WORD
 143          ENTRY
 144   1        nerrors += 1
 145   2        closeall
 146   3        n, rc := PUTSEQ(lumsg, #txabort[0], %0E)
 147   4        quit
 148   5      END giveup
 149        
 150        INTERNAL
 151        
 152          upper PROCEDURE (c BYTE) RETURNS (r BYTE)
 153          ENTRY
 154   1        IF c >= %61 ANDIF c <= %7A THEN
 155   2          r := c + %E0
 156            ELSE
 157   3          r := c
 158            FI
 159   4      END upper
 160        
 161          ! The number of equal characters (p without regard to case), at most n. !
 162          match PROCEDURE (p PB, q PB, n BYTE) RETURNS (i BYTE)
 163          ENTRY
 164   1        i := 0
 165            DO
 166   2          IF i >= n ORIF upper(p^) <> q^ THEN EXIT FI
 167   3          p := INC p
 168   4          q := INC q
 169   5          i += 1
 170            OD
 171   6      END match
 172        
 173          ! -o: the name of the Z code file. !
 174          outoption PROCEDURE RETURNS (ok BYTE)
 175          ENTRY
 176   1        ok := 1
 177   2        zname := argptr
 178            DO
 179   3          IF argptr^
 180              CASE %20 9 %0D THEN
 181   4            EXIT
 182              FI
 183   5          argptr := INC argptr
 184            OD
 185   6        argptr := DEC argptr
 186   7      END outoption
 187        
 188          ! The name of the error file is kept for its deletion. !
 189          keepname PROCEDURE (p PB)
 190          LOCAL
 191            q PB
 192          ENTRY
 193   1        q := #errname[0]
 194            DO
 195   2          q^ := p^
 196   3          IF q^
 197              CASE %20 9 %0D THEN
 198   4            EXIT
 199              FI
 200   5          p := INC p
 201   6          q := INC q
 202            OD
 203   7      END keepname
 204        
 205          ! -t: the target machine: U80, U8000S, U8000NS, or a word that ends in -SM-4 (as U8000NS with the byte at the lower
 206            address). !
 207          targetopt PROCEDURE RETURNS (ok BYTE)
 208          LOCAL
 209            n BYTE
 210          ENTRY
 211   1        ok := 1
 212   2        target := argptr
 213   3        n := match(target, #txu8000[0], 5)
 214   4        IF n = 3 THEN
 215   5          machine := U80
 216   6          evenalign := 1
 217   7          argptr := INC INC argptr
 218   8          bytelow := 1
 219   9          targetlen := subptr(INC argptr, target)
 220  10          noext := %FF
 221            ELSE
 222  11          IF n = 5 THEN
 223  12            argptr := INC INC INC INC INC argptr
 224  13            IF argptr^ AND %DF
 225                CASE %53 THEN
 226  14              machine := U8000S
 227  15              evenalign := 2
 228  16              bytelow := 0
 229  17              noext := 0
 230  18              targetlen := subptr(INC argptr, target)
 231  19              RETURN
 232                CASE %4E THEN
 233  20              argptr := INC argptr
 234  21              IF argptr^ AND %DF = %53 THEN
 235  22                machine := U8000NS
 236  23                evenalign := 2
 237  24                bytelow := 0
 238  25                noext := 0
 239  26                targetlen := subptr(INC argptr, target)
 240  27                RETURN
 241                  FI
 242                FI
 243              FI
 244  28          n := match(target, #txsm4[0], 5)
 245  29          IF n = 5 THEN
 246  30            argptr := INC INC INC INC argptr
 247  31            machine := U8000NS
 248  32            evenalign := 2
 249  33            bytelow := 1
 250  34            noext := 0
 251  35            targetlen := subptr(INC argptr, target)
 252              ELSE
 253  36            ok := 0
 254              FI
 255            FI
 256  37      END targetopt
 257        
 258          ! The name of the source (.p or .P is added) and its opening. !
 259          source PROCEDURE
 260          LOCAL
 261            p PB
 262            n WORD
 263            c BYTE
 264            addp BYTE
 265          ENTRY
 266   1        empty3
 267            DO
 268   2          IF argptr^
 269              CASE %0D %3B THEN
 270   3            put(lumsg, #txnoname[0], %15)
 271   4            giveup
 272              CASE %20 9 THEN
 273   5            argptr := INC argptr
 274              ELSE
 275   6            EXIT
 276              FI
 277            OD
 278   6        p := #codebuf[0]
 279   7        n := 0
 280   8        c := argptr^
 281            DO
 282   9          IF argptr^
 283              CASE %20 %0D 9 %3B THEN
 284  10            EXIT
 285              FI
 286  11          p^ := argptr^
 287  12          p := INC p
 288  13          argptr := INC argptr
 289  14          n += 1
 290            OD
 291  15        argptr := DEC argptr
 292  16        p^ := %0D
 293  17        n += 1
 294  18        p := DEC p
 295  19        addp := 1
 296  20        IF p^
 297            CASE %50 %70 THEN
 298  21          p := DEC p
 299  22          IF p^ = %2E THEN addp := 0 FI
 300  24          p := INC p
 301            FI
 302  25        IF addp = 1 THEN
 303  26          p := INC p
 304  27          p^ := %2E
 305  28          p := INC p
 306  29          p^ := c AND %20 OR %50
 307  30          p := INC p
 308  31          p^ := %0D
 309  32          p := DEC p
 310  33          n += 2
 311            FI
 312  34        nameend := p
 313  35        empty1
 314  36        iorc := OPEN(lusrc, #codebuf[0], 0)
 315  37        IF iorc = %C7 THEN
 316  38          put(lumsg, #txnofile[0], %18)
 317  39          put(lumsg, #codebuf[0], n)
 318  40          giveup
 319            FI
 320  41        chkio(lusrc)
 321  42      END source
 322        
 323          ! Opens the listing, the Z code file, the error file, the temporary file: the name of the source with l, z, e in
 324            place of p. !
 325          openfiles PROCEDURE
 326          LOCAL
 327            p PB
 328          ENTRY
 329   1        p := nameend
 330   2        p^ -= %50 - %4C
 331   3        empty1
 332   4        IF listopt = 1 THEN
 333   5          iorc := OPEN(lulst, srcname, 1)
 334            ELSE
 335   6          iorc := OPEN(lulst, #txnull[0], 1)
 336            FI
 337   7        chkio(lulst)
 338   8        p^ += %5A - %4C
 339   9        empty1
 340  10        iorc := OPEN(luz, zname, 1)
 341  11        chkio(luz)
 342  12        IF erropt = 1 THEN
 343  13          p^ += %45 - %5A
 344  14          empty1
 345  15          iorc := OPEN(luerr, srcname, 1)
 346  16          keepname(srcname)
 347  17          chkio(luerr)
 348            FI
 349  18        IF tracing = 1 THEN
 350  19          p^ := %58
 351  20          lutrace := 9
 352  21          empty1
 353  22          iorc := OPEN(lutrace, srcname, 1)
 354  23          chkio(lutrace)
 355            FI
 356  24        srcname^ := %3B
 357  25        opentmp(srcname)
 358  26      END openfiles
 359        
 360          ! The command line up to the name of the source. !
 361          options PROCEDURE
 362          LOCAL
 363            u1 BYTE
 364            skip BYTE
 365            c BYTE
 366            ok PB
 367            p WORD
 368          ENTRY
 369   1        empty3
 370   2        verbose := 0
 371   3        statopt := 0
 372   4        tracing := 0
 373   5        erropt := 0
 374   6        verbose := 0
 375   7        listopt := 0
 376   8        c := 1
 377            DO
 378   9          IF argptr^
 379              CASE %0D %3B THEN
 380  10            openfiles
 381  11            RETURN
 382              CASE %20 9 THEN
 383              ELSE
 384  12            ok := argptr
 385  13            IF argptr^ <> %2D THEN
 386  14              source
 387                ELSE
 388  15              argptr := INC argptr
 389  16              skip := argptr^ AND %DF
 390  17              IF skip
 391                  CASE %4F %54 THEN
 392  18                argptr := INC argptr
 393  19                IF argptr^
 394                    CASE %20 9 THEN
 395  20                  argptr := INC argptr
 396                    ELSE
 397  21                  EXIT
 398                    FI
 399                    DO
 400  22                  IF argptr^
 401                      CASE %20 9 THEN
 402  23                    argptr := INC argptr
 403                      ELSE
 404  24                    EXIT
 405                      FI
 406                    OD
 407  24                IF skip
 408                    CASE %54 THEN
 409  25                  c := targetopt
 410                    CASE %4F THEN
 411  26                  c := outoption
 412                    FI
 413  27                IF c = 0 THEN EXIT FI
 414                  CASE %4C THEN
 415  28                listopt := 1
 416                  CASE %45 THEN
 417  29                erropt := 1
 418                  CASE %56 THEN
 419  30                verbose := 1
 420                  CASE %58 THEN
 421  31                tracing := 1
 422                  CASE %53 THEN
 423  32                statopt := 1
 424                  CASE %4E THEN
 425  33                argptr := INC argptr
 426  34                IF argptr^ AND %DF
 427                    CASE %43 THEN
 428  35                  debugcon := 0
 429                    CASE %44 THEN
 430  36                  debugcon := 0
 431  37                  debug := 0
 432                    ELSE
 433  38                  argptr := DEC argptr
 434  39                  EXIT
 435                    FI
 436                  ELSE
 437  40                EXIT
 438                  FI
 439                FI
 440              FI
 441  41          argptr := INC argptr
 442            OD
 443  42        put(lumsg, #txoption[0], %18)
 444  43        p := subptr(INC argptr, ok)
 445  44        put(lumsg, ok, p)
 446  45        put(lumsg, #crbyte, 1)
 447  46        giveup
 448  47      END options
 449        
 450        GLOBAL
 451        
 452          ! The whole compilation, the last line with the numbers, the status. !
 453          compile PROCEDURE (args PB)
 454          LOCAL
 455            p PB
 456            n BYTE
 457          ENTRY
 458   1        empty3
 459   2        empty1
 460   3        argptr := args
 461   4        options
 462   5        IF verbose = 1 THEN
 463   6          copy(versionp, linename, 4)
 464   7          copy(target, linetarg, targetlen)
 465   8          put(lumsg, PB line, linelen)
 466            FI
 467   9        IF erropt = 1 THEN put(luerr, PB line, linelen) FI
 468  11        nextch
 469  12        inittypes
 470  13        compmod
 471  14        IF nerrors = 0 ORIF dumping = 1 ORIF tracing = 1 THEN
 472  15          finish
 473  16          p, n := numtext(datasize, txdata, %0A, 5)
 474  17          p, n := numtext(codesize, txcode, %0A, 5)
 475            FI
 476  18        p, n := numtext(nerrors, txnerr, %0A, 4)
 477  19        p, n := numtext(nwarnings, txnwarn, %0A, 4)
 478  20        p, n := numtext(WORD pctfull, txfull, %0A, 3)
 479  21        IF verbose = 1 THEN
 480  22          put(lumsg, #txend[0], %71)
 481  23          put(lulst, #txend[0], %71)
 482            FI
 483  24        IF erropt = 1 ANDIF nerrors + nwarnings > 0 THEN put(luerr, #txend[0], %71) FI
 484  26        IF statopt = 1 THEN
 485  27          hashstat(lulst)
 486  28          hashstat(lumsg)
 487            FI
 488  29        closeall
 489  30        IF nerrors <> 0 THEN
 490  31          Exit(1)
 491            ELSE
 492  32          Exit(0)
 493            FI
 494  33      END compile
 495        
 496        END mainu
