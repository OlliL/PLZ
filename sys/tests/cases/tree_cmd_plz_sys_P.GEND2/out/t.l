plzsys 0.00                              
   1        ! P.GEND2.p: /usr/bin/plzsys 0x0838..0x1452 (PLZ/SYS), its data 0x00dc..0x019e: the end of the Z code file, the
   2          records for the debugger (types, names, line numbers) and the emission of code bytes into codebuf !
   3        
   4        gend2 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          U80 := 0
   9          BBYTE := 1
  10          OINTERN := 1
  11          U8000S := 1
  12          OEXTERN := 2
  13          OPARM := 4
  14          BINT := 5
  15          OLOCAL := 6
  16          BPTR := 7
  17          ORESULT := 7
  18          BARRAY := 8
  19          OCONST := 8
  20          BRECORD := 9
  21          BPROC := %0A
  22        
  23        TYPE
  24          PB ^BYTE
  25          POBJ ^OBJ
  26          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  27        
  28        EXTERNAL
  29          recinit PROCEDURE
  30          putb PROCEDURE (BYTE)
  31          putw PROCEDURE (WORD)
  32          putrec PROCEDURE
  33          flushrun PROCEDURE
  34          dataspace PROCEDURE (WORD)
  35          errorp PROCEDURE (BYTE)
  36          empty1 PROCEDURE
  37          empty3 PROCEDURE
  38          put PROCEDURE (BYTE PB WORD)
  39          seekz PROCEDURE (WORD)
  40          copytmp PROCEDURE (BYTE BYTE)
  41          addstmt PROCEDURE (WORD WORD)
  42          delstmt PROCEDURE (WORD WORD)
  43          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  44          roottype PROCEDURE (POBJ) RETURNS (POBJ)
  45          putdec PROCEDURE (BYTE PB)
  46          subptr PROCEDURE (PB PB) RETURNS (WORD)
  47          trace PROCEDURE (BYTE)
  48          putproctab PROCEDURE
  49          rcglobal BYTE
  50          rcextern BYTE
  51          rcintern BYTE
  52          rcdebug BYTE
  53          lenpos WORD
  54          tabpos WORD
  55          datlpos WORD
  56          codlpos WORD
  57          stmt0 WORD
  58          lin0 WORD
  59          pc WORD
  60          leftpc WORD
  61          file BYTE
  62          prev_jp BYTE
  63          warned BYTE
  64          leftptr PB
  65          nerrors WORD
  66          machine BYTE
  67          debug BYTE
  68          debugcon BYTE
  69          tracing BYTE
  70          objfirst POBJ
  71          lumsg BYTE
  72          luz BYTE
  73          lutmp BYTE
  74          lineno WORD
  75          codeptr PB
  76          casestk PB
  77          lhsbuf ARRAY [99 BYTE]
  78          codebuf ARRAY [1000 BYTE]
  79          codesize WORD
  80          datasize WORD
  81          proctabsize WORD
  82        
  83        INTERNAL
  84          sccsid ARRAY [* BYTE] := '@[$]P.GEND2.p%T1.1 11/05/81 10:12:52 - 87wega3.2c.%00'
  85        
  86        GLOBAL
  87          stmt_num WORD := 1  ! the number of the next statement !
  88        
  89        INTERNAL
  90          basecode ARRAY [7 WORD] := [0 2 6 %0A 4 8 %0C]  ! the debugger codes of the types BBYTE .. BLINT !
  91          tyrec BYTE  ! the record of a type (puttype): its code !
  92          tylen BYTE  ! its length !
  93          tynum WORD  ! the number of the type !
  94          tyval WORD
  95          tyclass ARRAY [2 BYTE]
  96          tytype WORD
  97          lnrec BYTE  ! the record of line numbers (putline) !
  98          lnlen BYTE := 7
  99          lnone WORD
 100          lnzero WORD
 101          lntag ARRAY [2 BYTE] := [%52 0]
 102          lines ARRAY [10 ARRAY [2 WORD]]  ! from 1: position and statement !
 103          nlines BYTE
 104          y0159 ARRAY [1 BYTE]
 105          nmrec BYTE  ! the record of a name (putsym): its code !
 106          nmlen BYTE  ! its length !
 107          nmsect WORD  ! its section !
 108          nmval WORD  ! its value !
 109          nmclass ARRAY [2 BYTE]
 110          nmtype WORD  ! the code of its type !
 111          nmsectp PB := PB #nmsect  ! the first byte of nmsect !
 112          exrec BYTE  ! the record of an EXTERNAL name !
 113          exlen BYTE
 114          extype WORD
 115          underex BYTE := '_'  ! the _ before an external name !
 116          undersy BYTE := '_'  ! the _ before a name of a section !
 117        
 118        GLOBAL
 119        
 120          ! The end record, the code on an even address before it. !
 121          endmodule PROCEDURE
 122          ENTRY
 123   1        empty3
 124   2        IF machine = U80 THEN
 125   3          flushrun
 126   4          putb(%FF)
 127            ELSE
 128   5          IF datasize AND 1 <> 0 THEN
 129   6            dataspace(1)
 130   7            datasize += 1
 131              FI
 132   8          flushrun
 133   9          putb(%0F)
 134  10          putb(1)
 135            FI
 136  11        putrec
 137  12      END endmodule
 138        
 139        INTERNAL
 140        
 141          ! The end of the data: rounds codesize up to an even number. !
 142          enddata PROCEDURE
 143          ENTRY
 144   1        empty3
 145   2        flushrun
 146   3        IF machine = U80 THEN
 147   4          putw(%3BFF)
 148            ELSE
 149   5          IF codesize AND 1 <> 0 THEN
 150   6            putb(%20)
 151   7            putb(%39)
 152   8            codesize += 1
 153              FI
 154   9          putb(3)
 155            FI
 156  10        putrec
 157  11      END enddata
 158        
 159          ! Writes w at the position pos of the file. !
 160          patch PROCEDURE (pos WORD, w WORD)
 161          ENTRY
 162   1        seekz(pos)
 163   2        recinit
 164   3        putw(w)
 165   4        putrec
 166   5      END patch
 167        
 168        GLOBAL
 169        
 170          ! Whether a + b exceeds a word. !
 171          overflow PROCEDURE (a WORD, b WORD) RETURNS (r BYTE)
 172          ENTRY
 173   1        IF a + b < a THEN
 174   2          r := 1
 175            ELSE
 176   3          r := 0
 177            FI
 178   4      END overflow
 179        
 180          ! The procedure table, the code from the temporary file, then the sizes in the head. !
 181          finish PROCEDURE
 182          ENTRY
 183   1        empty3
 184   2        empty1
 185   3        putproctab
 186   4        copytmp(luz, lutmp)
 187   5        enddata
 188   6        codesize += proctabsize
 189   7        IF machine = U80 THEN
 190   8          seekz(3)
 191   9          putw(datasize)
 192  10          putw(codesize)
 193  11          putw(proctabsize)
 194  12          putrec
 195            ELSE
 196  13          IF machine = U8000S THEN
 197  14            seekz(lenpos - 2)
 198  15            IF overflow(datasize, codesize) = 1 THEN
 199  16              putw(1)
 200                ELSE
 201  17              putw(0)
 202                FI
 203              ELSE
 204  18            seekz(lenpos)
 205              FI
 206  19          putw(datasize + codesize)
 207  20          putrec
 208  21          patch(tabpos, proctabsize)
 209  22          patch(datlpos, datasize)
 210  23          patch(codlpos, codesize)
 211            FI
 212  24      END finish
 213        
 214        INTERNAL
 215        
 216          ! The head of a line number record. !
 217          putlines PROCEDURE
 218          ENTRY
 219   1        put(luz, #lnrec, 1)
 220   2        put(luz, #lnlen, 1)
 221   3        put(luz, PB #lnone, 2)
 222   4        put(luz, PB #lnzero, 2)
 223   5        put(luz, #lntag[0], 1)
 224   6      END putlines
 225        
 226          ! The record of a type. !
 227          puttype PROCEDURE
 228          ENTRY
 229   1        put(luz, #tyrec, 1)
 230   2        put(luz, #tylen, 1)
 231   3        put(luz, PB #tynum, 2)
 232   4        put(luz, PB #tyval, 2)
 233   5        put(luz, #tyclass[0], 1)
 234   6        put(luz, PB #tytype, 2)
 235   7      END puttype
 236        
 237          ! The lines of a line number record. !
 238          putlntab PROCEDURE
 239          ENTRY
 240   1        put(luz, PB #lines[1][0], 4 * WORD nlines)
 241   2      END putlntab
 242        
 243          ! The record of a name. !
 244          putsym PROCEDURE
 245          ENTRY
 246   1        put(luz, #nmrec, 1)
 247   2        put(luz, #nmlen, 1)
 248   3        put(luz, PB #nmsect, 2)
 249   4        put(luz, PB #nmval, 2)
 250   5        put(luz, #nmclass[0], 1)
 251   6        put(luz, PB #nmtype, 2)
 252   7      END putsym
 253        
 254          ! The record of an external name. !
 255          putext PROCEDURE
 256          ENTRY
 257   1        put(luz, #exrec, 1)
 258   2        put(luz, #exlen, 1)
 259   3        put(luz, PB #extype, 2)
 260   4      END putext
 261        
 262        GLOBAL
 263        
 264          ! w with its high byte at the lower address (on the U8000 w itself). !
 265          msbfirst PROCEDURE (w WORD) RETURNS (r WORD)
 266          LOCAL
 267            p PB
 268          ENTRY
 269   1        p := PB #r
 270   2        p^ := BYTE (w / %0100)
 271   3        p := INC p
 272   4        p^ := BYTE w
 273   5      END msbfirst
 274        
 275          ! The record codes of the U80 and those of the records. !
 276          setcodes PROCEDURE
 277          ENTRY
 278   1        IF machine = U80 THEN
 279   2          rcdebug := %0D
 280   3          rcintern := %0E
 281   4          rcglobal := %0F
 282   5          rcextern := %10
 283            FI
 284   6        tyrec := rcdebug
 285   7        lnrec := rcintern
 286   8        exrec := rcextern
 287   9      END setcodes
 288        
 289          ! Statement n starts at pc; a full table or the last statement (%8000) writes the record. !
 290          addline PROCEDURE (n WORD, pc WORD)
 291          ENTRY
 292   1        nlines += 1
 293   2        lines[nlines][0] := msbfirst(pc + codesize)
 294   3        IF nlines >= 9 ORIF n AND %8000 <> 0 THEN
 295   4          lnone := msbfirst(1)
 296   5          lnlen := 7 - 2 + 4 * nlines
 297   6          lntag[0] := BYTE (n AND %8000 / %0800) + %52
 298   7          putlines
 299   8          putlntab
 300   9          nlines := 0
 301            FI
 302  10      END addline
 303        
 304          ! A new statement gets its number; f %8000: the last one of a procedure. !
 305          newstmt PROCEDURE (f WORD)
 306          ENTRY
 307   1        IF debug = 1 THEN
 308   2          IF stmt0 = %FFFF THEN
 309   3            stmt0 := stmt_num
 310   4            stmt_num += 1
 311              ELSE
 312   5            delstmt(stmt0, lin0)
 313              FI
 314   6          lin0 := lineno
 315   7          addstmt(stmt0, lin0)
 316   8          stmt0 := stmt0 OR f
 317            FI
 318   9      END newstmt
 319        
 320        INTERNAL
 321        
 322          ! The number of a type: its place in objtab + 100. !
 323          typenum PROCEDURE (t PB) RETURNS (r WORD)
 324          ENTRY
 325   1        r := subptr(t, PB objfirst) / %0A + %64
 326   2      END typenum
 327        
 328          ! The code of a type for the debugger: a basic type (pointers to them one more) or typenum. !
 329          typecode PROCEDURE (t POBJ) RETURNS (r WORD)
 330          LOCAL
 331            b BYTE
 332            o POBJ
 333          ENTRY
 334   1        IF t^.kind = OCONST THEN
 335   2          r := 0
 336            ELSE
 337   3          o := roottype(t)
 338   4          r := typenum(PB o)
 339   5          b := basetype(o)
 340   6          IF b
 341              CASE BPTR THEN
 342   7            b := basetype(o^.link)
 343   8            IF b >= BBYTE ANDIF b <= BINT THEN r := basecode[b] + 1 FI
 344              CASE BPROC THEN
 345  10            r := %2C
 346              ELSE
 347  11            IF b < BPTR THEN r := basecode[b] FI
 348              FI
 349            FI
 350  13      END typecode
 351        
 352          ! The type of a procedure name: the sizes of its parameters and results. !
 353          proctype PROCEDURE (p POBJ) RETURNS (r WORD)
 354          LOCAL
 355            nin WORD
 356            nout WORD
 357            o POBJ
 358          ENTRY
 359   1        IF basetype(p) = BPROC THEN
 360   2          o := p^.link
 361   3          nin := 0
 362   4          nout := 0
 363              DO
 364   5            IF o = NIL THEN EXIT FI
 365   6            IF o^.kind = OPARM THEN
 366   7              nin += o^.typ^.val
 367                ELSE
 368   8              IF o^.kind = ORESULT THEN nout += o^.typ^.val FI
 369                FI
 370  10            o := o^.link
 371              OD
 372  11          IF nin > %7F THEN nin := %7F FI
 373  13          IF nout > %7F THEN nout := %7F FI
 374  15          r := nin * %80 + %C000 + nout
 375            ELSE
 376  16          r := typecode(p)
 377  17          IF r > %37 THEN
 378  18            r := p^.typ^.val
 379  19            IF r > %3FFF THEN r := %3FFF FI
 380  21            r += %4000
 381              FI
 382            FI
 383  22      END proctype
 384        
 385        GLOBAL
 386        
 387          ! The records of a type: pointer, record with its fields, array with its dimensions. !
 388          dbgtype PROCEDURE (t POBJ, class BYTE)
 389          LOCAL
 390            dim POBJ
 391            w WORD
 392          ENTRY
 393   1        IF debug <> 0 THEN
 394   2          tynum := msbfirst(typenum(PB t))
 395   3          tyclass[0] := class
 396   4          IF basetype(t)
 397              CASE BPTR THEN
 398   5            tytype := typecode(t^.link)
 399   6            IF tytype > %0C ORIF tytype AND 1 <> 0 THEN
 400   7              tytype := msbfirst(tytype)
 401   8              tylen := 7
 402   9              tyclass[0] += %41
 403  10              puttype
 404                FI
 405              CASE BRECORD THEN
 406  11            tyclass[0] += %21
 407                DO
 408  12              t := t^.link
 409  13              IF t = NIL THEN EXIT FI
 410  14              tylen := t^.id^ + 7
 411  15              tyval := msbfirst(t^.val)
 412  16              tytype := msbfirst(typecode(t^.typ))
 413  17              puttype
 414  18              put(luz, INC t^.id, WORD t^.id^)
 415                OD
 416              CASE BARRAY THEN
 417  19            t := t^.link
 418  20            dim := t
 419  21            tyclass[0] += %31
 420  22            tyval := msbfirst(dim^.typ^.val)
 421  23            tytype := msbfirst(typecode(dim^.typ))
 422  24            tylen := 7
 423                DO
 424  25              IF dim = NIL THEN EXIT FI
 425  26              tylen += 2
 426  27              dim := dim^.link
 427                OD
 428  28            puttype
 429  29            dim := t
 430                DO
 431  30              IF dim = NIL THEN EXIT FI
 432  31              w := msbfirst(dim^.val)
 433  32              put(luz, PB #w, 2)
 434  33              dim := dim^.link
 435                OD
 436              FI
 437            FI
 438  34      END dbgtype
 439        
 440          ! The record of a name, also the EXTERNAL and GLOBAL names the loader needs. !
 441          dbgsym PROCEDURE (o POBJ)
 442          LOCAL
 443            id PB
 444            under BYTE
 445          ENTRY
 446   1        trace(%F7)
 447   2        under := 0
 448   3        id := o^.id
 449   4        nmsect := 0
 450   5        nmval := o^.val
 451   6        nmtype := typecode(o)
 452   7        nmlen := id^ + 7
 453   8        IF o^.kind
 454            CASE OGLOBAL THEN
 455   9          nmrec := rcglobal
 456  10          nmclass[0] := 0
 457  11          IF nmtype = %2C THEN nmsect := msbfirst(1) FI
 458  13          IF machine <> U80 THEN nmtype := proctype(o) FI
 459  15          IF machine <> U80 THEN
 460  16            under := 1
 461  17            nmlen += 1
 462              FI
 463            CASE OEXTERN THEN
 464  18          IF machine <> U80 THEN nmtype := proctype(o) FI
 465  20          extype := msbfirst(nmtype)
 466  21          exlen := id^ + 2 + 1
 467  22          putext
 468  23          put(luz, #underex, 1)
 469  24          put(luz, INC id, WORD id^)
 470  25          RETURN
 471            CASE OCONST THEN
 472  26          IF debugcon = 0 THEN RETURN FI
 473  27          nmrec := rcdebug
 474  28          nmclass[0] := 1
 475            ELSE
 476  29          IF debug = 0 ANDIF nmtype <> %2C THEN RETURN FI
 477  30          nmrec := rcdebug
 478  31          nmclass[0] := 2
 479  32          IF o^.kind
 480              CASE OINTERN THEN
 481  33            nmrec := rcintern
 482  34            nmclass[0] := 1
 483  35            IF nmtype = %2C THEN nmsect := msbfirst(1) FI
 484              CASE OLOCAL THEN
 485  37            nmsectp^ := 2
 486              CASE ORESULT THEN
 487  38            nmsectp^ := 1
 488              CASE OPARM THEN
 489              ELSE
 490  39            errorp(249)
 491              FI
 492            FI
 493  40        nmtype := msbfirst(nmtype)
 494  41        nmval := msbfirst(nmval)
 495  42        putsym
 496  43        IF under = 1 THEN put(luz, #undersy, 1) FI
 497  45        put(luz, INC id, WORD id^)
 498  46      END dbgsym
 499        
 500          ! A byte of Z code: into codebuf, or into lhsbuf while the left side of an assignment is read (file 0); code behind
 501            a jump is dropped (warning 8 once). !
 502          putz PROCEDURE (b BYTE)
 503          ENTRY
 504   1        empty3
 505   2        IF tracing = 1 THEN putdec(lumsg, PB (WORD b)) FI
 506   4        IF prev_jp <> 1 THEN
 507   5          warned := 1
 508   6          IF file = 0 THEN
 509   7            leftptr^ := b
 510   8            leftptr := INC leftptr
 511   9            IF #lhsbuf[%64] = leftptr THEN
 512  10              errorp(233)
 513  11              leftptr := #lhsbuf[0]
 514                FI
 515  12            leftpc += 1
 516              ELSE
 517  13            codeptr^ := b
 518  14            codeptr := INC codeptr
 519  15            IF codeptr >= casestk THEN
 520  16              errorp(232)
 521  17              codeptr := #codebuf[1]
 522                FI
 523  18            pc += 1
 524              FI
 525            ELSE
 526  19          IF warned = 1 THEN
 527  20            IF nerrors = 0 THEN errorp(8) FI
 528  22            warned := 0
 529              FI
 530            FI
 531  23      END putz
 532        
 533          ! A word of Z code. !
 534          putzw PROCEDURE (w WORD)
 535          LOCAL
 536            hi BYTE
 537            lo BYTE
 538          ENTRY
 539   1        empty3
 540   2        hi := BYTE (w / %0100)
 541   3        lo := BYTE w
 542   4        putz(hi)
 543   5        putz(lo)
 544   6      END putzw
 545        
 546          ! A number: below %80 one byte, else two with bit 15. !
 547          putzn PROCEDURE (n WORD)
 548          ENTRY
 549   1        IF n < %80 THEN
 550   2          putz(BYTE n)
 551            ELSE
 552   3          putzw(n OR %8000)
 553            FI
 554   4      END putzn
 555        
 556        END gend2
