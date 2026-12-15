plzsys 0.00                              
   1        ! P.GENP6.p: /usr/bin/plzsys 0x3ef8..0x4930 (PLZ/SYS), its data 0x0546..0x063e: addresses, constants, conversions; the
   2          queue of constants that were taken as LONG before their type was known; the list of errors of a line !
   3        
   4        genp6 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          U80 := 0
   9          OINTERN := 1
  10          BWORD := 2
  11          OEXTERN := 2
  12          BLONG := 3
  13          BSHORT := 4
  14          OPARM := 4
  15          BINT := 5
  16          BLINT := 6
  17          OLOCAL := 6
  18          BPTR := 7
  19          ORESULT := 7
  20          BARRAY := 8
  21          BRECORD := 9
  22          BCONST := %0B
  23          QS2I := %35
  24          QB2W := %36
  25          QLDCL := %3D
  26          QMST := %4E
  27          QENT := %53
  28          QDEC := %68
  29          QINC := %69
  30          QIXA := %6E
  31          QLDAWE := %6F
  32          QLDAWG := %70
  33          QLDAWL := %71
  34          QLDC2 := %7E
  35          QLDC := %7F
  36        
  37        TYPE
  38          PB ^BYTE
  39          POBJ ^OBJ
  40          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  41          PPB ^PB
  42        
  43        EXTERNAL
  44          msbfirst PROCEDURE (WORD) RETURNS (WORD)
  45          putzw PROCEDURE (WORD)
  46          putzn PROCEDURE (WORD)
  47          store_opc PROCEDURE (BYTE WORD)
  48          storew PROCEDURE (WORD PB)
  49          store_ext PROCEDURE (BYTE BYTE BYTE WORD)
  50          backup PROCEDURE
  51          store_pseudo PROCEDURE (BYTE WORD)
  52          getw PROCEDURE (PB) RETURNS (WORD)
  53          error PROCEDURE (BYTE)
  54          errorp PROCEDURE (BYTE)
  55          empty3 PROCEDURE
  56          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  57          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  58          trace PROCEDURE (BYTE)
  59          opc1 BYTE
  60          opc2 BYTE
  61          rand1 WORD
  62          ptr1 PB
  63          machine BYTE
  64          noext BYTE
  65          tpointer POBJ
  66        
  67        INTERNAL
  68          sccsid ARRAY [* BYTE] := '@[$]P.GENP6.p%T1.1 11/05/81 10:27:01 - 87wega3.2c.%00'
  69          longq ARRAY [16 PB]  ! the codes of constants planned as LONG !
  70          lqget PPB := #longq[0]
  71          lqput PPB := #longq[0]
  72          lqcnt BYTE
  73          convcode ARRAY [5 ARRAY [5 BYTE]] := [[0 %36 %22 %0F 1] [%0C 0 %13 %0D 1] [%23 %35 0 %12 1] [%10 %0E %14 0 1] [1
  74              ...]]  ! the code of a conversion by the sizes from, to !
  75        
  76        GLOBAL
  77        
  78          ! The start code of a procedure, n the frame of its locals. !
  79          beginproc PROCEDURE (n WORD)
  80          ENTRY
  81   1        trace(%F5)
  82   2        empty3
  83   3        IF n = 0 THEN
  84   4          store_opc(%33, n)
  85            ELSE
  86   5          store_ext(0, QENT, %33, n)
  87   6          putzn(n)
  88            FI
  89   7      END beginproc
  90        
  91          ! Space for the results of a call. !
  92          reserve PROCEDURE (n WORD)
  93          ENTRY
  94   1        trace(%F4)
  95   2        empty3
  96   3        IF n
  97            CASE 0 THEN
  98            CASE 2 THEN
  99   4          store_ext(0, %92, %91, n)
 100            CASE 4 THEN
 101   5          store_ext(0, %93, %91, n)
 102            ELSE
 103   6          store_ext(0, QMST, %91, n)
 104   7          putzn(n)
 105            FI
 106   8      END reserve
 107        
 108          ! A constant planned as LONG into the queue; error 236 at 16. !
 109          addlong PROCEDURE (p PB)
 110          ENTRY
 111   1        IF lqcnt = %10 THEN
 112   2          error(236)
 113            ELSE
 114   3          lqput^ := p
 115   4          lqput := INC lqput
 116   5          lqcnt += 1
 117            FI
 118   6      END addlong
 119        
 120        INTERNAL
 121        
 122          ! The next one from the queue. !
 123          nextlong PROCEDURE RETURNS (p PB)
 124          ENTRY
 125   1        IF lqget = lqput THEN
 126   2          p := NIL
 127            ELSE
 128   3          p := lqget^
 129   4          lqget := INC lqget
 130   5          lqcnt -= 1
 131            FI
 132   6      END nextlong
 133        
 134        GLOBAL
 135        
 136          ! Empties the queue. !
 137          clearlongs PROCEDURE RETURNS (empty BYTE)
 138          ENTRY
 139   1        IF lqget = lqput THEN
 140   2          empty := 1
 141            ELSE
 142   3          empty := 0
 143            FI
 144   4        lqcnt := 0
 145   5        lqput := #longq[0]
 146   6        lqget := #longq[0]
 147   7      END clearlongs
 148        
 149          ! The type t is known: unless it is LONG the constants of the queue become words and no operations. !
 150          fixlongs PROCEDURE (t POBJ)
 151          LOCAL
 152            n WORD
 153            p PB
 154            v WORD
 155            q PB
 156            e BYTE
 157          ENTRY
 158   1        IF basetype(t)
 159            CASE BLONG BLINT THEN
 160   2          e := clearlongs
 161            ELSE
 162              DO
 163   3            q := nextlong
 164   4            IF q = NIL THEN EXIT FI
 165   5            IF q^
 166                CASE %3E THEN
 167   6              q^ := %39
 168                CASE %3B THEN
 169   7              q := INC q
 170   8              q^ -= %16
 171                CASE %41 THEN
 172   9              q^ := %31
 173                CASE %42 THEN
 174  10              q^ := %32
 175                ELSE
 176  11              p := INC INC INC q
 177  12              n := msbfirst(getw(p))
 178  13              IF INTEGER n < 0 THEN
 179  14                v := NOT n
 180  15                q^ := %7E
 181                  ELSE
 182  16                v := n
 183  17                q^ := %7F
 184                  FI
 185  18              q := INC q
 186  19              IF v < %80 THEN
 187  20                storew(v * %0100 + %39, q)
 188                  ELSE
 189  21                storew(v OR %8000, q)
 190                  FI
 191  22              storew(%3939, INC INC q)
 192                FI
 193              OD
 194            FI
 195  23      END fixlongs
 196        
 197          ! The code of a constant of the type t. !
 198          putconst PROCEDURE (hi WORD, lo WORD, t POBJ)
 199          LOCAL
 200            b BYTE
 201          ENTRY
 202   1        trace(%F2)
 203   2        empty3
 204   3        b := basetype(t)
 205   4        IF b = BPTR ANDIF tpointer^.val = 4 THEN b := BLONG FI
 206   6        IF noext <> 0 ANDIF b = BCONST THEN b := BWORD FI
 207   8        IF b
 208            CASE BLONG BLINT BCONST THEN
 209   9          IF hi = 0 ANDIF lo <= %10 THEN
 210  10            store_ext(%3E, BYTE lo + %80, QLDCL, lo)
 211              ELSE
 212  11            IF hi = %FFFF ANDIF lo = %FFFF THEN
 213  12              store_ext(%3E, %20, QLDCL, %FFFF)
 214                ELSE
 215  13              store_opc(QLDCL, lo)
 216  14              putzw(hi)
 217  15              putzw(lo)
 218                FI
 219              FI
 220  16          IF b = BCONST THEN addlong(ptr1) FI
 221            ELSE
 222  18          IF INTEGER lo >= 0 THEN
 223  19            IF lo <= %10 THEN
 224  20              store_ext(0, BYTE (lo + %80), QLDC, lo)
 225                ELSE
 226  21              store_opc(QLDC, lo)
 227  22              putzn(lo)
 228                FI
 229              ELSE
 230  23            IF lo = %FFFF THEN
 231  24              store_ext(0, %20, QLDC, %FFFF)
 232                ELSE
 233  25              store_ext(0, QLDC2, QLDC, lo)
 234  26              putzn(NOT lo)
 235                FI
 236              FI
 237            FI
 238  27      END putconst
 239        
 240        INTERNAL
 241        
 242          ! The address of an external. !
 243          extaddr PROCEDURE (n WORD)
 244          ENTRY
 245   1        empty3
 246   2        store_opc(QLDAWE, n)
 247   3        putzn(n)
 248   4      END extaddr
 249        
 250        GLOBAL
 251        
 252          ! The address of data of the module. !
 253          dataadr PROCEDURE (a WORD)
 254          ENTRY
 255   1        trace(%ED)
 256   2        empty3
 257   3        IF a < %8000 THEN
 258   4          store_opc(QLDAWG, a)
 259   5          putzn(a)
 260            ELSE
 261   6          store_ext(%3A, 7, QLDAWG, a)
 262   7          putzn(a - %8000)
 263            FI
 264   8      END dataadr
 265        
 266        INTERNAL
 267        
 268          ! The address of a local, parameter or result. !
 269          frameadr PROCEDURE (a WORD)
 270          ENTRY
 271   1        empty3
 272   2        store_opc(QLDAWL, a)
 273   3        putzn(a)
 274   4      END frameadr
 275        
 276        GLOBAL
 277        
 278          ! The address of the variable o. !
 279          varaddr PROCEDURE (o POBJ)
 280          ENTRY
 281   1        trace(%EC)
 282   2        empty3
 283   3        IF o^.kind
 284            CASE OINTERN OGLOBAL THEN
 285   4          dataadr(o^.val)
 286            CASE OEXTERN THEN
 287   5          extaddr(o^.val)
 288            CASE OLOCAL OPARM ORESULT THEN
 289   6          frameadr(o^.val)
 290            ELSE
 291   7          errorp(255)
 292            FI
 293   8      END varaddr
 294        
 295          ! An address by its kind: 0 external, 1 data, 2 frame. !
 296          addr PROCEDURE (k BYTE, a WORD)
 297          ENTRY
 298   1        IF k
 299            CASE 0 THEN
 300   2          extaddr(a)
 301            CASE 1 THEN
 302   3          dataadr(a)
 303            CASE 2 THEN
 304   4          frameadr(a)
 305            ELSE
 306   5          errorp(255)
 307            FI
 308   6      END addr
 309        
 310          ! U8000S: the pointer on the stack made comparable. !
 311          segcmp PROCEDURE
 312          ENTRY
 313   1        IF opc1 <> QLDCL THEN store_ext(%3B, %24, %24, 0) FI
 314   3      END segcmp
 315        
 316          ! Adds an offset to the address on the stack. !
 317          addoffset PROCEDURE (n WORD)
 318          LOCAL
 319            m WORD
 320          ENTRY
 321   1        trace(%F1)
 322   2        empty3
 323   3        IF n <> 0 THEN
 324   4          m := rand1
 325   5          IF opc1
 326              CASE QINC THEN
 327   6            backup
 328   7            addoffset(n + m)
 329              CASE QLDAWG THEN
 330   8            backup
 331   9            dataadr(n + m)
 332              CASE QLDAWL THEN
 333  10            backup
 334  11            frameadr(n + m)
 335              ELSE
 336  12            IF INTEGER n > 0 THEN
 337  13              IF INTEGER n <= 4 THEN
 338  14                store_ext(0, BYTE (n - 1 + %21), QINC, n)
 339                  ELSE
 340  15                store_opc(QINC, n)
 341  16                putzn(n)
 342                  FI
 343                ELSE
 344  17              IF INTEGER n >= -4 THEN
 345  18                store_ext(0, BYTE ((-n) - 1 + %25), QINC, n)
 346                  ELSE
 347  19                store_ext(0, QDEC, QINC, n)
 348  20                putzn(-n)
 349                  FI
 350                FI
 351              FI
 352            FI
 353  21      END addoffset
 354        
 355          ! Multiplies the index by the size of an element. !
 356          mulindex PROCEDURE (n WORD)
 357          LOCAL
 358            m WORD
 359          ENTRY
 360   1        trace(%EF)
 361   2        empty3
 362   3        IF opc1 = QLDC THEN
 363   4          m := rand1
 364   5          backup
 365   6          addoffset(m * n)
 366            ELSE
 367   7          store_opc(QIXA, n)
 368   8          putzn(n)
 369            FI
 370   9      END mulindex
 371        
 372          ! A SHORT_INTEGER made an INTEGER. !
 373          extshort PROCEDURE
 374          ENTRY
 375   1        IF machine = U80 THEN
 376   2          store_opc(QS2I, 0)
 377            ELSE
 378   3          store_ext(%3B, %22, %22, 0)
 379            FI
 380   4      END extshort
 381        
 382        INTERNAL
 383        
 384          ! The size of a type for convcode: 0, 1, 2, 3; pointers 2, structures 4. !
 385          sizeclass PROCEDURE (t POBJ) RETURNS (r BYTE)
 386          ENTRY
 387   1        IF basetype(t)
 388            CASE BSHORT THEN
 389   2          r := 2
 390            CASE BARRAY BRECORD THEN
 391   3          r := 4
 392            ELSE
 393   4          r := typesize(t) - 1
 394            FI
 395   5      END sizeclass
 396        
 397        GLOBAL
 398        
 399          ! The code of a conversion. !
 400          convert PROCEDURE (t1 POBJ, t2 POBJ)
 401          LOCAL
 402            k2 BYTE
 403            k1 BYTE
 404            op BYTE
 405          ENTRY
 406   1        empty3
 407   2        k2 := sizeclass(t2)
 408   3        k1 := sizeclass(t1)
 409   4        IF k2 > 4 ORIF k1 > 4 THEN
 410   5          errorp(163)
 411            ELSE
 412   6          op := convcode[k1][k2]
 413   7          IF op
 414              CASE 0 THEN
 415              CASE 1 THEN
 416   8            IF t1^.val <> t2^.val THEN errorp(163) FI
 417              CASE QB2W THEN
 418  10            store_opc(QB2W, 0)
 419              CASE %22 THEN
 420  11            IF machine = U80 THEN
 421  12              store_opc(QS2I, 0)
 422                ELSE
 423  13              store_ext(%3B, op, op, 0)
 424                FI
 425              CASE %23 THEN
 426  14            IF machine <> U80 THEN store_ext(%3B, op, op, 0) FI
 427              CASE %13 THEN
 428  16            IF machine = U80 THEN
 429  17              store_ext(%3B, %0C, %0C, 0)
 430  18              store_opc(QS2I, 0)
 431                ELSE
 432  19              store_ext(%3B, op, op, 0)
 433                FI
 434              CASE QS2I THEN
 435  20            IF machine = U80 THEN
 436  21              IF opc1 = QS2I ANDIF opc2 <> %4A THEN backup FI
 437  23              store_pseudo(%35, 0)
 438                FI
 439  24            store_opc(QS2I, 0)
 440              ELSE
 441  25            IF op >= %0C ANDIF op <= %15 THEN
 442  26              IF op = %0D ANDIF basetype(t1) = BINT THEN op := %11 FI
 443  28              store_ext(%3B, op, op, 0)
 444                ELSE
 445  29              errorp(250)
 446                FI
 447              FI
 448            FI
 449  30      END convert
 450        
 451        END genp6
