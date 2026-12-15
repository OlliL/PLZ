plzsys 0.00                              
   1        ! P.PARP5.p: /usr/bin/plzsys 0xbe18..0xc830 (PLZ/SYS), its data 0x8620..0x86ee: variables with their selectors, the
   2          factors and relations of expressions !
   3        
   4        parp5 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          BBYTE := 1
   9          IDENT := 1
  10          OINTERN := 1
  11          U8000S := 1
  12          BWORD := 2
  13          OEXTERN := 2
  14          OTYPE := 3
  15          STRTOK := 3
  16          BSHORT := 4
  17          OPARM := 4
  18          BINT := 5
  19          BLINT := 6
  20          OLOCAL := 6
  21          BPTR := 7
  22          ORESULT := 7
  23          BARRAY := 8
  24          BRECORD := 9
  25          LPAR := 9
  26          RPAR := %0A
  27          BCONST := %0B
  28          LBRACK := %0B
  29          RBRACK := %0C
  30          DOT := %0D
  31          NUMSGN := %0E
  32          CARET := %0F
  33          EQ := %10
  34          NE := %20
  35          KNIL := %3F
  36          KBYTE := %4B
  37          KWORD := %52
  38          KLONG := %54
  39          KINTEGER := %79
  40          KLINT := %8E
  41          KSINT := %91
  42          NONE := %FF
  43        
  44        TYPE
  45          PB ^BYTE
  46          POBJ ^OBJ
  47          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  48        
  49        EXTERNAL
  50          load PROCEDURE (BYTE)
  51          loadstruct PROCEDURE (WORD)
  52          isstruct PROCEDURE RETURNS (BYTE PB PB)
  53          dropcode PROCEDURE (PB PB)
  54          unary PROCEDURE (BYTE POBJ POBJ) RETURNS (POBJ)
  55          reljump PROCEDURE (BYTE BYTE BYTE) RETURNS (WORD)
  56          structjump PROCEDURE (BYTE BYTE WORD) RETURNS (WORD)
  57          fixlongs PROCEDURE (POBJ)
  58          putconst PROCEDURE (WORD WORD POBJ)
  59          dataadr PROCEDURE (WORD)
  60          varaddr PROCEDURE (POBJ)
  61          segcmp PROCEDURE
  62          addoffset PROCEDURE (WORD)
  63          mulindex PROCEDURE (WORD)
  64          extshort PROCEDURE
  65          convert PROCEDURE (POBJ POBJ)
  66          error PROCEDURE (BYTE)
  67          errorp PROCEDURE (BYTE)
  68          empty3 PROCEDURE
  69          lookup PROCEDURE RETURNS (POBJ)
  70          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  71          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  72          compatible PROCEDURE (POBJ POBJ) RETURNS (BYTE)
  73          next PROCEDURE
  74          trace PROCEDURE (BYTE)
  75          skipto PROCEDURE (BYTE)
  76          relop PROCEDURE RETURNS (BYTE)
  77          unaryop PROCEDURE RETURNS (BYTE)
  78          constexpr PROCEDURE RETURNS (BYTE WORD)
  79          constprim PROCEDURE RETURNS (BYTE WORD)
  80          useextern PROCEDURE (POBJ)
  81          simpletype PROCEDURE RETURNS (POBJ)
  82          putstring PROCEDURE
  83          findfield PROCEDURE (POBJ) RETURNS (POBJ)
  84          expr PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  85          orcond PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  86          call PROCEDURE (POBJ BYTE) RETURNS (POBJ)
  87          machine BYTE
  88          noext BYTE
  89          tbyte POBJ
  90          tshort POBJ
  91          tword POBJ
  92          tint POBJ
  93          tpointer POBJ
  94          tproc POBJ
  95          tconst POBJ
  96          taddr POBJ
  97          tstring POBJ
  98          tnil POBJ
  99          tok BYTE
 100          datasize WORD
 101        
 102        INTERNAL
 103          sccsid ARRAY [* BYTE] := '@[$]P.PARP5.p%T1.1 11/05/81 11:32:33 - 87wega3.2c.%00'
 104        
 105        GLOBAL
 106        
 107          ! [...], .field, ^ behind a variable: mode 0 SIZEOF, 1 an address in an initial value (the offset is computed), 2
 108            code. !
 109          selectors PROCEDURE (t POBJ, mode BYTE) RETURNS (off WORD, t2 POBJ)
 110          LOCAL
 111            dimen POBJ
 112            d POBJ
 113            ti POBJ
 114            n WORD
 115            k BYTE
 116            v WORD
 117            b BYTE
 118            w WORD
 119            var BYTE
 120          ENTRY
 121   1        trace(%50)
 122   2        empty3
 123   3        t2 := t
 124   4        off := 0
 125            DO
 126   5          b := basetype(t2)
 127   6          IF tok
 128              CASE LBRACK THEN
 129   7            IF b <> BARRAY THEN
 130   8              error(103)
 131   9              skipto(RBRACK)
 132  10              next
 133                ELSE
 134  11              next
 135  12              dimen := t2^.link
 136  13              t2 := dimen^.typ
 137  14              n := t2^.val
 138  15              d := dimen
 139                  DO
 140  16                d := d^.link
 141  17                IF d = NIL THEN EXIT FI
 142  18                n := d^.val * n
 143                  OD
 144                  DO
 145  19                IF mode
 146                    CASE 0 1 THEN
 147  20                  k, v := constexpr
 148  21                  IF k = NONE THEN
 149  22                    error(114)
 150  23                    IF tok <> RBRACK THEN next FI
 151                      ELSE
 152  25                    IF dimen^.val < v THEN errorp(122) FI
 153  27                    off += v * n
 154                      FI
 155                    ELSE
 156  28                  ti, w, w, w := expr(tword)
 157  29                  IF ti = NIL ORIF ti = POBJ 1 THEN
 158  30                    error(114)
 159  31                    IF tok <> RBRACK THEN next FI
 160                      ELSE
 161  33                    IF basetype(ti)
 162                        CASE BWORD BINT BCONST THEN
 163                        CASE BBYTE THEN
 164  34                      convert(tbyte, tword)
 165                        CASE BSHORT THEN
 166  35                      convert(tshort, tint)
 167                        ELSE
 168  36                      errorp(154)
 169                        FI
 170                      FI
 171  37                  mulindex(n)
 172                    FI
 173  38                dimen := dimen^.link
 174  39                IF dimen = NIL THEN EXIT FI
 175  40                n := n / dimen^.val
 176                  OD
 177  41              IF tok <> RBRACK THEN
 178  42                error(42)
 179                  ELSE
 180  43                next
 181                  FI
 182                FI
 183              CASE DOT THEN
 184  44            next
 185  45            IF b <> BRECORD THEN
 186  46              errorp(104)
 187  47              next
 188                ELSE
 189  48              t2 := findfield(t2)
 190  49              IF t2 = NIL THEN
 191  50                error(102)
 192  51                IF tok = IDENT THEN next FI
 193                  ELSE
 194  53                IF mode
 195                    CASE 0 1 THEN
 196  54                  off += t2^.val
 197                    ELSE
 198  55                  addoffset(t2^.val)
 199                    FI
 200  56                t2 := t2^.typ
 201  57                next
 202                  FI
 203                FI
 204              CASE CARET THEN
 205  58            next
 206  59            IF b <> BPTR THEN
 207  60              errorp(105)
 208                ELSE
 209  61              t2 := t2^.link
 210  62              IF t2 = NIL ORIF t2^.kind <> OTYPE THEN
 211  63                var := 1
 212                  ELSE
 213  64                var := 0
 214                  FI
 215  65              IF mode
 216                  CASE 0 THEN
 217  66                IF var = 1 THEN errorp(101) FI
 218                  CASE 2 THEN
 219  68                IF var = 1 THEN errorp(100) FI
 220  70                load(BYTE tpointer^.val)
 221                  ELSE
 222  71                errorp(101)
 223                  FI
 224                FI
 225              ELSE
 226  72            EXIT
 227              FI
 228            OD
 229  72      END selectors
 230        
 231        INTERNAL
 232        
 233          ! A variable: its address as code. !
 234          variable PROCEDURE (o POBJ) RETURNS (t POBJ)
 235          LOCAL
 236            w WORD
 237            b BYTE
 238          ENTRY
 239   1        trace(%51)
 240   2        empty3
 241   3        next
 242   4        IF o^.kind
 243            CASE OEXTERN OINTERN OGLOBAL OPARM ORESULT OLOCAL THEN
 244            ELSE
 245   5          errorp(100)
 246   6          RETURN
 247            FI
 248   7        useextern(o)
 249   8        varaddr(o)
 250   9        b := basetype(o)
 251  10        IF b >= BBYTE ANDIF b <= BRECORD THEN
 252  11          w, t := selectors(o^.typ, 2)
 253            ELSE
 254  12          errorp(100)
 255            FI
 256  13        IF basetype(t) = BPTR ANDIF t^.link^.kind <> OTYPE THEN errorp(100) FI
 257  15      END variable
 258        
 259        GLOBAL
 260        
 261          ! What may stand before :=: a variable, or f()^ . !
 262          leftside PROCEDURE (o POBJ) RETURNS (t POBJ)
 263          LOCAL
 264            w WORD
 265          ENTRY
 266   1        trace(%52)
 267   2        empty3
 268   3        IF o^.typ = tproc THEN
 269   4          t := call(o, 1)
 270   5          IF basetype(t) = BPTR THEN
 271   6            t := t^.link
 272   7            IF tok <> CARET THEN
 273   8              errorp(45)
 274                ELSE
 275   9              next
 276                FI
 277              ELSE
 278  10            errorp(159)
 279              FI
 280  11          w, t := selectors(t, 2)
 281            ELSE
 282  12          t := variable(o)
 283            FI
 284  13      END leftside
 285        
 286          ! A constant, variable, call, #v, NIL, type converter, ( ... ), unary operator. !
 287          factor PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 288          LOCAL
 289            op BYTE
 290            k BYTE
 291            v WORD
 292            w WORD
 293            o POBJ
 294            t2 POBJ
 295            size BYTE
 296          ENTRY
 297   1        trace(%55)
 298   2        empty3
 299   3        t := NIL
 300   4        jtrue := 0
 301   5        jfalse := 0
 302   6        last := 0
 303   7        op := unaryop
 304   8        IF op <> NONE THEN
 305   9          t, jtrue, jfalse, last := factor(want)
 306  10          t := unary(op, t, want)
 307            ELSE
 308  11          k, v := constprim
 309  12          IF k <> NONE THEN
 310  13            t := tconst
 311  14            putconst(0, v, want)
 312              ELSE
 313  15            IF tok
 314                CASE KNIL THEN
 315  16              next
 316  17              putconst(0, 0, tpointer)
 317  18              t := tnil
 318                CASE NUMSGN THEN
 319  19              next
 320  20              IF tok
 321                  CASE IDENT THEN
 322  21                o := lookup
 323  22                IF o <> NIL THEN
 324  23                  t := leftside(o)
 325  24                  IF t = NIL THEN
 326  25                    error(101)
 327                      ELSE
 328  26                    taddr^.link := t
 329  27                    t := taddr
 330                      FI
 331                    ELSE
 332  28                  error(50)
 333  29                  next
 334                    FI
 335                  CASE STRTOK THEN
 336  30                dataadr(datasize)
 337  31                putstring
 338  32                t := tstring
 339                  ELSE
 340  33                error(101)
 341  34                next
 342                  FI
 343                CASE LPAR THEN
 344  35              next
 345  36              t, jtrue, jfalse, last := orcond(want)
 346  37              IF tok <> RPAR THEN
 347  38                errorp(40)
 348                  ELSE
 349  39                next
 350                  FI
 351                CASE KWORD KBYTE KSINT KINTEGER KLONG KLINT THEN
 352  40              t := simpletype
 353  41              fixlongs(t)
 354  42              t2, jtrue, jfalse, last := factor(tconst)
 355  43              fixlongs(t2)
 356  44              convert(t2, t)
 357                CASE IDENT THEN
 358  45              o := lookup
 359  46              IF o <> NIL THEN
 360  47                IF o^.kind = OTYPE THEN
 361  48                  next
 362  49                  t := o
 363  50                  fixlongs(t)
 364  51                  t2, jtrue, jfalse, last := factor(tconst)
 365  52                  fixlongs(t2)
 366  53                  convert(t2, t)
 367                    ELSE
 368  54                  IF o^.typ = tproc THEN
 369  55                    t := call(o, 1)
 370  56                    IF tok = CARET THEN
 371  57                      next
 372  58                      IF basetype(t) = BPTR THEN
 373  59                        w, t := selectors(t^.link, 2)
 374                          ELSE
 375  60                        errorp(105)
 376  61                        w, t := selectors(t, 2)
 377                          FI
 378                        ELSE
 379  62                      IF basetype(t) <> BSHORT THEN RETURN FI
 380  63                      extshort
 381  64                      RETURN
 382                        FI
 383                      ELSE
 384  65                    t := variable(o)
 385                      FI
 386  66                  size := typesize(t)
 387  67                  IF size <> 0 THEN
 388  68                    load(size)
 389                      ELSE
 390  69                    IF noext = 0 THEN
 391  70                      loadstruct(t^.val)
 392                        ELSE
 393  71                      errorp(100)
 394                        FI
 395                      FI
 396  72                  IF basetype(t) = BSHORT THEN extshort FI
 397                    FI
 398                  ELSE
 399  74                t := NIL
 400  75                errorp(50)
 401  76                next
 402                  FI
 403                ELSE
 404  77              t := NIL
 405                FI
 406              FI
 407            FI
 408  78      END factor
 409        
 410          ! expr [ relop expr ]: numbers and pointers, = and <> of structures. !
 411          relation PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 412          LOCAL
 413            op BYTE
 414            signed BYTE
 415            size BYTE
 416            t2 POBJ
 417            a1 PB
 418            a2 PB
 419            b1 PB
 420            b2 PB
 421            s1 BYTE
 422            s2 BYTE
 423            w WORD
 424          ENTRY
 425   1        trace(%53)
 426   2        empty3
 427   3        t, jtrue, jfalse, last := expr(want)
 428   4        IF t <> NIL ANDIF t <> POBJ 1 THEN
 429   5          op := relop
 430   6          IF op <> NONE THEN
 431   7            IF machine = U8000S ANDIF basetype(t) = BPTR THEN segcmp FI
 432   9            s1, a1, a2 := isstruct
 433  10            t2, w, w, w := expr(t)
 434  11            IF compatible(t, t2) = 0 THEN errorp(162) FI
 435  13            IF t = tconst THEN t := t2 FI
 436  15            IF basetype(t)
 437                CASE BINT BSHORT BLINT THEN
 438  16              signed := 1
 439                CASE BPTR THEN
 440  17              IF machine = U8000S THEN segcmp FI
 441  19              signed := 0
 442                ELSE
 443  20              signed := 0
 444                FI
 445  21            size := typesize(t)
 446  22            IF size = 0 THEN
 447  23              IF noext = 0 THEN
 448  24                IF op
 449                    CASE EQ NE THEN
 450  25                  s2, b1, b2 := isstruct
 451  26                  IF s1 = 1 ANDIF s2 = 1 THEN
 452  27                    dropcode(a1, a2)
 453  28                    dropcode(b1, b2)
 454                      ELSE
 455  29                    s1 := %FE
 456                      FI
 457  30                  last := structjump(op, s1, t^.val)
 458                    ELSE
 459  31                  errorp(164)
 460                    FI
 461                  ELSE
 462  32                errorp(161)
 463                  FI
 464                ELSE
 465  33              last := reljump(op, signed, size)
 466                FI
 467  34            fixlongs(t)
 468  35            t := POBJ 1
 469              FI
 470            FI
 471  36      END relation
 472        
 473        END parp5
