plzsys 0.00                              
   1        ! expr.p: /bin/as 0x6914..0x7c3a (PLZ/SYS), module expr of the overlay of pass 1 (u8as: e.expr.o): the expressions:
   2          the stacks of the operands, the evaluation, the parser (oprexpr, relation, sum, term), offsets in arrays and records
   3          (offset) !
   4        
   5        expr MODULE
   6        
   7        CONSTANT
   8          TRUE := %FF
   9          FALSE := 0
  10        
  11        TYPE
  12          PB ^BYTE
  13          LW ARRAY [2 WORD]
  14          PLW ^LW
  15          PW ^WORD
  16          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  17          PSYM ^SYM
  18          ENT RECORD [a WORD b WORD c BYTE]
  19        
  20        EXTERNAL
  21          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  22          jumpopt PROCEDURE (BYTE)
  23          lastopbufptr WORD
  24          oprexprflag BYTE
  25          opbuffer ARRAY [128 BYTE]
  26          opbufptr PB
  27          lneg PROCEDURE (PLW PLW)
  28          lnot PROCEDURE (PLW PLW)
  29          ladd PROCEDURE (PLW PLW PLW)
  30          lsub PROCEDURE (PLW PLW PLW)
  31          lmul PROCEDURE (PLW PLW PLW)
  32          ldiv PROCEDURE (PLW PLW PLW)
  33          lmod PROCEDURE (PLW PLW PLW)
  34          land PROCEDURE (PLW PLW PLW)
  35          lor PROCEDURE (PLW PLW PLW)
  36          lxor PROCEDURE (PLW PLW PLW)
  37          leq PROCEDURE (PLW PLW) RETURNS (BYTE)
  38          lne PROCEDURE (PLW PLW) RETURNS (BYTE)
  39          llt PROCEDURE (PLW PLW) RETURNS (BYTE)
  40          lle PROCEDURE (PLW PLW) RETURNS (BYTE)
  41          lgt PROCEDURE (PLW PLW) RETURNS (BYTE)
  42          lge PROCEDURE (PLW PLW) RETURNS (BYTE)
  43          lshr PROCEDURE (PLW PLW PLW)
  44          lshl PROCEDURE (PLW PLW PLW)
  45          primary PROCEDURE RETURNS (BYTE)
  46          advance PROCEDURE
  47          eolerror PROCEDURE (BYTE)
  48          putb PROCEDURE (BYTE)
  49          deloprbyte PROCEDURE
  50          segmode BYTE
  51          tok BYTE
  52          getsize PROCEDURE (WORD BYTE) RETURNS (WORD)
  53          error PROCEDURE (BYTE)
  54          field PROCEDURE RETURNS (WORD)
  55        
  56        GLOBAL
  57          etop BYTE := %FF
  58          exprstack ARRAY [10 ENT]
  59          extype BYTE := 1
  60          inptr PB
  61          relstack ARRAY [10 WORD]
  62          sp2 BYTE := %FF
  63          templong1 LW
  64          templong2 LW
  65          l1ptr PLW := #templong1
  66          l2ptr PLW := #templong2
  67        
  68        GLOBAL
  69          ! Pushes a long value on the operand stack exprstack (error %EC and extype 3 when it is full). !
  70          exprpush PROCEDURE (p PLW)
  71          ENTRY
  72   1        IF 10 - 1 <= etop ANDIF etop <> %FF THEN
  73   2          error(%EC)
  74   3          extype := 3
  75            ELSE
  76   4          etop += 1
  77   5          exprstack[etop].a := p^[0]
  78   6          exprstack[etop].b := p^[1]
  79            FI
  80   7      END exprpush
  81        
  82          ! Drops the top of exprstack. !
  83          pop PROCEDURE
  84          ENTRY
  85   1        etop -= 1
  86   2      END pop
  87        
  88          ! Sets the type of the top of exprstack. !
  89          markstack PROCEDURE (t BYTE)
  90          ENTRY
  91   1        exprstack[etop].c := t
  92   2      END markstack
  93        
  94          ! Pushes a symbol index on the stack relstack (error %EC and extype 3 when it is full). !
  95          push2 PROCEDURE (w WORD)
  96          ENTRY
  97   1        IF 10 - 1 <= sp2 ANDIF sp2 <> %FF THEN
  98   2          error(%EC)
  99   3          extype := 3
 100            ELSE
 101   4          sp2 += 1
 102   5          relstack[sp2] := w
 103            FI
 104   6      END push2
 105        
 106          ! Drops the top of relstack. !
 107          pop2 PROCEDURE
 108          ENTRY
 109   1        sp2 -= 1
 110   2      END pop2
 111        
 112          ! Whether the two symbols on top of relstack are defined in the same section (their difference is a constant); when
 113            they lie in different jump groups (grp) the jumps of that section are resolved first (jumpopt). !
 114          samesect PROCEDURE RETURNS (r BYTE)
 115          LOCAL
 116            s1 BYTE
 117            s2 BYTE
 118            g1 BYTE
 119            g2 BYTE
 120            p PSYM
 121          ENTRY
 122   1        r := TRUE
 123   2        p := symaddr(relstack[sp2])
 124   3        IF p^.attr AND 4 = 0 THEN
 125   4          r := 0
 126   5          RETURN
 127            FI
 128   6        s1 := BYTE p^.vhi
 129   7        g1 := p^.grp
 130   8        p := symaddr(relstack[sp2 - 1])
 131   9        IF p^.attr AND 4 = 0 THEN
 132  10          r := 0
 133  11          RETURN
 134            FI
 135  12        s2 := BYTE p^.vhi
 136  13        g2 := p^.grp
 137  14        IF s1 <> s2 THEN
 138  15          r := 0
 139  16          RETURN
 140            FI
 141  17        IF g1 <> g2 THEN jumpopt(s1) FI
 142  19      END samesect
 143        
 144          ! res := x op y for the operator codes of the postfix (%85 + %86 - %87 * %88 / %A9 MOD %A4 OR %A5 AND %AB XOR
 145            %CE %CF shifts, %CB negation and %AA NOT of y, %90 %98 %92 %93 %99 %9A the comparisons as -1 or 0), all on
 146            longs (longmath.p). !
 147          execop PROCEDURE (op BYTE, x PLW, y PLW, res PLW)
 148          LOCAL
 149            t LW
 150            p PLW
 151          ENTRY
 152   1        p := #t
 153   2        p^[0] := 0
 154   3        p^[1] := 0
 155   4        IF op
 156   5        CASE %CB THEN lneg(y, p)
 157   6        CASE %AA THEN lnot(y, p)
 158   7        CASE %87 THEN lmul(x, y, p)
 159   8        CASE %88 THEN ldiv(x, y, p)
 160   9        CASE %A9 THEN lmod(x, y, p)
 161  10        CASE %CF THEN lshr(x, y, p)
 162  11        CASE %CE THEN lshl(x, y, p)
 163  12        CASE %A5 THEN land(x, y, p)
 164  13        CASE %85 THEN ladd(x, y, p)
 165  14        CASE %86 THEN lsub(x, y, p)
 166  15        CASE %A4 THEN lor(x, y, p)
 167  16        CASE %AB THEN lxor(x, y, p)
 168            CASE %93 THEN
 169  17          p^[1] := WORD lgt(x, y)
 170  18          p^[0] := p^[1]
 171            CASE %92 THEN
 172  19          p^[1] := WORD llt(x, y)
 173  20          p^[0] := p^[1]
 174            CASE %9A THEN
 175  21          p^[1] := WORD lge(x, y)
 176  22          p^[0] := p^[1]
 177            CASE %99 THEN
 178  23          p^[1] := WORD lle(x, y)
 179  24          p^[0] := p^[1]
 180            CASE %90 THEN
 181  25          p^[1] := WORD leq(x, y)
 182  26          p^[0] := p^[1]
 183            CASE %98 THEN
 184  27          p^[1] := WORD lne(x, y)
 185  28          p^[0] := p^[1]
 186            FI
 187  29        res^[0] := p^[0]
 188  30        res^[1] := p^[1]
 189  31      END execop
 190        
 191          ! The address (vlo) of the symbol relstack[i] as a long into res. !
 192          getsymval PROCEDURE (res PLW, i BYTE)
 193          LOCAL
 194            p PSYM
 195          ENTRY
 196   1        p := symaddr(relstack[i])
 197   2        res^[0] := 0
 198   3        res^[1] := p^.vlo
 199   4      END getsymval
 200        
 201          ! Applies the operator at inptr when the right operand is a symbol (type 2): a difference or comparison of two
 202            symbols of the same section gives a constant; anything else makes the expression invalid (extype 3). !
 203          topisrel PROCEDURE
 204          LOCAL
 205            ok BYTE
 206            unused WORD
 207          ENTRY
 208   1        IF inptr^ = %CB ORIF inptr^ = %AA THEN
 209   2          extype := 3
 210   3          RETURN
 211            FI
 212   4        IF exprstack[etop - 1].c
 213            CASE 2 THEN
 214   5          IF inptr^
 215              CASE %86 %93 %92 %9A %99 %90 %98 THEN
 216   6            ok := samesect
 217   7            IF ok = 0 THEN
 218   8              extype := 3
 219   9              RETURN
 220                FI
 221  10            getsymval(l2ptr, sp2)
 222  11            getsymval(l1ptr, sp2 - 1)
 223  12            execop(inptr^, l1ptr, l2ptr, l1ptr)
 224  13            pop2
 225  14            pop2
 226  15            pop
 227  16            pop
 228  17            IF sp2 = %FF THEN extype := 1 FI
 229  19            exprpush(l1ptr)
 230  20            markstack(0)
 231  21            inptr := INC inptr
 232              ELSE
 233  22            extype := 3
 234              FI
 235            CASE 0 THEN
 236  23          IF inptr^ <> %85 THEN
 237  24            extype := 3
 238  25            RETURN
 239              FI
 240  26          execop(inptr^, PLW (#exprstack[etop - 1]), PLW (#exprstack[etop]), l1ptr)
 241  27          pop
 242  28          pop
 243  29          exprpush(l1ptr)
 244  30          markstack(1)
 245  31          inptr := INC inptr
 246            CASE 1 THEN
 247  32          IF inptr^
 248              CASE %86 %93 %92 %9A %99 %90 %98 THEN
 249  33            ok := samesect
 250  34            IF ok = 0 THEN
 251  35              extype := 3
 252  36              RETURN
 253                FI
 254  37            getsymval(l1ptr, sp2 - 1)
 255  38            execop(%85, l1ptr, PLW (#exprstack[etop - 1]), l1ptr)
 256  39            getsymval(l2ptr, sp2)
 257  40            execop(inptr^, l1ptr, l2ptr, l1ptr)
 258  41            pop2
 259  42            pop2
 260  43            pop
 261  44            pop
 262  45            IF sp2 = %FF THEN extype := 1 FI
 263  47            exprpush(l1ptr)
 264  48            markstack(0)
 265  49            inptr := INC inptr
 266              ELSE
 267  50            extype := 3
 268              FI
 269            FI
 270  51      END topisrel
 271        
 272          ! Applies the operator at inptr when the right operand is a constant (type 0): unary operators, constant op
 273            constant, symbol or relocatable plus or minus a constant (type 1). !
 274          topisnum PROCEDURE
 275          LOCAL
 276            unused1 WORD
 277            unused2 WORD
 278          ENTRY
 279   1        IF inptr^ = %CB ORIF inptr^ = %AA THEN
 280   2          execop(inptr^, PLW (#exprstack[etop]), PLW (#exprstack[etop]), l1ptr)
 281   3          pop
 282   4          exprpush(l1ptr)
 283   5          inptr := INC inptr
 284            ELSE
 285   6          IF exprstack[etop - 1].c
 286              CASE 2 THEN
 287   7            IF inptr^
 288                CASE %85 %86 %CB %AA THEN
 289   8              execop(inptr^, PLW (#exprstack[etop - 1]), PLW (#exprstack[etop]), l1ptr)
 290   9              pop
 291  10              pop
 292  11              exprpush(l1ptr)
 293  12              markstack(1)
 294  13              inptr := INC inptr
 295                ELSE
 296  14              extype := 3
 297                FI
 298              CASE 0 THEN
 299  15            execop(inptr^, PLW (#exprstack[etop - 1]), PLW (#exprstack[etop]), l1ptr)
 300  16            pop
 301  17            pop
 302  18            exprpush(l1ptr)
 303  19            inptr := INC inptr
 304              CASE 1 THEN
 305  20            IF inptr^
 306                CASE %85 %86 %CB %AA THEN
 307  21              execop(inptr^, PLW (#exprstack[etop - 1]), PLW (#exprstack[etop]), l1ptr)
 308  22              pop
 309  23              pop
 310  24              exprpush(l1ptr)
 311  25              markstack(1)
 312  26              inptr := INC inptr
 313                ELSE
 314  27              extype := 3
 315                FI
 316              FI
 317            FI
 318  28      END topisnum
 319        
 320          ! Applies the operator at inptr when the right operand is relocatable (type 1): only differences and comparisons
 321            within one section, as topisrel. !
 322          topisnumx PROCEDURE
 323          LOCAL
 324            ok BYTE
 325            unused WORD
 326          ENTRY
 327   1        IF inptr^ = %CB ORIF inptr^ = %AA THEN
 328   2          extype := 3
 329   3          RETURN
 330            FI
 331   4        IF exprstack[etop - 1].c
 332            CASE 2 THEN
 333   5          IF inptr^
 334              CASE %86 %93 %92 %9A %99 %90 %98 THEN
 335   6            ok := samesect
 336   7            IF ok = 0 THEN
 337   8              extype := 3
 338   9              RETURN
 339                FI
 340  10            getsymval(l2ptr, sp2)
 341  11            execop(%85, l2ptr, PLW (#exprstack[etop]), l2ptr)
 342  12            getsymval(l1ptr, sp2 - 1)
 343  13            execop(inptr^, l1ptr, l2ptr, l1ptr)
 344  14            pop2
 345  15            pop2
 346  16            pop
 347  17            pop
 348  18            IF sp2 = %FF THEN extype := 1 FI
 349  20            exprpush(l1ptr)
 350  21            markstack(0)
 351  22            inptr := INC inptr
 352              ELSE
 353  23            extype := 3
 354              FI
 355            CASE 0 THEN
 356  24          IF inptr^ <> %85 THEN
 357  25            extype := 3
 358  26            RETURN
 359              FI
 360  27          execop(inptr^, PLW (#exprstack[etop - 1]), PLW (#exprstack[etop]), l1ptr)
 361  28          pop
 362  29          pop
 363  30          exprpush(l1ptr)
 364  31          markstack(1)
 365  32          inptr := INC inptr
 366            CASE 1 THEN
 367  33          IF inptr^
 368              CASE %86 %93 %92 %9A %99 %90 %98 THEN
 369  34            ok := samesect
 370  35            IF ok = 0 THEN
 371  36              extype := 3
 372  37              RETURN
 373                FI
 374  38            getsymval(l1ptr, sp2 - 1)
 375  39            execop(%85, l1ptr, PLW (#exprstack[etop - 1]), l1ptr)
 376  40            getsymval(l2ptr, sp2)
 377  41            execop(%85, l2ptr, PLW (#exprstack[etop]), l2ptr)
 378  42            execop(inptr^, l1ptr, l2ptr, l1ptr)
 379  43            pop2
 380  44            pop2
 381  45            pop
 382  46            pop
 383  47            IF sp2 = %FF THEN extype := 1 FI
 384  49            exprpush(l1ptr)
 385  50            markstack(0)
 386  51            inptr := INC inptr
 387              ELSE
 388  52            extype := 3
 389              FI
 390            FI
 391  53      END topisnumx
 392        
 393          ! One step of evalexpr: TRUE at the end of the expression (%18 or opbufptr), else the reduction by the type of the top
 394            of exprstack. !
 395          reduce PROCEDURE RETURNS (done BYTE)
 396          LOCAL
 397            unused1 WORD
 398            unused2 WORD
 399          ENTRY
 400   1        done := 0
 401   2        IF inptr^ = %18 ORIF inptr = opbufptr THEN
 402   3          done := TRUE
 403            ELSE
 404   4          IF exprstack[etop].c
 405   5          CASE 2 THEN topisrel
 406   6          CASE 0 THEN topisnum
 407   7          CASE 1 THEN topisnumx
 408              FI
 409            FI
 410   8      END reduce
 411        
 412          ! Computes the postfix expression from inptr on with its stacks: %20 byte, %21 word, %22 long
 413            constants, %23 a symbol (aliases followed; a constant, a field offset, a label: its address when placed, else
 414            pushed as a symbol), %25 and %45 give up (extype %FF). extype: 1 a constant, 2 relocatable, 3 invalid, 4
 415            empty, %FF not computable in pass 1. !
 416          evalexpr PROCEDURE
 417          LOCAL
 418            done BYTE
 419            n WORD
 420            p PSYM
 421          ENTRY
 422   1        etop := %FF
 423   2        sp2 := %FF
 424   3        extype := 4
 425   4        IF inptr^ = %17 THEN inptr := INC inptr FI
 426            DO
 427   6          IF inptr^
 428              CASE %45 %25 THEN
 429   7            extype := %FF
 430   8            EXIT
 431              CASE %21 THEN
 432   9            inptr := INC inptr
 433  10            templong1[0] := 0
 434  11            templong1[1] := 256 * WORD inptr^
 435  12            inptr := INC inptr
 436  13            templong1[1] += WORD inptr^
 437  14            exprpush(#templong1)
 438  15            markstack(0)
 439  16            IF extype = 4 THEN extype := 1 FI
 440  18            inptr := INC inptr
 441              CASE %20 THEN
 442  19            inptr := INC inptr
 443  20            templong1[0] := 0
 444  21            templong1[1] := WORD inptr^
 445  22            exprpush(#templong1)
 446  23            markstack(0)
 447  24            IF extype = 4 THEN extype := 1 FI
 448  26            inptr := INC inptr
 449              CASE %22 THEN
 450  27            inptr := INC inptr
 451  28            templong1[0] := 256 * WORD inptr^
 452  29            inptr := INC inptr
 453  30            templong1[0] += WORD inptr^
 454  31            inptr := INC inptr
 455  32            templong1[1] := 256 * WORD inptr^
 456  33            inptr := INC inptr
 457  34            templong1[1] += WORD inptr^
 458  35            exprpush(#templong1)
 459  36            markstack(0)
 460  37            IF extype = 4 THEN extype := 1 FI
 461  39            inptr := INC inptr
 462              CASE %23 THEN
 463  40            inptr := INC inptr
 464  41            n := 256 * WORD inptr^
 465  42            inptr := INC inptr
 466  43            n += WORD inptr^
 467  44            p := symaddr(n)
 468  45            IF p^.attr AND 4 = 0 THEN extype := %FF FI
 469                DO
 470  47              IF p^.kind
 471                  CASE %6F %71 %6C %6E %6D %70 %72 THEN
 472  48                n := p^.vlo
 473  49                p := symaddr(p^.vlo)
 474  50                REPEAT
 475                  FI
 476  51              IF p^.kind
 477                  CASE %66 THEN
 478  52                exprpush(PLW (#p^.vhi))
 479  53                markstack(0)
 480  54                IF extype = 4 THEN extype := 1 FI
 481                  CASE %69 %6A THEN
 482  56                p := symaddr(p^.vhi)
 483  57                templong1[0] := 0
 484  58                templong1[1] := p^.vlo
 485  59                exprpush(#templong1)
 486  60                markstack(0)
 487  61                IF extype = 4 THEN extype := 1 FI
 488                  CASE %6B THEN
 489  63                IF p^.attr AND 1 <> 0 THEN
 490  64                  jumpopt(BYTE p^.vhi)
 491  65                  p := symaddr(n)
 492  66                  templong1[0] := 0
 493  67                  templong1[1] := p^.vlo
 494  68                  exprpush(#templong1)
 495  69                  markstack(0)
 496  70                  IF extype = 4 THEN extype := 1 FI
 497                    ELSE
 498  72                  push2(n)
 499  73                  templong1[0] := 0
 500  74                  templong1[1] := 0
 501  75                  exprpush(#templong1)
 502  76                  markstack(2)
 503  77                  IF extype <> %FF THEN extype := 2 FI
 504                    FI
 505                  FI
 506  79              EXIT
 507                OD
 508  79            inptr := INC inptr
 509              ELSE
 510  80            done := reduce
 511  81            IF done <> 0 ORIF extype = 4 ORIF extype = 3 THEN EXIT FI
 512              FI
 513  82          IF inptr = opbufptr THEN EXIT FI
 514            OD
 515  83      END evalexpr
 516        
 517          ! Parses a term: primaries joined by * / MOD AND and the shifts, the operators written behind their operands. !
 518          term PROCEDURE RETURNS (r BYTE)
 519          LOCAL
 520            op BYTE
 521          ENTRY
 522   1        r := primary
 523   2        IF r <> 0 THEN
 524              DO
 525   3            op := tok
 526   4            IF op
 527                CASE %87 %88 %A9 %A5 %CE %CF THEN
 528   5              advance
 529   6              r := primary
 530   7              putb(op)
 531   8              oprexprflag := TRUE
 532                ELSE
 533   9              EXIT
 534                FI
 535              OD
 536            FI
 537   9      END term
 538        
 539          ! Parses a sum: terms joined by + - OR XOR. !
 540          sum PROCEDURE RETURNS (r BYTE)
 541          LOCAL
 542            op BYTE
 543          ENTRY
 544   1        r := term
 545   2        IF r <> 0 THEN
 546              DO
 547   3            op := tok
 548   4            IF op
 549                CASE %85 %86 %A4 %AB THEN
 550   5              advance
 551   6              r := term
 552   7              putb(op)
 553   8              oprexprflag := TRUE
 554                ELSE
 555   9              EXIT
 556                FI
 557              OD
 558            FI
 559   9      END sum
 560        
 561          ! Parses a relation: sums joined by the comparisons. !
 562          relation PROCEDURE RETURNS (r BYTE)
 563          LOCAL
 564            op BYTE
 565          ENTRY
 566   1        r := sum
 567   2        IF r <> 0 THEN
 568              DO
 569   3            op := tok
 570   4            IF op
 571                CASE %90 %98 %93 %92 %9A %99 THEN
 572   5              advance
 573   6              r := sum
 574   7              putb(op)
 575   8              oprexprflag := TRUE
 576                ELSE
 577   9              EXIT
 578                FI
 579              OD
 580            FI
 581   9      END relation
 582        
 583          ! Parses an expression; a leading %D8 or %D9 (segment or offset of an address, segmented only: else warning %AA)
 584            is written in front of its own %17. !
 585          oprexpr PROCEDURE RETURNS (r BYTE)
 586          ENTRY
 587   1        IF tok = %D8 ORIF tok = %D9 THEN
 588   2          IF segmode <> %FF THEN eolerror(%AA) FI
 589   4          opbufptr := PB (lastopbufptr)
 590   5          putb(tok)
 591   6          lastopbufptr := WORD opbufptr
 592   7          putb(%17)
 593   8          advance
 594            FI
 595   9        r := relation
 596  10      END oprexpr
 597        
 598          ! Parses an expression into opbuffer from opbufptr on and computes it: 1 and the value in res when it is a constant,
 599            else %FF. !
 600          evaluate PROCEDURE (res PLW) RETURNS (r BYTE)
 601          ENTRY
 602   1        inptr := opbufptr
 603   2        r := oprexpr
 604   3        IF r <> 0 THEN
 605   4          evalexpr
 606   5          IF extype = 1 THEN
 607   6            res^[0] := exprstack[etop].a
 608   7            res^[1] := exprstack[etop].b
 609   8            r := extype
 610              ELSE
 611   9            r := %FF
 612              FI
 613            ELSE
 614  10          r := %FF
 615            FI
 616  11      END evaluate
 617        
 618          ! evaluate from the start of opbuffer. !
 619          constexpr PROCEDURE (res PLW) RETURNS (r BYTE)
 620          ENTRY
 621   1        opbufptr := #opbuffer[0]
 622   2        r := evaluate(res)
 623   3      END constexpr
 624        
 625          ! evaluate behind the bytes already in opbuffer and removes the expression again. !
 626          speconstexpr PROCEDURE (res PLW) RETURNS (r BYTE)
 627          LOCAL
 628            save PB
 629          ENTRY
 630   1        save := opbufptr
 631   2        r := evaluate(res)
 632   3        opbufptr := save
 633   4      END speconstexpr
 634        
 635          ! Parses an operand expression into opbuffer (enclosed in %17 .. %18 when it needs a record): ok (TRUE: a symbol
 636            plus a constant), the symbol and the constant hi:lo. !
 637          operand3 PROCEDURE RETURNS (ok BYTE, sym WORD, hi WORD, lo WORD)
 638          ENTRY
 639   1        opbufptr := #opbuffer[0]
 640   2        lastopbufptr := WORD opbufptr
 641   3        putb(%17)
 642   4        inptr := opbufptr
 643   5        oprexprflag := 0
 644   6        ok := oprexpr
 645   7        IF ok <> 0 THEN
 646   8          evalexpr
 647   9          IF extype <> 3 THEN
 648  10            IF sp2 = 0 THEN
 649  11              sym := relstack[sp2]
 650  12              ok := TRUE
 651                FI
 652  13            IF etop = 0 THEN
 653  14              hi := exprstack[etop].a
 654  15              lo := exprstack[etop].b
 655                ELSE
 656  16              hi := 0
 657  17              lo := 0
 658                FI
 659              ELSE
 660  18            ok := 0
 661              FI
 662            FI
 663  19        IF oprexprflag = %FF THEN
 664  20          putb(%18)
 665  21          oprexprflag := 0
 666            ELSE
 667  22          deloprbyte
 668            FI
 669  23      END operand3
 670        
 671          ! The offset of [index, ...] behind a name of the array type t (index times size per dimension; error %67 when t
 672            is not an array, %72 when an index is not a constant), and of the selectors behind it. !
 673          offset PROCEDURE (t WORD) RETURNS (r WORD)
 674          LOCAL
 675            v LW
 676            ok BYTE
 677            p PSYM
 678            size WORD
 679          ENTRY
 680   1        r := 0
 681   2        IF t < %F2 THEN
 682   3          error(%67)
 683   4          RETURN
 684            FI
 685   5        p := symaddr(t)
 686            DO
 687   6          IF p^.kind <> %78 THEN EXIT FI
 688   7          p := symaddr(p^.vlo)
 689            OD
 690   8        IF p^.kind <> %76 THEN
 691   9          error(%67)
 692  10          RETURN
 693            FI
 694  11        size := getsize(p^.vhi, 0)
 695  12        p := symaddr(p^.vlo)
 696  13        advance
 697            DO
 698  14          ok := speconstexpr(#v)
 699  15          IF ok = %FF THEN
 700  16            error(%72)
 701  17            EXIT
 702              FI
 703  18          IF p^.vlo = 0 THEN
 704  19            IF tok <> %8C THEN
 705  20              error(%72)
 706  21              EXIT
 707                FI
 708  22            r += v[1] * size
 709  23            EXIT
 710              FI
 711  24          p := symaddr(p^.vlo)
 712  25          r += p^.vhi * v[1] * size
 713            OD
 714  26        advance
 715  27        IF tok = %8D THEN
 716  28          r += field
 717            ELSE
 718  29          IF tok = %8B THEN
 719  30            p := symaddr(t)
 720  31            r += offset(p^.vhi)
 721              FI
 722            FI
 723  32      END offset
 724        END expr
