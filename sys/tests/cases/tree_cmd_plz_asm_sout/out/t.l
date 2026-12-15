plzsys 0.00                              
   1        ! sout.p: /lib/as2 0x5efa..0x7718 (PLZ/SYS), module sout of the overlay of pass 2 of as2 (u8as: e.sout), with its data
   2          0x63de..0x65ea: the output in a.out: the object buffer (unit 6) and the relocation buffer (unit 8), the relocation
   3          records, the positions in the object file (SEEK), the symbol table (entries of 14 bytes), the segment table and the
   4          header (E607 segmented, E711 not), the relocation file copied behind the code; the files of pass 2 opened
   5          (inip2f). !
   6        
   7        sout MODULE
   8        
   9        CONSTANT
  10          TRUE := %FF
  11          FALSE := 0
  12          UNIX := 1
  13          HILO := 1
  14          OUTKIND := 1
  15        
  16        TYPE
  17          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  18          PSYM ^SYM
  19          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  20          LW ARRAY [2 WORD]
  21          PLW ^LW
  22          PB ^BYTE
  23          NREC RECORD [w0 w2 WORD b4 b5 BYTE]
  24          NR RECORD [h ARRAY [8 BYTE] name ARRAY [1 BYTE]]
  25          PNR ^NR
  26          PNREC ^NREC
  27          SEG RECORD [b0 b1 b2 b3 BYTE w4 w6 w8 wa wc we WORD]
  28          PSEG ^SEG
  29          HDR ARRAY [12 WORD]
  30          PHDR ^HDR
  31        
  32        EXTERNAL
  33          ladd PROCEDURE (PLW PLW PLW)
  34          fixsecsize PROCEDURE (WORD) RETURNS (WORD)
  35          fatal PROCEDURE (BYTE)
  36          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  37          get PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  38          ofilerr PROCEDURE (BYTE)
  39          findsym2 PROCEDURE (WORD) RETURNS (PSYM)
  40          getifilebyte PROCEDURE RETURNS (BYTE)
  41          writefile PROCEDURE (BYTE ^BYTE WORD)
  42          readfile PROCEDURE (BYTE ^BYTE WORD)
  43          hashtab ARRAY [2039 WORD]
  44          wtab ARRAY [2 WORD]
  45          iolun BYTE
  46          ioerrn BYTE
  47          obj BYTE
  48          nextsect BYTE
  49          sectab ARRAY [15 SECT]
  50          segmode BYTE
  51          uoption BYTE
  52          objbuffer ARRAY [128 BYTE]
  53          currentsection BYTE
  54          objcount WORD
  55          fopen PROCEDURE (BYTE ^BYTE WORD)
  56          lstfnb ARRAY [71 BYTE]
  57          objfnb ARRAY [73 BYTE]
  58          relfnb ARRAY [71 BYTE]
  59          ifilebuf ARRAY [256 BYTE]
  60          ifileflg BYTE
  61          mlist BYTE
  62        
  63        GLOBAL
  64          barrptr PNR
  65          bssoffset WORD
  66          bssiz LW
  67          codeoffset WORD
  68          codesiz LW
  69          dataoffset WORD
  70          datasiz LW
  71          header PHDR
  72          hiword WORD
  73          imsiz LW
  74          limit WORD
  75          loword WORD
  76          offset WORD
  77          orepcnt BYTE
  78          osegtptr PSEG
  79          osymbyteptr PB
  80          osymbyts BYTE
  81          osymcnt WORD
  82          osymptr PNREC
  83          osymsize BYTE
  84          x640d BYTE
  85          rel BYTE := TRUE
  86          relbuffer ARRAY [128 BYTE]
  87          relcount WORD
  88          relsiz LW
  89          relword WORD
  90          seek_bytes LW
  91          x649c WORD
  92          symbyteptr PB
  93          symptr1 PSYM
  94          symnamsize BYTE
  95          tempb BYTE
  96          templ LW
  97          tempw WORD
  98        
  99        GLOBAL
 100          rputbyte PROCEDURE (c BYTE)
 101          ENTRY
 102   1        IF rel = TRUE THEN
 103   2          relbuffer[relcount] := c
 104   3          relcount += 1
 105   4          IF relcount = %80 THEN
 106   5            writefile(8, #relbuffer[0], %80)
 107   6            relcount := 0
 108              FI
 109            FI
 110   7      END rputbyte
 111        
 112          rputword PROCEDURE (w WORD)
 113          ENTRY
 114   1        rputbyte(BYTE (w / 256))
 115   2        rputbyte(BYTE w)
 116   3      END rputword
 117        
 118          objchk PROCEDURE (n BYTE) RETURNS (r WORD)
 119          ENTRY
 120   1        IF WORD n + objcount > %80 THEN
 121   2          writefile(6, #objbuffer[0], objcount)
 122   3          objcount := 0
 123            FI
 124   4        r := objcount
 125   5        objcount += WORD n
 126   6      END objchk
 127        
 128          oputbyte PROCEDURE (c BYTE)
 129          ENTRY
 130   1        IF obj = TRUE THEN
 131   2          IF sectab[currentsection].e <> 2 THEN
 132   3            objbuffer[objchk(1)] := c
 133   4            IF sectab[currentsection].c AND 1 = 0 THEN rputword(relword) FI
 134   6            sectab[currentsection].c += 1
 135              ELSE
 136   7            ofilerr(%54)
 137              FI
 138            FI
 139   8      END oputbyte
 140        
 141          oputword PROCEDURE (w WORD)
 142          ENTRY
 143   1        oputbyte(BYTE (w / 256))
 144   2        oputbyte(BYTE w)
 145   3      END oputword
 146        
 147          arelocate PROCEDURE
 148          ENTRY
 149   1        relword := 0
 150   2      END arelocate
 151        
 152          relocate PROCEDURE (s BYTE) RETURNS (r WORD)
 153          ENTRY
 154   1        IF segmode = TRUE THEN
 155   2          relword := WORD s * 256 AND %FF00 OR 1
 156            ELSE
 157   3          relword := 0
 158            FI
 159   4        IF sectab[s].e
 160   5        CASE 0 THEN relword := relword OR 2
 161   6        CASE 1 THEN relword := relword OR 4
 162   7        CASE 2 THEN relword := relword OR 6
 163            FI
 164   8        r := sectab[s].b
 165   9      END relocate
 166        
 167          oputldbyte PROCEDURE (op BYTE, s BYTE, c BYTE)
 168          ENTRY
 169   1        IF op
 170   2        CASE %32 THEN arelocate
 171   3        CASE %33 THEN ofilerr(%0A)
 172            ELSE
 173   4          ofilerr(1)
 174            FI
 175            DO
 176   5          oputbyte(c)
 177   6          IF orepcnt = 0 THEN EXIT FI
 178   7          orepcnt -= 1
 179            OD
 180   8      END oputldbyte
 181        
 182          oputldword PROCEDURE (op BYTE, s BYTE, w WORD)
 183          ENTRY
 184   1        IF op
 185   2        CASE %34 THEN arelocate
 186            CASE %35 THEN
 187   3          offset := relocate(s)
 188   4          w += offset
 189            ELSE
 190   5          ofilerr(3)
 191            FI
 192            DO
 193   6          oputword(w)
 194   7          IF orepcnt = 0 THEN EXIT FI
 195   8          orepcnt -= 1
 196            OD
 197   9      END oputldword
 198        
 199          oputexref PROCEDURE (op BYTE, hi WORD, lo WORD)
 200          ENTRY
 201   1        IF lo > %0FFF THEN
 202   2          ofilerr(%E3)
 203   3          lo := lo AND %0FFF
 204            FI
 205   4        lo := lo * 16
 206            DO
 207   5          IF segmode = TRUE THEN
 208   6            IF op
 209                CASE %23 THEN
 210   7              relword := lo OR 9
 211   8              oputword(%8000)
 212   9              relword := lo OR 8
 213  10              oputword(hi)
 214                CASE %A3 %E3 %B3 THEN
 215  11              relword := lo OR %0A
 216  12              IF hi > %FF THEN
 217  13                ofilerr(%E2)
 218  14                hi := hi AND %FF
 219                  FI
 220  15              oputword(hi OR 0)
 221                CASE %63 THEN
 222  16              relword := lo OR 9
 223  17              oputword(%8000)
 224                CASE %33 THEN
 225  18              relword := lo OR 8
 226  19              oputword(hi)
 227                ELSE
 228  20              ofilerr(%0F)
 229                FI
 230              ELSE
 231  21            IF op = %23 THEN
 232  22              relword := lo OR 8
 233  23              oputword(hi)
 234                ELSE
 235  24              ofilerr(5)
 236                FI
 237              FI
 238  25          IF orepcnt = 0 THEN EXIT FI
 239  26          orepcnt -= 1
 240            OD
 241  27      END oputexref
 242        
 243          oputldlong PROCEDURE (op BYTE, s BYTE, a WORD, b WORD)
 244          ENTRY
 245            DO
 246   1          arelocate
 247   2          IF op
 248              CASE %36 THEN
 249   3            oputword(a)
 250   4            arelocate
 251   5            oputword(b)
 252              CASE %37 THEN
 253   6            oputword(a)
 254   7            oputldword(%35, s, b)
 255              CASE %23 THEN
 256   8            oputword(0)
 257   9            oputexref(%23, a, b)
 258              ELSE
 259  10            ofilerr(2)
 260              FI
 261  11          IF orepcnt = 0 THEN EXIT FI
 262  12          orepcnt -= 1
 263            OD
 264  13      END oputldlong
 265        
 266          oputsaddr PROCEDURE (k BYTE, s BYTE, v WORD)
 267          ENTRY
 268   1        IF k AND 1 <> 0 THEN arelocate ELSE tempw := relocate(s) FI
 269   4        x649c := WORD s * 256 OR %8000
 270            DO
 271   5          IF k
 272              CASE 0 1 THEN
 273   6            relword := relword OR %11
 274   7            oputword(x649c)
 275   8            relword := relword AND %FFEF OR 1
 276   9            oputword(v)
 277              CASE 2 3 THEN
 278  10            relword := relword OR %11
 279  11            oputword(x649c)
 280              CASE 4 5 THEN
 281  12            relword := relword OR 1
 282  13            oputword(v)
 283              CASE 6 8 %0A 7 9 %0B THEN
 284  14            relword := relword OR %21
 285  15            oputword(WORD s * 256 OR v AND %FF)
 286              ELSE
 287  16            ofilerr(%0D)
 288              FI
 289  17          IF orepcnt = 0 THEN EXIT FI
 290  18          orepcnt -= 1
 291            OD
 292  19      END oputsaddr
 293        
 294          oputrep PROCEDURE (n BYTE)
 295          ENTRY
 296   1        orepcnt := n - 1
 297   2      END oputrep
 298        
 299          ocalcoffset PROCEDURE (v WORD)
 300          ENTRY
 301   1        templ[0] := 0
 302   2        seek_bytes[0] := 0
 303   3        seek_bytes[1] := 0
 304   4        IF segmode = TRUE THEN
 305   5          tempb := 0
 306              DO
 307   6            IF tempb = currentsection THEN EXIT FI
 308   7            IF sectab[tempb].e <> 2 THEN
 309   8              templ[1] := sectab[tempb].f
 310   9              ladd(#templ, #seek_bytes, #seek_bytes)
 311                FI
 312  10            tempb += 1
 313              OD
 314            ELSE
 315  11          IF sectab[currentsection].e = 1 THEN
 316  12            seek_bytes[0] := codesiz[0]
 317  13            seek_bytes[1] := codesiz[1]
 318              FI
 319  14          templ[1] := sectab[currentsection].b
 320  15          ladd(#templ, #seek_bytes, #seek_bytes)
 321            FI
 322  16        templ[1] := v
 323  17        ladd(#templ, #seek_bytes, #seek_bytes)
 324  18      END ocalcoffset
 325        
 326          oseekchk PROCEDURE (RCODE BYTE)
 327          ENTRY
 328   1        IF RCODE <> %80 THEN
 329   2          iolun := 6
 330   3          ioerrn := tempb
 331   4          fatal(4)
 332            FI
 333   5      END oseekchk
 334        
 335          oseek PROCEDURE (k BYTE, v WORD)
 336          ENTRY
 337   1        writefile(6, #objbuffer[0], objcount)
 338   2        seek_bytes[0] := 0
 339   3        IF k
 340   4        CASE 0 THEN seek_bytes[1] := 0
 341   5        CASE 1 THEN seek_bytes[1] := %18
 342            CASE 2 4 3 THEN
 343   6          seek_bytes[0] := imsiz[0]
 344   7          seek_bytes[1] := imsiz[1]
 345   8          IF k
 346   9          CASE 2 THEN ocalcoffset(v)
 347  10          CASE 3 THEN ladd(#seek_bytes, #seek_bytes, #seek_bytes)
 348              FI
 349  11          IF segmode = TRUE THEN
 350  12            templ[1] := WORD (16 * nextsect + %18)
 351              ELSE
 352  13            templ[1] := %18 + SIZEOF SEG
 353              FI
 354  14          ladd(#templ, #seek_bytes, #seek_bytes)
 355            ELSE
 356  15          ofilerr(7)
 357            FI
 358  16        tempb := SEEK(6, seek_bytes[0], seek_bytes[1], 0)
 359  17        oseekchk(tempb)
 360  18        readfile(6, #objbuffer[0], %80)
 361  19        objcount := 0
 362  20        tempb := SEEK(6, seek_bytes[0], seek_bytes[1], 0)
 363  21        oseekchk(tempb)
 364  22      END oseek
 365        
 366          rseekchk PROCEDURE (RCODE BYTE)
 367          ENTRY
 368   1        IF RCODE <> %80 THEN
 369   2          iolun := 8
 370   3          ioerrn := tempb
 371   4          fatal(4)
 372            FI
 373   5      END rseekchk
 374        
 375          rseek PROCEDURE (k BYTE, v WORD)
 376          ENTRY
 377   1        writefile(8, #relbuffer[0], relcount)
 378   2        IF k
 379            CASE 5 THEN
 380   3          seek_bytes[0] := 0
 381   4          seek_bytes[1] := 0
 382            CASE 2 THEN
 383   5          ocalcoffset(v)
 384   6          IF seek_bytes[1] AND 1 <> 0 THEN
 385   7            templ[1] := 1
 386   8            templ[0] := 0
 387   9            ladd(#templ, #seek_bytes, #seek_bytes)
 388              FI
 389            CASE 6 THEN
 390  10          seek_bytes[0] := imsiz[0]
 391  11          seek_bytes[1] := imsiz[1]
 392            ELSE
 393  12          ofilerr(%0C)
 394            FI
 395  13        tempb := SEEK(8, seek_bytes[0], seek_bytes[1], 0)
 396  14        rseekchk(tempb)
 397  15        IF k
 398            CASE 5 2 THEN
 399  16          readfile(8, #relbuffer[0], %80)
 400  17          tempb := SEEK(8, seek_bytes[0], seek_bytes[1], 0)
 401  18          rseekchk(tempb)
 402            FI
 403  19        relcount := 0
 404  20      END rseek
 405        
 406          oputbegsec PROCEDURE (s BYTE)
 407          ENTRY
 408   1        currentsection := s
 409   2      END oputbegsec
 410        
 411          oputlocnt PROCEDURE (k BYTE, v WORD)
 412          ENTRY
 413   1        IF k
 414   2        CASE %11 THEN ofilerr(8)
 415            CASE %10 THEN
 416            ELSE
 417   3          ofilerr(4)
 418            FI
 419   4        IF sectab[currentsection].e <> 2 THEN
 420   5          rseek(2, v)
 421   6          oseek(2, v)
 422            FI
 423   7        sectab[currentsection].c := v
 424   8      END oputlocnt
 425        
 426          oputmess PROCEDURE
 427          ENTRY
 428   1        tempb := getifilebyte
 429            DO
 430   2          tempw := WORD getifilebyte
 431   3          tempb -= 1
 432   4          IF tempb = 0 THEN EXIT FI
 433            OD
 434   5      END oputmess
 435        
 436          assigntype PROCEDURE (k BYTE) RETURNS (r BYTE)
 437          ENTRY
 438   1        r := 0
 439   2        IF segmode = TRUE ANDIF k <> 4 THEN r := r OR %40 FI
 440   4        IF k
 441   5        CASE 4 THEN r := r OR %1E
 442   6        CASE 7 THEN r := r OR %20
 443   7        CASE 6 THEN r := r OR 1 OR %20
 444            CASE 5 %0E THEN
 445   8          IF k = 5 THEN r := r OR %20 FI
 446  10          IF sectab[symptr1^.vhi].e
 447  11          CASE 0 THEN r := r OR 2
 448  12          CASE 1 THEN r := r OR 3
 449  13          CASE 2 THEN r := r OR 4
 450              FI
 451            ELSE
 452  14          ofilerr(8)
 453            FI
 454  15      END assigntype
 455        
 456          revword PROCEDURE (w WORD) RETURNS (r WORD)
 457          ENTRY
 458   1        IF HILO = 1 THEN
 459   2          r := w
 460            ELSE
 461   3          r := w / 256 + w * 256
 462            FI
 463   4      END revword
 464        
 465          oputsym PROCEDURE (k BYTE, s BYTE, n WORD) RETURNS (RET_BYTE WORD)
 466          ENTRY
 467   1        osymptr := PNREC (#objbuffer[objchk(14)])
 468   2        symptr1 := findsym2(n)
 469   3        symnamsize := symptr1^.len AND %7F
 470   4        barrptr := PNR symptr1
 471   5        symbyteptr := #barrptr^.name[0]
 472   6        hiword := 0
 473   7        osymptr^.b5 := 0
 474   8        IF segmode = TRUE THEN
 475   9          IF k
 476              CASE 4 THEN
 477  10            osymptr^.b5 := s
 478  11            hiword := WORD s * 256
 479  12            loword := sectab[s].b
 480              CASE 5 6 7 %0E THEN
 481  13            IF symptr1^.kind
 482  14            CASE %71 %6F %6E THEN symptr1 := findsym2(symptr1^.vlo)
 483                FI
 484  15            IF k <> 7 THEN
 485  16              osymptr^.b5 := BYTE symptr1^.vhi
 486  17              hiword := symptr1^.vhi * 256
 487                FI
 488  18            loword := symptr1^.vlo
 489              ELSE
 490  19            ofilerr(9)
 491              FI
 492            ELSE
 493  20          IF k
 494  21          CASE 4 THEN loword := sectab[s].b
 495              CASE 5 6 7 %0E THEN
 496  22            IF symptr1^.kind
 497  23            CASE %71 %6F %6E THEN symptr1 := findsym2(symptr1^.vlo)
 498                FI
 499  24            loword := symptr1^.vlo
 500  25            IF k = 5 ORIF k = %0E THEN loword += sectab[symptr1^.vhi].b FI
 501              ELSE
 502  27            ofilerr(9)
 503              FI
 504            FI
 505  28        osymptr^.w0 := revword(hiword)
 506  29        osymptr^.w2 := revword(loword)
 507  30        osymptr^.b4 := assigntype(k)
 508  31        osymbyts := 6
 509  32        osymbyteptr := PB (WORD osymptr + 6)
 510  33        IF symnamsize > 8 THEN
 511  34          symnamsize += 1
 512  35          osymbyts += 1
 513  36          osymbyteptr^ := symnamsize OR %80
 514  37          osymbyteptr := INC osymbyteptr
 515            FI
 516  38        osymsize := symnamsize + 6
 517            DO
 518  39          IF osymbyts MOD 14 = 0 THEN osymbyteptr := PB (#objbuffer[objchk(14)]) FI
 519  41          osymbyteptr^ := symbyteptr^
 520  42          osymbyteptr := INC osymbyteptr
 521  43          symbyteptr := INC symbyteptr
 522  44          osymbyts += 1
 523  45          IF osymbyts = osymsize THEN EXIT FI
 524            OD
 525            DO
 526  46          IF osymbyts MOD 14 = 0 THEN EXIT FI
 527  47          osymbyteptr^ := 0
 528  48          osymbyteptr := INC osymbyteptr
 529  49          osymbyts += 1
 530            OD
 531  50        RET_BYTE := WORD osymbyts / 14
 532  51      END oputsym
 533        
 534          oputosymsiz PROCEDURE
 535          ENTRY
 536   1        oseek(0, %FF)
 537   2        header := PHDR (#objbuffer[objchk(%18)])
 538   3        header^[6] := revword(osymcnt * 14)
 539   4      END oputosymsiz
 540        
 541          scansym PROCEDURE
 542          LOCAL
 543            i WORD
 544            n WORD
 545            t WORD
 546            wp ^WORD
 547            a BYTE
 548          ENTRY
 549   1        i := 0
 550   2        wp := #wtab[0]
 551            DO
 552   3          IF i = %07F7 THEN EXIT FI
 553   4          IF hashtab[i] >= wp^ THEN
 554   5            symptr1 := findsym2(hashtab[i])
 555   6            IF symptr1^.kind
 556                CASE %6E %6B %6F %71 THEN
 557   7              IF symptr1^.len AND %7F <> 0 THEN
 558   8                IF symptr1^.kind
 559                    CASE %6F %71 THEN
 560   9                  t := symptr1^.vlo
 561  10                  symptr1 := findsym2(symptr1^.vlo)
 562  11                CASE %6E THEN t := symptr1^.vlo
 563                    ELSE
 564  12                  t := hashtab[i]
 565                    FI
 566  13                a := symptr1^.attr
 567  14                IF (8 OR %10 OR %80) AND a = 0 THEN
 568  15                  IF uoption <> 0 ANDIF a AND %20 <> 0 THEN
 569  16                    symptr1^.attr := a OR 8
 570  17                    n := oputsym(7, 0, hashtab[i])
 571  18                    symptr1 := findsym2(t)
 572  19                    symptr1^.vlo := osymcnt
 573  20                    osymcnt := osymcnt + n
 574                      FI
 575                    ELSE
 576  21                  IF a AND %80 = 0 THEN
 577  22                    IF a AND %10 <> 0 THEN
 578  23                      IF a AND 1 = 0 THEN
 579  24                        osymcnt += oputsym(5, 0, hashtab[i])
 580                          ELSE
 581  25                        osymcnt += oputsym(6, 0, hashtab[i])
 582                          FI
 583                        ELSE
 584  26                      IF a AND 8 <> 0 THEN
 585  27                        n := oputsym(7, 0, hashtab[i])
 586  28                        symptr1 := findsym2(t)
 587  29                        symptr1^.vlo := osymcnt
 588  30                        osymcnt := osymcnt + n
 589                          FI
 590                        FI
 591                      FI
 592                    FI
 593                  FI
 594                FI
 595              FI
 596  31          i += 1
 597            OD
 598  32      END scansym
 599        
 600          oputsyms PROCEDURE
 601          ENTRY
 602   1        oseek(3, %FF)
 603   2        tempb := 0
 604   3        IF nextsect > 0 THEN
 605              DO
 606   4            IF sectab[tempb].a <> %FFFF THEN osymcnt += oputsym(4, tempb, sectab[tempb].a) FI
 607   6            tempb += 1
 608   7            IF tempb = nextsect THEN EXIT FI
 609              OD
 610            FI
 611   8        scansym
 612   9        oputosymsiz
 613  10      END oputsyms
 614        
 615          oputsegt PROCEDURE
 616          ENTRY
 617   1        tempb := 0
 618            DO
 619   2          IF tempb = nextsect THEN EXIT FI
 620   3          osegtptr := PSEG (#objbuffer[objchk(%10)])
 621   4          osegtptr^.b0 := 0
 622   5          osegtptr^.b1 := 0
 623   6          osegtptr^.b2 := 0
 624   7          osegtptr^.b3 := 0
 625   8          osegtptr^.w4 := 0
 626   9          osegtptr^.w6 := 0
 627  10          osegtptr^.w8 := 0
 628  11          osegtptr^.wa := 0
 629  12          osegtptr^.wc := 0
 630  13          osegtptr^.we := 0
 631  14          IF segmode = TRUE THEN
 632  15            osegtptr^.b0 := tempb
 633  16            IF sectab[tempb].e
 634                CASE 0 THEN
 635  17              osegtptr^.w4 := revword(sectab[tempb].f)
 636  18              osegtptr^.wa := revword(1)
 637                CASE 1 THEN
 638  19              osegtptr^.w6 := revword(sectab[tempb].f)
 639  20              osegtptr^.wa := revword(2)
 640                CASE 2 THEN
 641  21              osegtptr^.w8 := revword(sectab[tempb].f)
 642  22              osegtptr^.wa := revword(4)
 643                FI
 644              ELSE
 645  23            osegtptr^.b0 := 0
 646  24            osegtptr^.w4 := revword(codesiz[1])
 647  25            osegtptr^.w6 := revword(datasiz[1])
 648  26            osegtptr^.w8 := revword(bssiz[1])
 649  27            osegtptr^.wa := revword(2 OR 4 OR 1)
 650  28            EXIT
 651              FI
 652  29          tempb += 1
 653            OD
 654  30      END oputsegt
 655        
 656          modulesize PROCEDURE (n BYTE, s BYTE)
 657          ENTRY
 658   1        templ[0] := 0
 659            DO
 660   2          templ[1] := fixsecsize(sectab[s].f)
 661   3          sectab[s].f := templ[1]
 662   4          IF sectab[s].e
 663   5          CASE 0 THEN ladd(#templ, #codesiz, #codesiz)
 664   6          CASE 1 THEN ladd(#templ, #datasiz, #datasiz)
 665   7          CASE 2 THEN ladd(#templ, #bssiz, #bssiz)
 666              FI
 667   8          s += 1
 668   9          IF s = n THEN EXIT FI
 669            OD
 670  10        ladd(#codesiz, #datasiz, #imsiz)
 671  11      END modulesize
 672        
 673          setupaddresses PROCEDURE
 674          ENTRY
 675   1        tempb := 0
 676            DO
 677   2          IF segmode = TRUE THEN
 678   3            sectab[tempb].b := 0
 679              ELSE
 680   4            IF sectab[tempb].e
 681                CASE 0 THEN
 682   5              sectab[tempb].b := codeoffset
 683   6              codeoffset += sectab[tempb].f
 684                CASE 1 THEN
 685   7              sectab[tempb].b := dataoffset
 686   8              dataoffset += sectab[tempb].f
 687                CASE 2 THEN
 688   9              sectab[tempb].b := datasiz[1] + bssoffset
 689  10              bssoffset += sectab[tempb].f
 690                FI
 691              FI
 692  11          sectab[tempb].c := 0
 693  12          tempb += 1
 694  13          IF tempb = nextsect THEN EXIT FI
 695            OD
 696  14      END setupaddresses
 697        
 698          oputheader PROCEDURE
 699          ENTRY
 700   1        header := PHDR (#objbuffer[objchk(%18)])
 701   2        IF segmode = TRUE THEN
 702   3          header^[0] := revword(%E607)
 703   4          header^[5] := revword(WORD nextsect * 16)
 704            ELSE
 705   5          header^[0] := revword(%E711)
 706   6          header^[5] := revword(%10)
 707            FI
 708   7        header^[1] := revword(imsiz[0])
 709   8        header^[2] := revword(imsiz[1])
 710   9        header^[3] := revword(bssiz[0])
 711  10        header^[4] := revword(bssiz[1])
 712  11        header^[7] := 0
 713  12        header^[8] := 0
 714  13        header^[9] := 0
 715  14        header^[10] := 0
 716  15        header^[11] := 0
 717  16      END oputheader
 718        
 719          p7462 PROCEDURE
 720          ENTRY
 721   1        IF obj = TRUE THEN objbuffer[objchk(1)] := 0 FI
 722   3        rputbyte(0)
 723   4      END p7462
 724        
 725          p749a PROCEDURE
 726          ENTRY
 727   1        IF segmode = TRUE THEN
 728   2          tempw := WORD (nextsect * 16 + %18)
 729            ELSE
 730   3          tempw := 2 * 16 + %18
 731            FI
 732   4        rel := 0
 733            DO
 734   5          IF tempw = 0 THEN EXIT FI
 735   6          p7462
 736   7          tempw -= 1
 737            OD
 738   8        tempb := 0
 739   9        tempw := 1
 740  10        seek_bytes[0] := 0
 741  11        seek_bytes[1] := 1
 742            DO
 743  12          IF tempb = 2 THEN EXIT FI
 744  13          templ[0] := 0
 745  14          templ[1] := 0
 746              DO
 747  15            IF templ[0] = imsiz[0] ANDIF templ[1] = imsiz[1] THEN EXIT FI
 748  16            p7462
 749  17            ladd(#seek_bytes, #templ, #templ)
 750              OD
 751  18          rel := TRUE
 752  19          tempb += 1
 753            OD
 754  20        seek_bytes[1] := 0
 755  21        rseek(5, %FFFF)
 756  22        oseek(0, %FFFF)
 757  23      END p749a
 758        
 759          oputmod PROCEDURE
 760          ENTRY
 761   1        modulesize(nextsect, 0)
 762   2        IF OUTKIND <> 1 ANDIF OUTKIND <> 2 THEN p749a FI
 763   4        oputheader
 764   5        oputsegt
 765   6        setupaddresses
 766   7      END oputmod
 767        
 768          p75ac PROCEDURE
 769          ENTRY
 770   1        templ[0] := 0
 771            DO
 772   2          templ[1], x640d := get(8, #relbuffer[0], %80)
 773   3          IF x640d = %80 ORIF x640d = %C9 THEN
 774   4            IF templ[1] > 0 THEN
 775   5              ladd(#templ, #relsiz, #relsiz)
 776   6              writefile(6, #relbuffer[0], templ[1])
 777                FI
 778   7            IF x640d = %C9 THEN EXIT FI
 779              ELSE
 780   8            ofilerr(6)
 781   9            EXIT
 782              FI
 783            OD
 784   9        IF UNIX = 0 ANDIF (relsiz[0] <> imsiz[0] ORIF relsiz[1] <> imsiz[1]) THEN ofilerr(%0B) FI
 785  11      END p75ac
 786        
 787          oputendmod PROCEDURE
 788          ENTRY
 789   1        rseek(6, %FF)
 790   2        oseek(4, %FF)
 791   3        rseek(5, %FF)
 792   4        p75ac
 793   5      END oputendmod
 794        
 795          inip2f PROCEDURE
 796          ENTRY
 797   1        IF mlist = TRUE THEN fopen(5, #lstfnb[0], 1) FI
 798   3        IF obj = TRUE THEN fopen(6, #objfnb[0], 1) FI
 799   5        fopen(8, #relfnb[0], 1)
 800   6        IF ifileflg = TRUE THEN
 801   7          IF SEEK(7, 0, 0, 0) <> %80 THEN ofilerr(%0E) FI
 802   9          readfile(7, #ifilebuf[0], %100)
 803            FI
 804  10        IF SEEK(4, 0, 0, 0) <> %80 THEN ofilerr(%0C) FI
 805  12      END inip2f
 806        END sout
