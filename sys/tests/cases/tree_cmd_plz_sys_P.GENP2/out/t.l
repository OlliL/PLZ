plzsys 0.00                              
   1        ! P.GENP2.p: /usr/bin/plzsys 0x1dc0..0x28ba (PLZ/SYS), its data 0x02ec..0x03d8: the codes of variables, operators and
   2          calls: a load or store takes the address code before it back and becomes one code with the address !
   3        
   4        genp2 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          BBYTE := 1
   9          OINTERN := 1
  10          BWORD := 2
  11          OEXTERN := 2
  12          BLONG := 3
  13          BSHORT := 4
  14          BINT := 5
  15          PLUS := 5
  16          BLINT := 6
  17          MINUS := 6
  18          BPTR := 7
  19          STAR := 7
  20          SLASH := 8
  21          BCONST := %0B
  22          KOR := %2C
  23          QADD := %31
  24          QSUB := %32
  25          KAND := %37
  26          KABS := %38
  27          KDEC := %39
  28          KINC := %3B
  29          KMOD := %3C
  30          KNOT := %3D
  31          KXOR := %3E
  32          QLDIL := %3F
  33          QSTIL := %40
  34          QADDL := %41
  35          QSUBL := %42
  36          QLDMM := %4B
  37          QSTMM := %4C
  38          QCALLWG := %4F
  39          QCALLBG := %50
  40          QCALLWE := %51
  41          QCALLBE := %52
  42          QMOVM := %55
  43          QINC := %69
  44          QIXA := %6E
  45          QLDAWE := %6F
  46          QLDAWG := %70
  47          QLDAWL := %71
  48          QLDC := %7F
  49        
  50        TYPE
  51          PB ^BYTE
  52          POBJ ^OBJ
  53          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  54          TW ARRAY [2 BYTE]
  55        
  56        EXTERNAL
  57          putz PROCEDURE (BYTE)
  58          putzw PROCEDURE (WORD)
  59          putzn PROCEDURE (WORD)
  60          store_opc PROCEDURE (BYTE WORD)
  61          store_ext PROCEDURE (BYTE BYTE BYTE WORD)
  62          backup PROCEDURE
  63          store_pseudo PROCEDURE (BYTE WORD)
  64          getw PROCEDURE (PB) RETURNS (WORD)
  65          putwat PROCEDURE (PB WORD)
  66          addlong PROCEDURE (PB)
  67          putconst PROCEDURE (WORD WORD POBJ)
  68          addoffset PROCEDURE (WORD)
  69          errorp PROCEDURE (BYTE)
  70          empty3 PROCEDURE
  71          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  72          compatible PROCEDURE (POBJ POBJ) RETURNS (BYTE)
  73          trace PROCEDURE (BYTE)
  74          opc1 BYTE
  75          opc2 BYTE
  76          opc3 BYTE
  77          rand1 WORD
  78          ptr1 PB
  79          ptr2 PB
  80          ptr3 PB
  81          pc WORD
  82          nerrors WORD
  83          codeptr PB
  84          casestk PB
  85          codebuf ARRAY [1000 BYTE]
  86          tword POBJ
  87          tconst POBJ
  88          tnil POBJ
  89        
  90        INTERNAL
  91          sccsid ARRAY [* BYTE] := '@[$]P.GENP2.p%T1.1 11/05/81 10:20:42 - 87wega3.2c.%00'
  92          ldext ARRAY [3 TW] := [['y' 'y'] ['x' 'x'] ['G' 'G']]  ! the codes of a load by size (1, 2, 4 bytes): external !
  93          ldglob ARRAY [3 TW] := [[%7B 6] [%7A 5] [%48 %12]]  ! data of the module, the second for addresses from %8000 !
  94          ldloc ARRAY [3 TW] := [[%10 %7D] [0 %7C] ['I' 'I']]  ! frame: short offsets, long ones !
  95          stext ARRAY [3 TW] := [['s' 's'] ['r' 'r'] ['D' 'D']]  ! the codes of a store !
  96          stglob ARRAY [3 TW] := [[%75 9] [%74 8] [%45 %13]]
  97          stloc ARRAY [3 TW] := [['w' 'w'] ['v' 'v'] ['F' 'F']]
  98        
  99        INTERNAL
 100        
 101          ! Loads through the address on the stack. !
 102          loadind PROCEDURE (size BYTE)
 103          ENTRY
 104   1        IF size = 4 THEN
 105   2          store_opc(QLDIL, 0)
 106            ELSE
 107   3          store_opc(2 - size + %29, 0)
 108            FI
 109   4      END loadind
 110        
 111        GLOBAL
 112        
 113          ! Loads the variable whose address the last code gives. !
 114          load PROCEDURE (size BYTE)
 115          LOCAL
 116            adr WORD
 117            k BYTE
 118            op BYTE
 119          ENTRY
 120   1        adr := rand1
 121   2        IF size = 4 THEN
 122   3          k := 2
 123            ELSE
 124   4          k := size - 1
 125            FI
 126   5        IF opc1
 127            CASE QLDAWE THEN
 128   6          backup
 129   7          store_opc(ldext[k][0], adr)
 130   8          putzn(adr)
 131            CASE QLDAWG THEN
 132   9          backup
 133  10          op := ldglob[k][0]
 134  11          IF adr < %8000 THEN
 135  12            store_opc(op, adr)
 136              ELSE
 137  13            store_ext(%3A, ldglob[k][1], op, adr)
 138  14            adr -= %8000
 139              FI
 140  15          putzn(adr)
 141            CASE QLDAWL THEN
 142  16          backup
 143  17          op := ldloc[k][1]
 144  18          IF adr < %10 ANDIF size <> 4 THEN
 145  19            store_ext(0, ldloc[k][0] + BYTE adr, op, adr)
 146              ELSE
 147  20            store_opc(op, adr)
 148  21            putzn(adr)
 149              FI
 150            CASE QINC THEN
 151  22          IF size = 4 THEN
 152  23            store_opc(QLDIL, 0)
 153              ELSE
 154  24            backup
 155  25            store_opc(2 - size + %6C, adr)
 156  26            putzn(adr)
 157              FI
 158            CASE QIXA THEN
 159  27          IF WORD size = rand1 ANDIF size <> 4 THEN
 160  28            backup
 161  29            store_opc(2 - size + %2D, 0)
 162              ELSE
 163  30            loadind(size)
 164              FI
 165            ELSE
 166  31          loadind(size)
 167            FI
 168  32      END load
 169        
 170        INTERNAL
 171        
 172          ! Stores through the address on the stack. !
 173          storeind PROCEDURE (size BYTE)
 174          ENTRY
 175   1        IF size = 4 THEN
 176   2          store_opc(QSTIL, 0)
 177            ELSE
 178   3          store_opc(2 - size + %2B, 0)
 179            FI
 180   4      END storeind
 181        
 182        GLOBAL
 183        
 184          ! Stores into the variable whose address the last code gives. !
 185          store PROCEDURE (size BYTE)
 186          LOCAL
 187            adr WORD
 188            k BYTE
 189            op BYTE
 190          ENTRY
 191   1        adr := rand1
 192   2        IF size = 4 THEN
 193   3          k := 2
 194            ELSE
 195   4          k := size - 1
 196            FI
 197   5        IF opc1
 198            CASE QLDAWE THEN
 199   6          backup
 200   7          store_opc(stext[k][0], adr)
 201   8          putzn(adr)
 202            CASE QLDAWG THEN
 203   9          backup
 204  10          op := stglob[k][0]
 205  11          IF adr < %8000 THEN
 206  12            store_opc(op, adr)
 207              ELSE
 208  13            store_ext(%3A, stglob[k][1], op, adr)
 209  14            adr -= %8000
 210              FI
 211  15          putzn(adr)
 212            CASE QLDAWL THEN
 213  16          backup
 214  17          store_opc(stloc[k][0], adr)
 215  18          putzn(adr)
 216            CASE QINC THEN
 217  19          IF size = 4 THEN
 218  20            store_opc(QSTIL, 0)
 219              ELSE
 220  21            backup
 221  22            store_opc(2 - size + %6A, adr)
 222  23            putzn(adr)
 223              FI
 224            CASE QIXA THEN
 225  24          IF WORD size = rand1 ANDIF size <> 4 THEN
 226  25            backup
 227  26            store_opc(2 - size + %2F, 0)
 228              ELSE
 229  27            storeind(size)
 230              FI
 231            ELSE
 232  28          storeind(size)
 233            FI
 234  29      END store
 235        
 236        INTERNAL
 237        
 238          ! A code for a structure of n bytes; opx for sizes from %8000. !
 239          structcode PROCEDURE (op BYTE, opx BYTE, n WORD)
 240          ENTRY
 241   1        IF n < %8000 THEN
 242   2          IF n <> 0 THEN store_opc(op, n) FI
 243            ELSE
 244   4          store_ext(%3A, opx, op, n)
 245   5          n -= %8000
 246            FI
 247   6        putzn(n)
 248   7      END structcode
 249        
 250        GLOBAL
 251        
 252          ! The address of a structure as its value. !
 253          loadstruct PROCEDURE (n WORD)
 254          ENTRY
 255   1        structcode(QLDMM, %14, n)
 256   2      END loadstruct
 257        
 258          ! Stores the structure on the stack. !
 259          storestruct PROCEDURE (n WORD)
 260          ENTRY
 261   1        structcode(QSTMM, %15, n)
 262   2      END storestruct
 263        
 264          ! Copies a structure of n bytes. !
 265          copystruct PROCEDURE (n WORD)
 266          ENTRY
 267   1        structcode(QMOVM, %0A, n)
 268   2      END copystruct
 269        
 270          ! Whether the last code is the value of a structure, and its place. !
 271          isstruct PROCEDURE RETURNS (r BYTE, start PB, stop PB)
 272          ENTRY
 273   1        IF opc1 = QLDMM THEN
 274   2          r := 1
 275   3          start := ptr1
 276   4          stop := DEC codeptr
 277            ELSE
 278   5          r := 0
 279            FI
 280   6      END isstruct
 281        
 282          ! Makes the code start .. stop no operations (a structure value that is not needed), or takes it back. !
 283          dropcode PROCEDURE (start PB, stop PB)
 284          ENTRY
 285   1        IF start^ <> %3A ANDIF start^ <> %4B THEN errorp(247) FI
 286   3        IF start = ptr1 THEN
 287   4          backup
 288            ELSE
 289   5          IF start = ptr2 THEN
 290   6            opc2 := %4A
 291              ELSE
 292   7            IF start = ptr3 THEN opc3 := %4A FI
 293              FI
 294              DO
 295   9            IF start > stop THEN EXIT FI
 296  10            start^ := %39
 297  11            start := INC start
 298              OD
 299            FI
 300  12      END dropcode
 301        
 302          ! The code of a unary operator for a value of the type t; constants are computed at once. !
 303          unary PROCEDURE (op BYTE, t POBJ, want POBJ) RETURNS (r POBJ)
 304          LOCAL
 305            b BYTE
 306            n WORD
 307            k BYTE
 308            wide BYTE
 309          ENTRY
 310   1        trace(%E6)
 311   2        empty3
 312   3        r := t
 313   4        IF r = tconst THEN
 314   5          b := basetype(want)
 315            ELSE
 316   6          b := basetype(t)
 317            FI
 318   7        IF op
 319            CASE KINC KDEC THEN
 320   8          IF b <> BPTR ORIF t = tnil THEN
 321   9            errorp(151)
 322              ELSE
 323  10            t := t^.link
 324  11            IF op = KINC THEN
 325  12              addoffset(t^.val)
 326                ELSE
 327  13              addoffset(-t^.val)
 328                FI
 329              FI
 330            ELSE
 331  14          IF b < BPTR ORIF b = BCONST THEN
 332  15            IF opc1 = QLDC THEN
 333  16              n := rand1
 334  17              wide := opc1
 335  18              backup
 336  19              IF op
 337                  CASE KABS THEN
 338  20                n := WORD (ABS (INTEGER n))
 339                  CASE KNOT THEN
 340  21                n := NOT n
 341                  CASE MINUS THEN
 342  22                n := -n
 343                  FI
 344  23              putconst(0, n, tword)
 345                ELSE
 346  24              IF op
 347                  CASE KABS THEN
 348  25                wide := 9
 349                  CASE KNOT THEN
 350  26                wide := %0B
 351                  CASE MINUS THEN
 352  27                wide := %0A
 353                  FI
 354  28              IF b
 355                  CASE BLONG BLINT BCONST THEN
 356  29                k := %16
 357                  ELSE
 358  30                k := 0
 359                  FI
 360  31              store_ext(%3B, wide + k, wide, 0)
 361  32              IF b = BCONST ANDIF k <> 0 THEN addlong(ptr1) FI
 362                FI
 363              ELSE
 364  34            errorp(151)
 365              FI
 366            FI
 367  35      END unary
 368        
 369          ! The code of a binary operator; error 150 for types that do not match. !
 370          binary PROCEDURE (op BYTE, t1 POBJ, t2 POBJ, want POBJ) RETURNS (r POBJ)
 371          LOCAL
 372            b BYTE
 373            k BYTE
 374            wide BYTE
 375            uns BYTE
 376          ENTRY
 377   1        trace(%E5)
 378   2        empty3
 379   3        IF compatible(t1, t2) = 0 THEN
 380   4          errorp(150)
 381            ELSE
 382   5          IF t1 = tconst THEN
 383   6            r := t2
 384              ELSE
 385   7            r := t1
 386              FI
 387   8          IF r = tconst THEN
 388   9            b := basetype(want)
 389              ELSE
 390  10            b := basetype(r)
 391              FI
 392  11          IF b
 393              CASE BBYTE BWORD THEN
 394  12            uns := 1
 395  13            wide := 0
 396              CASE BINT BSHORT THEN
 397  14            uns := 0
 398  15            wide := 0
 399              CASE BCONST BLONG THEN
 400  16            uns := 1
 401  17            wide := %16
 402              CASE BLINT THEN
 403  18            uns := 0
 404  19            wide := %16
 405              ELSE
 406  20            errorp(152)
 407              FI
 408  21          IF op
 409              CASE PLUS THEN
 410  22            IF wide = 0 THEN
 411  23              store_opc(QADD, 0)
 412                ELSE
 413  24              store_ext(0, QADDL, QADD, 0)
 414                FI
 415              CASE MINUS THEN
 416  25            IF wide = 0 THEN
 417  26              store_opc(QSUB, 0)
 418                ELSE
 419  27              store_ext(0, QSUBL, QSUB, 0)
 420                FI
 421              ELSE
 422  28            IF op
 423                CASE STAR THEN
 424  29              k := 0
 425                CASE SLASH THEN
 426  30              k := 2
 427                CASE KMOD THEN
 428  31              k := 4
 429                CASE KAND THEN
 430  32              k := 6
 431  33              uns := 0
 432                CASE KOR THEN
 433  34              k := 7
 434  35              uns := 0
 435                CASE KXOR THEN
 436  36              k := 8
 437  37              uns := 0
 438                ELSE
 439  38              errorp(254)
 440                FI
 441  39            store_ext(%3B, k + uns + wide, k, 0)
 442              FI
 443  40          IF b = BCONST ANDIF wide <> 0 THEN addlong(ptr1) FI
 444            FI
 445  42      END binary
 446        
 447          ! The call of the procedure p, size the bytes of its single result. !
 448          gencall PROCEDURE (p POBJ, size BYTE)
 449          LOCAL
 450            op BYTE
 451            op2 BYTE
 452            n WORD
 453          ENTRY
 454   1        trace(%E1)
 455   2        empty3
 456   3        IF p^.kind
 457            CASE OEXTERN THEN
 458   4          IF size = 1 THEN
 459   5            op := QCALLBE
 460              ELSE
 461   6            op := QCALLWE
 462              FI
 463   7          store_opc(op, 0)
 464   8          putzn(p^.val)
 465            CASE OINTERN OGLOBAL THEN
 466   9          IF size = 1 THEN
 467  10            op := %A0
 468  11            op2 := QCALLBG
 469              ELSE
 470  12            op := %98
 471  13            op2 := QCALLWG
 472              FI
 473  14          n := p^.val
 474  15          IF n <= 8 THEN
 475  16            store_opc(BYTE n - 1 + op, 0)
 476              ELSE
 477  17            store_opc(op2, 0)
 478  18            putzn(n)
 479              FI
 480  19          opc1 := op
 481            ELSE
 482  20          errorp(253)
 483            FI
 484  21        IF size = 4 THEN store_pseudo(3, 0) FI
 485  23      END gencall
 486        
 487        INTERNAL
 488        
 489          ! A word from the stack at the end of codebuf. !
 490          casepop PROCEDURE RETURNS (r WORD)
 491          ENTRY
 492   1        casestk := INC INC casestk
 493   2        r := getw(casestk)
 494   3      END casepop
 495        
 496        GLOBAL
 497        
 498          ! A word on the stack at the end of codebuf (the values of a CASE). !
 499          casepush PROCEDURE (w WORD)
 500          ENTRY
 501   1        putwat(casestk, w)
 502   2        casestk := DEC DEC casestk
 503   3        IF casestk <= codeptr THEN
 504   4          errorp(232)
 505   5          codeptr := #codebuf[1]
 506            FI
 507   6      END casepush
 508        
 509          ! The table of a CASE: the values and the jumps to their statements. !
 510          casetable PROCEDURE (size WORD, n WORD)
 511          LOCAL
 512            k WORD
 513            cnt WORD
 514            pc0 WORD
 515          ENTRY
 516   1        trace(%E0)
 517   2        empty3
 518   3        IF nerrors = 0 THEN
 519   4          IF size = 4 THEN
 520   5            k := 2
 521              ELSE
 522   6            k := 2 - size
 523              FI
 524   7          store_pseudo(%0B, k)
 525   8          putzn(n)
 526              DO
 527   9            cnt := casepop
 528  10            IF cnt = 0 THEN EXIT FI
 529  11            pc0 := casepop
 530                DO
 531  12              IF cnt = 0 THEN EXIT FI
 532  13              cnt -= 1
 533  14              IF size = 1 THEN
 534  15                putz(BYTE casepop)
 535                  ELSE
 536  16                IF size = 4 THEN putzw(casepop) FI
 537  18                putzw(casepop)
 538                  FI
 539  19              putzw(pc0 - (pc + 2))
 540                OD
 541              OD
 542            FI
 543  20      END casetable
 544        
 545        END genp2
