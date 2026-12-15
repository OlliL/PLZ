plzsys 0.00                              
   1        ! jpr.p: /bin/as 0x31a4..0x47b0 (PLZ/SYS), module jpr of the overlay of pass 1 (u8as: e.jpr.o), with its data
   2          0x5bae..0x5c8a: the jump optimizer: a dummy instruction, the range of a jump, the jumps and their labels, the
   3          relaxation of JR/JP and DJNZ, the jump directives !
   4        
   5        jpr MODULE
   6        
   7        CONSTANT
   8          CR := %0D
   9          TRUE := %FF
  10          FALSE := 0
  11          UNIX := 1
  12          MA := 4
  13          MB := 8
  14          MC := 1
  15        
  16        TYPE
  17          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  18          PSYM ^SYM
  19          PW ^WORD
  20          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  21          PQ ^Q
  22          Q RECORD [link PQ RET_BYTE BYTE]
  23          QTAB ARRAY [1 Q]
  24          PQT ^QTAB
  25          JREC RECORD [dist INTEGER grow WORD between PQ]
  26          JTAB ARRAY [1 JREC]
  27          PJ ^JTAB
  28          WTAB ARRAY [1 WORD]
  29          PWT ^WTAB
  30        
  31        EXTERNAL
  32          iputbyte PROCEDURE (BYTE)
  33          PUTSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  34          RET_BYTE WORD
  35          nextpos WORD
  36          sectab ARRAY [15 SECT]
  37          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  38          error PROCEDURE (BYTE)
  39          advance PROCEDURE
  40          advpc PROCEDURE (WORD)
  41          outcw PROCEDURE (BYTE WORD)
  42          wtab ARRAY [2 WORD]
  43          iputbyteval PROCEDURE (BYTE BYTE)
  44          newsymbol PROCEDURE RETURNS (WORD)
  45          ladd PROCEDURE (PW PW PW)
  46          borrowsym PROCEDURE (WORD) RETURNS (PWT WORD)
  47          trace BYTE
  48          segmode BYTE
  49          longtable ARRAY [4 BYTE]
  50          shorttable ARRAY [4 BYTE]
  51          condcode BYTE
  52          lc WORD
  53          locmode BYTE
  54          tok BYTE
  55          slocation WORD
  56          iputopr PROCEDURE
  57          operand3 PROCEDURE RETURNS (BYTE WORD WORD WORD)
  58          nextsect BYTE
  59          jflag BYTE
  60          alignpc PROCEDURE (WORD WORD) RETURNS (WORD)
  61          ovfdone BYTE
  62          intupdatelc PROCEDURE (BYTE)
  63          addtolc PROCEDURE (WORD)
  64          symovf PROCEDURE
  65          sc BYTE
  66          sum PROCEDURE RETURNS (BYTE)
  67        
  68        GLOBAL
  69          ! A dummy instruction of 4 bytes (record %16 0) after an error. !
  70          dummyins PROCEDURE
  71          ENTRY
  72   1        advpc(4)
  73   2        outcw(%16, 0)
  74   3      END dummyins
  75        
  76          ! Whether the distance d fits the short form: -254..256 for JPR (%DA, JR), -4092..4098 for CALLR (CALR). !
  77          inrange PROCEDURE (d INTEGER, op BYTE) RETURNS (r BYTE)
  78          ENTRY
  79   1        r := FALSE
  80   2        IF op = %DA THEN
  81   3          IF d >= -254 ANDIF d <= 256 THEN r := TRUE FI
  82            ELSE
  83   5          IF d >= -4092 ANDIF d <= 4098 THEN r := TRUE FI
  84            FI
  85   7      END inrange
  86          jmemlen WORD
  87          jtab PJ
  88          jprflag BYTE
  89          growtab PWT
  90          jchanged BYTE
  91          qmiss WORD
  92          qtab PQT
  93          qn WORD
  94          jmem PWT
  95          lastjlab ARRAY [15 WORD] := [%FFFF ...]
  96          njumps BYTE
  97          jtabsz WORD
  98        
  99        INTERNAL
 100          msglong ARRAY [* BYTE] := ' !=== long jump ===! '
 101          msgshort ARRAY [* BYTE] := ' !=== short jump ===! '
 102          trc BYTE
 103          tcnt WORD
 104          msgnosp ARRAY [* BYTE] := '!=== Jump opt: no space, all set long ===!%R'
 105          msgcall ARRAY [* BYTE] := '%R!=== Jump opt called ===!%R'
 106        
 107        GLOBAL
 108          ! The symbol behind t, its aliases followed (the kinds %6C %6D %6E %6F %70 %71 %72). !
 109          basetype PROCEDURE (t WORD) RETURNS (r PSYM)
 110          ENTRY
 111   1        r := symaddr(t)
 112   2        IF r^.kind
 113   3          CASE %6E %6D %70 %72 %6F %71 %6C THEN r := basetype(r^.vlo)
 114            FI
 115   4      END basetype
 116        
 117          ! What a jump to t can be: 3 a label of the current section with the same mode (absolute or not, x), so its size
 118            is open; 2 a label of another section or mode (long); 0 anything else. !
 119          kindof PROCEDURE (t WORD, x BYTE) RETURNS (k BYTE)
 120          LOCAL
 121            f BYTE
 122            p PSYM
 123          ENTRY
 124   1        p := basetype(t)
 125   2        f := p^.attr AND (MA OR MB OR MC)
 126   3        k := 0
 127   4        IF (MA OR MB) AND f = MA THEN
 128   5          k := 3
 129   6          IF p^.vhi <> WORD sc ORIF f AND MC <> x THEN k := 2 FI
 130            FI
 131   8      END kindof
 132        
 133          ! The size of a jump of distance a (b with the worst growth of the jumps in between) for the opcode op: 1 short
 134            (both in range), 3 short now but open, 2 long. !
 135          jumpsize PROCEDURE (a INTEGER, b INTEGER, op BYTE) RETURNS (k BYTE)
 136          ENTRY
 137   1        k := 2
 138   2        IF inrange(a, op) <> 0 THEN
 139   3          k := 1
 140   4          IF inrange(b, op) = 0 THEN k := 3 FI
 141            FI
 142   6      END jumpsize
 143        
 144          ! Writes a jump of n bytes: the address record, record %16 with the opcode c, and %20 and the condition code
 145            when it has one (b). !
 146          emit PROCEDURE (a WORD, b BYTE, c WORD)
 147          ENTRY
 148   1        advpc(a)
 149   2        outcw(%16, c)
 150   3        IF b <> 0 THEN iputbyteval(%20, condcode) FI
 151   5      END emit
 152        
 153          ! The long form of JPR (%DA: JP, opcode %B5 with a condition, %B8 without) or CALLR (CALL, %27): 4 bytes (6
 154            segmented); with -t the message. !
 155          longjmp PROCEDURE (c BYTE, op BYTE)
 156          LOCAL
 157            opc WORD
 158            n WORD
 159          ENTRY
 160   1        IF trace <> 0 THEN tcnt, trc := PUTSEQ(2, #msglong[0], 21) FI
 161   3        opc := %27
 162   4        IF op = %DA THEN
 163   5          IF c <> 0 THEN opc := %B5 ELSE opc := %B8 FI
 164            FI
 165   8        IF UNIX = 0 THEN
 166   9          n := 3
 167            ELSE
 168  10          IF segmode <> 0 THEN n := 6 ELSE n := 4 FI
 169            FI
 170  13        emit(n, c, opc)
 171  14      END longjmp
 172        
 173          ! The short form of JPR (%DA: JR, opcode %BA with a condition, %BB without) or CALLR (CALR, %29): 2 bytes; with
 174            -t the message. !
 175          shortjmp PROCEDURE (c BYTE, op BYTE)
 176          LOCAL
 177            opc WORD
 178            n WORD
 179          ENTRY
 180   1        IF trace <> 0 THEN tcnt, trc := PUTSEQ(2, #msgshort[0], 22) FI
 181   3        opc := %29
 182   4        IF op = %DA THEN
 183   5          IF c <> 0 THEN opc := %BA ELSE opc := %BB FI
 184            FI
 185   8        emit(2, c, opc)
 186   9      END shortjmp
 187        
 188          ! A jump label of the assembler for a jump whose size is open: three symbols (the label, kind %7F, in the list
 189            of the section, linked by vlo; its place %80 with the address; its target %81) and one more open jump in the
 190            section (g). !
 191          newlabel PROCEDURE RETURNS (r WORD)
 192          LOCAL
 193            x WORD
 194            b WORD
 195            c WORD
 196            p PSYM
 197          ENTRY
 198   1        jprflag := TRUE
 199   2        r := newsymbol
 200   3        b := newsymbol
 201   4        c := newsymbol
 202   5        p := symaddr(c)
 203   6        p^.kind := %81
 204   7        p^.vhi := %FF
 205   8        p^.vlo := %FF
 206   9        p^.attr := 0
 207  10        p := symaddr(b)
 208  11        p^.kind := %80
 209  12        p^.vhi := c
 210  13        p^.vlo := lc
 211  14        IF UNIX = 0 THEN
 212  15          p^.grp := 0
 213            ELSE
 214  16          IF segmode = TRUE THEN p^.grp := 2 ELSE p^.grp := 1 FI
 215            FI
 216  19        p^.attr := 0
 217  20        p := symaddr(r)
 218  21        p^.kind := %7F
 219  22        p^.grp := sectab[sc].g
 220  23        p^.attr := locmode OR %40
 221  24        p^.vhi := b
 222  25        p^.vlo := %FF
 223  26        IF sectab[sc].i = %FF THEN
 224  27          sectab[sc].i := r
 225            ELSE
 226  28          p := symaddr(lastjlab[sc])
 227  29          p^.vlo := r
 228            FI
 229  30        sectab[sc].g += 1
 230  31        lastjlab[sc] := r
 231  32      END newlabel
 232        
 233          ! jprflag: whether the current section has open jumps. !
 234          haslabels PROCEDURE
 235          ENTRY
 236   1        IF sectab[sc].g > 0 THEN jprflag := TRUE ELSE jprflag := FALSE FI
 237   4      END haslabels
 238        
 239          ! An entry of the queue of the jumps in between (qtab); TRUE when the memory is full (counted in qmiss). !
 240          allocq PROCEDURE RETURNS (a PQ, f BYTE)
 241          ENTRY
 242   1        a := #qtab^[qn]
 243   2        IF (qn + 1) * 4 + jtabsz > jmemlen THEN
 244   3          f := TRUE
 245   4          qmiss += 1
 246            ELSE
 247   5          f := FALSE
 248   6          qn += 1
 249            FI
 250   7      END allocq
 251        
 252          ! The address of the target of the jump label x plus y: ok 0 when it overflows a word. !
 253          fits PROCEDURE (x WORD, y WORD) RETURNS (ok BYTE, v WORD)
 254          LOCAL
 255            t WORD
 256            u WORD
 257            q PW
 258            w PW
 259            p PSYM
 260          ENTRY
 261   1        ok := 1
 262   2        q := #t
 263   3        u := y
 264   4        t := 0
 265   5        p := symaddr(x)
 266   6        IF p^.vlo <> %FF THEN
 267   7          p := symaddr(p^.vlo)
 268   8          w := #p^.vhi
 269   9          ladd(w, q, q)
 270  10          IF q^ <> 0 THEN
 271  11            ok := 0
 272  12            RETURN
 273              FI
 274            FI
 275  13        v := u
 276  14      END fits
 277        
 278          ! The open jumps that lie between lo and hi (the queue of their numbers, built with allocq) and the most they
 279            can grow together. ok FALSE when the queue ran out of memory. !
 280          chain PROCEDURE (lo WORD, hi WORD) RETURNS (first PQ, total WORD, ok BYTE)
 281          LOCAL
 282            n f BYTE
 283            m BYTE
 284            nx WORD
 285            v WORD
 286            p PSYM
 287            q PQ
 288          ENTRY
 289   1        ok := TRUE
 290   2        n := 0
 291   3        total := 0
 292   4        first := NIL
 293   5        p := symaddr(sectab[sc].i)
 294   6        m := FALSE
 295            DO
 296   7          nx := p^.vlo
 297   8          p := symaddr(p^.vhi)
 298   9          v := p^.vlo
 299  10          IF v <> lo THEN
 300  11            IF v < lo ANDIF v >= hi ORIF v > lo ANDIF v < hi THEN
 301  12              m := TRUE
 302  13              IF first = NIL THEN
 303  14                first, f := allocq
 304  15                q := first
 305                  ELSE
 306  16                q^.link, f := allocq
 307  17                q := q^.link
 308                  FI
 309  18              IF f = TRUE THEN ok := FALSE FI
 310  20              q^.RET_BYTE := n
 311  21              total += WORD (longtable[p^.grp] - shorttable[p^.grp])
 312                ELSE
 313  22              IF m = TRUE THEN
 314  23                q^.link := NIL
 315  24                EXIT
 316                  FI
 317                FI
 318              FI
 319  25          IF nx = %FF THEN
 320  26            IF first <> NIL THEN q^.link := NIL FI
 321  28            EXIT
 322              FI
 323  29          p := symaddr(nx)
 324  30          n += 1
 325            OD
 326  31      END chain
 327        
 328          ! First pass over the open jumps of the section: each gets its distance (dist) or is marked long (grow %FFFF);
 329            for the short ones the jumps in between are chained. FALSE when the memory for the chains was not enough. !
 330          relax PROCEDURE RETURNS (r BYTE)
 331          LOCAL
 332            n BYTE
 333            f BYTE
 334            ok BYTE
 335            d INTEGER
 336            w INTEGER
 337            delta INTEGER
 338            e INTEGER
 339            p PSYM
 340            v WORD
 341            base WORD
 342            cur WORD
 343            nx WORD
 344            t WORD
 345            ty WORD
 346            s WORD
 347          ENTRY
 348   1        r := TRUE
 349   2        n := 0
 350   3        nx := sectab[sc].i
 351   4        w := 2
 352   5        IF segmode <> 0 THEN w := 4 FI
 353   7        qmiss := 0
 354   8        qn := 0
 355            DO
 356   9          cur := nx
 357  10          IF cur = %FF THEN EXIT FI
 358  11          p := symaddr(cur)
 359  12          d := - INTEGER p^.grp
 360  13          nx := p^.vlo
 361  14          f := p^.attr AND 1
 362  15          p := symaddr(p^.vhi)
 363  16          base := p^.vlo
 364  17          t := p^.vhi
 365  18          ty := symaddr(t)^.vhi
 366  19          p := basetype(ty)
 367  20          s := p^.vlo
 368  21          d += INTEGER p^.grp
 369  22          IF kindof(ty, f) <> 3 THEN
 370  23            jtab^[n].grow := %FFFF
 371              ELSE
 372  24            ok, v := fits(t, s)
 373  25            IF ok = 0 THEN
 374  26              jtab^[n].grow := %FFFF
 375                ELSE
 376  27              delta := INTEGER (v - base)
 377  28              e := d * w + delta
 378  29              p := symaddr(symaddr(cur)^.vhi)
 379  30              IF jumpsize(delta, e, p^.attr)
 380  31              CASE 2 THEN jtab^[n].grow := %FFFF
 381  32              CASE 1 THEN jtab^[n].dist := 0
 382  33              CASE 3 THEN jtab^[n].dist := delta
 383                  FI
 384                FI
 385              FI
 386  34          n += 1
 387            OD
 388  35        n := 0
 389  36        p := symaddr(sectab[sc].i)
 390            DO
 391  37          nx := p^.vlo
 392  38          p := symaddr(p^.vhi)
 393  39          base := p^.vlo
 394  40          p := symaddr(p^.vhi)
 395  41          p := basetype(p^.vhi)
 396  42          IF jtab^[n].grow <> %FFFF ANDIF jtab^[n].dist <> 0 THEN
 397  43            v := p^.vlo
 398  44            jtab^[n].between, jtab^[n].grow, r := chain(base, v)
 399              FI
 400  45          IF nx = %FF THEN EXIT FI
 401  46          p := symaddr(nx)
 402  47          n += 1
 403            OD
 404  48      END relax
 405        
 406          ! Makes the open jump c (label j) long (attr: %40 off, %80 on) and adds its growth to the distance of every jump
 407            that has it in between. !
 408          setlong PROCEDURE (c BYTE, j WORD)
 409          LOCAL
 410            delta BYTE
 411            n BYTE
 412            p PSYM
 413            q PQ
 414          ENTRY
 415   1        n := 0
 416   2        p := symaddr(j)
 417   3        p^.attr := p^.attr XOR %40 OR %80
 418   4        p := symaddr(p^.vhi)
 419   5        delta := longtable[p^.grp] - shorttable[p^.grp]
 420            DO
 421   6          q := jtab^[n].between
 422              DO
 423   7            IF q = NIL THEN EXIT FI
 424   8            IF q^.RET_BYTE = c THEN
 425   9              IF jtab^[n].dist < 0 THEN
 426  10                jtab^[n].dist -= INTEGER delta
 427                  ELSE
 428  11                jtab^[n].dist += INTEGER delta
 429                  FI
 430  12              EXIT
 431                FI
 432  13            q := q^.link
 433              OD
 434  14          IF n = njumps - 1 THEN EXIT FI
 435  15          n += 1
 436            OD
 437  16      END setlong
 438        
 439          ! The growth of the section behind each open jump (growtab, cumulative), record %2B and the section to the
 440            intermediate file; the section has no open jumps any more. !
 441          fill PROCEDURE RETURNS (r BYTE)
 442          LOCAL
 443            p PSYM
 444            n BYTE
 445            sum WORD
 446            nx WORD
 447          ENTRY
 448   1        sum := 0
 449   2        n := 0
 450   3        p := symaddr(sectab[sc].i)
 451   4        r := TRUE
 452   5        IF jmemlen = 0 THEN
 453   6          jmem, jmemlen := borrowsym(WORD njumps * 2)
 454   7          IF jmemlen = 0 THEN
 455   8            r := FALSE
 456   9            RETURN
 457              FI
 458  10          growtab := jmem
 459            ELSE
 460  11          growtab := PWT (jtab)
 461            FI
 462            DO
 463  12          nx := p^.vlo
 464  13          IF p^.attr AND %80 <> 0 THEN
 465  14            p := symaddr(p^.vhi)
 466  15            sum += WORD (longtable[p^.grp] - shorttable[p^.grp])
 467              FI
 468  16          growtab^[n] := sum
 469  17          IF nx = %FF THEN EXIT FI
 470  18          n += 1
 471  19          p := symaddr(nx)
 472            OD
 473  20        iputbyte(%2B)
 474  21        iputbyte(sc)
 475  22        sectab[sc].i := %FF
 476  23        sectab[sc].g := 0
 477  24      END fill
 478        
 479          ! Makes every open jump long whose distance (with the growth so far) is out of range, until nothing changes. !
 480          growall PROCEDURE
 481          LOCAL
 482            n BYTE
 483            chg BYTE
 484            nx WORD
 485            cur WORD
 486            p PSYM
 487          ENTRY
 488   1        n := 0
 489   2        chg := 0
 490   3        cur := sectab[sc].i
 491   4        p := symaddr(cur)
 492            DO
 493   5          nx := p^.vlo
 494   6          IF p^.attr AND %80 = 0 THEN
 495   7            IF inrange(jtab^[n].dist, symaddr(p^.vhi)^.attr) = 0 THEN
 496   8              chg := TRUE
 497   9              setlong(n, cur)
 498  10              jchanged := TRUE
 499                FI
 500              FI
 501  11          IF nx = %FF THEN
 502  12            IF chg = 0 THEN EXIT FI
 503  13            chg := 0
 504  14            n := 0
 505  15            cur := sectab[sc].i
 506  16            p := symaddr(cur)
 507              ELSE
 508  17            p := symaddr(nx)
 509  18            cur := nx
 510  19            n += 1
 511              FI
 512            OD
 513  20      END growall
 514        
 515          ! Second pass: a jump that was short with the worst case but is out of range now, or was marked long, is set
 516            long. !
 517          recheck PROCEDURE
 518          LOCAL
 519            n BYTE
 520            ok BYTE
 521            p PSYM
 522            nx WORD
 523            base WORD
 524            v WORD
 525            cur WORD
 526            t WORD
 527            u WORD
 528            f BYTE
 529          ENTRY
 530   1        n := 0
 531   2        cur := sectab[sc].i
 532   3        p := symaddr(cur)
 533            DO
 534   4          nx := p^.vlo
 535   5          u := p^.vhi
 536   6          p := symaddr(u)
 537   7          base := p^.vlo
 538   8          t := p^.vhi
 539   9          f := p^.attr
 540  10          p := symaddr(t)
 541  11          p := basetype(p^.vhi)
 542  12          IF jtab^[n].grow <> %FFFF THEN
 543  13            v := p^.vlo
 544  14            IF base >= v THEN
 545  15              ok, v := fits(t, v)
 546  16              base += jtab^[n].grow
 547                ELSE
 548  17              ok, v := fits(t, jtab^[n].grow + v)
 549                FI
 550  18            IF inrange(jtab^[n].dist, f) = 0 ANDIF inrange(INTEGER (v - base), f) = TRUE THEN
 551  19              setlong(n, cur)
 552  20              jchanged := TRUE
 553                FI
 554              ELSE
 555  21            setlong(n, cur)
 556  22            jchanged := TRUE
 557              FI
 558  23          IF nx = %FF THEN EXIT FI
 559  24          cur := nx
 560  25          p := symaddr(nx)
 561  26          n += 1
 562            OD
 563  27      END recheck
 564        
 565          ! Moves the labels of the section that lie behind open jumps (grp) by the growth of those jumps (growtab). !
 566          fixsyms PROCEDURE
 567          LOCAL
 568            cur WORD
 569            w PW
 570            p PSYM
 571          ENTRY
 572   1        w := #wtab[0]
 573   2        cur := w^
 574            DO
 575   3          IF cur >= nextpos THEN EXIT FI
 576   4          p := symaddr(cur)
 577   5          IF p^.kind
 578              CASE %6B THEN
 579   6            IF p^.attr AND (locmode OR MA) <> 0 ANDIF p^.vhi = WORD sc ANDIF p^.grp <> 0 THEN
 580   7              p^.vlo += growtab^[p^.grp - 1]
 581   8              p^.grp := 0
 582                FI
 583              FI
 584   9          cur += (WORD (p^.len AND %7F) + 8 + 1) / 2
 585            OD
 586  10      END fixsyms
 587        
 588          ! No memory for the optimisation: every open jump of the section is long. !
 589          alllong PROCEDURE
 590          LOCAL
 591            p PSYM
 592            nx WORD
 593          ENTRY
 594   1        IF trace <> 0 THEN tcnt, trc := PUTSEQ(2, #msgnosp[0], 43) FI
 595   3        p := symaddr(sectab[sc].i)
 596            DO
 597   4          nx := p^.vlo
 598   5          p^.attr := p^.attr XOR %40 OR %80
 599   6          IF nx = %FF THEN EXIT FI
 600   7          p := symaddr(nx)
 601            OD
 602   8        jchanged := TRUE
 603   9      END alllong
 604        
 605          ! Clears the table of the open jumps (jtab). !
 606          clrtab PROCEDURE
 607          LOCAL
 608            n BYTE
 609          ENTRY
 610   1        n := 0
 611            DO
 612   2          jtab^[n].dist := 0
 613   3          jtab^[n].grow := 0
 614   4          jtab^[n].between := NIL
 615   5          IF n = njumps - 1 THEN EXIT FI
 616   6          n += 1
 617            OD
 618   7      END clrtab
 619        
 620          ! Decides the size of every open jump of section s (relax, recheck, growall; all long without memory), writes
 621            the result (fill) and moves the labels (fixsyms). Called when a section is left or a symbol difference crosses
 622            open jumps. !
 623          jumpopt PROCEDURE (s BYTE)
 624          LOCAL
 625            old BYTE
 626            r BYTE
 627          ENTRY
 628   1        IF ovfdone <> 0 THEN RETURN FI
 629   2        old := sc
 630   3        intupdatelc(s)
 631   4        IF sectab[sc].i = %FF THEN
 632   5          intupdatelc(old)
 633   6          RETURN
 634            FI
 635   7        IF trace <> 0 THEN tcnt, trc := PUTSEQ(2, #msgcall[0], 27) FI
 636   9        njumps := sectab[sc].g
 637  10        jchanged := 0
 638  11        jtabsz := WORD njumps * 6
 639  12        jmem, jmemlen := borrowsym(jtabsz)
 640            DO
 641  13          IF jmemlen = 0 THEN
 642  14            alllong
 643  15            EXIT
 644              FI
 645  16          jtab := PJ (jmem)
 646  17          clrtab
 647  18          qtab := PQT (#jtab^[njumps])
 648  19          r := relax
 649  20          IF r = 0 THEN
 650  21            jmem, jmemlen := borrowsym((qmiss + qn) * 4 + jtabsz)
 651  22            IF jmemlen = 0 THEN
 652  23              alllong
 653  24              EXIT
 654                FI
 655  25            jtab := PJ (jmem)
 656  26            clrtab
 657  27            qtab := PQT (#jtab^[njumps])
 658  28            r := relax
 659              FI
 660  29          recheck
 661  30          growall
 662  31          EXIT
 663            OD
 664  31        r := fill
 665  32        IF r = 0 THEN
 666  33          error(%E7)
 667  34          IF tok <> %7D THEN symovf FI
 668            ELSE
 669  36          addtolc(growtab^[njumps - 1])
 670  37          IF sc = old THEN
 671  38            advpc(0)
 672  39            jprflag := 0
 673              FI
 674  40          IF jchanged = TRUE THEN
 675  41            fixsyms
 676  42            jchanged := 0
 677              FI
 678            FI
 679  43        intupdatelc(old)
 680  44      END jumpopt
 681        
 682          ! jumpopt for every section (at the end of pass 1). !
 683          jumpall PROCEDURE
 684          LOCAL
 685            n BYTE
 686          ENTRY
 687   1        n := 0
 688            DO
 689   2          jumpopt(n)
 690   3          sectab[n].i := 0
 691   4          n += 1
 692   5          IF n = nextsect THEN EXIT FI
 693            OD
 694   6      END jumpall
 695        
 696          ! A jump to t with the condition c2 (condcode) and the opcode c3: short or long when that is known, else (and
 697            not -j) a new open jump label and record %27; returns the place symbol of the label (0 when none). a4: an
 698            offset added to the target. !
 699          jump PROCEDURE (t WORD, c2 BYTE, c3 BYTE, a4 WORD) RETURNS (r WORD)
 700          LOCAL
 701            lab WORD
 702            sz WORD
 703            p PSYM
 704            k BYTE
 705            e INTEGER
 706            d INTEGER
 707            w INTEGER
 708          ENTRY
 709   1        w := 2
 710   2        IF segmode <> 0 THEN w := 4 FI
 711   4        r := 0
 712   5        k := kindof(t, locmode AND 1)
 713   6        IF k = 3 THEN
 714   7          p := basetype(t)
 715   8          d := INTEGER (p^.vlo + a4 - lc)
 716   9          e := (INTEGER p^.grp - INTEGER sectab[sc].g) * w + d
 717  10          k := jumpsize(d, e, c3)
 718            FI
 719  11        IF k
 720  12        CASE 1 THEN shortjmp(c2, c3)
 721  13        CASE 2 THEN longjmp(c2, c3)
 722            ELSE
 723  14          IF jflag = 0 THEN
 724  15            IF sectab[sc].g = %FF THEN jumpopt(sc) FI
 725              ELSE
 726  17            longjmp(c2, c3)
 727  18            RETURN
 728              FI
 729  19          lab := newlabel
 730  20          p := symaddr(lab)
 731  21          r := p^.vhi
 732  22          p := symaddr(r)
 733  23          p^.attr := c3
 734  24          sz := WORD shorttable[p^.grp]
 735  25          p := symaddr(p^.vhi)
 736  26          p^.vhi := t
 737  27          lc := alignpc(lc, %74)
 738  28          advpc(sz)
 739  29          outcw(%27, lab)
 740  30          IF c2 = TRUE THEN
 741  31            iputbyte(2)
 742  32            iputbyteval(%20, condcode)
 743              ELSE
 744  33            iputbyte(1)
 745              FI
 746            FI
 747  34      END jump
 748        
 749          ! An unconditional JPR to t (the jumps of DO, EXIT, REPEAT, IF) and record %23 of the target. !
 750          jmpdir PROCEDURE (t WORD, c BYTE)
 751          LOCAL
 752            x WORD
 753          ENTRY
 754   1        x := jump(t, c, %DA, 0)
 755   2        outcw(%23, t)
 756   3      END jmpdir
 757        
 758          ! A jump with condition and offset a4; with an offset the place records a symbol of kind %82 for it. !
 759          jmpcond PROCEDURE (t WORD, c2 BYTE, c3 BYTE, a4 WORD)
 760          LOCAL
 761            r WORD
 762            lab WORD
 763            p PSYM
 764          ENTRY
 765   1        r := jump(t, c2, c3, a4)
 766   2        IF a4 <> 0 THEN
 767   3          IF r <> 0 THEN
 768   4            lab := newsymbol
 769   5            p := symaddr(lab)
 770   6            p^.kind := %82
 771   7            p^.attr := 0
 772   8            p^.vhi := 0
 773   9            p^.vlo := a4
 774  10            p := symaddr(symaddr(r)^.vhi)
 775  11            p^.vlo := lab
 776              FI
 777  12          iputopr
 778            ELSE
 779  13          outcw(%23, t)
 780            FI
 781  14      END jmpcond
 782        
 783          ! JPR and CALLR (op %DA, %DB), the instructions whose size the assembler chooses: an optional condition code
 784            (not for CALLR), then the target; error %5C (and a dummy instruction) for a wrong operand. !
 785          jmpop PROCEDURE (op BYTE)
 786          LOCAL
 787            f BYTE
 788            ok BYTE
 789            b WORD
 790            c WORD
 791            a WORD
 792          ENTRY
 793   1        f := 0
 794   2        advance
 795   3        IF tok = %58 THEN
 796   4          IF op = %DB THEN
 797   5            dummyins
 798   6            error(%5C)
 799   7            RETURN
 800              FI
 801   8          condcode := BYTE slocation
 802   9          advance
 803  10          f := TRUE
 804            FI
 805  11        ok, a, b, c := operand3
 806  12        IF ok <> TRUE THEN
 807  13          dummyins
 808  14          error(%5C)
 809            ELSE
 810  15          jmpcond(a, f, op, c)
 811            FI
 812  16      END jmpop
 813        END jpr
