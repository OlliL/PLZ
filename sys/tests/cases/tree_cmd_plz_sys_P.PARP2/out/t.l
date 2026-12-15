plzsys 0.00                              
   1        ! P.PARP2.p: /usr/bin/plzsys 0xad3a..0xb434 (PLZ/SYS), its data 0x84dc..0x856a: the statements: DO, EXIT, REPEAT,
   2          RETURN, IF, CASE, labels !
   3        
   4        parp2 MODULE
   5        
   6        CONSTANT
   7          BBYTE := 1
   8          BLONG := 3
   9          BSHORT := 4
  10          BLINT := 6
  11          BPTR := 7
  12          ORESULT := 7
  13          BPROC := %0A
  14          OLABEL := %0A
  15          KFI := %29
  16          KDO := %2A
  17          KOD := %2B
  18          KEND := %3A
  19          KCASE := %4C
  20          KELSE := %4D
  21          KFROM := %4F
  22          KTHEN := %50
  23          NONE := %FF
  24        
  25        TYPE
  26          PB ^BYTE
  27          PW ^WORD
  28          POBJ ^OBJ
  29          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  30          PPOBJ ^POBJ
  31        
  32        EXTERNAL
  33          storew PROCEDURE (WORD PB)
  34          casepush PROCEDURE (WORD)
  35          casetable PROCEDURE (WORD WORD)
  36          casejump PROCEDURE (WORD) RETURNS (WORD WORD)
  37          jumpback PROCEDURE (BYTE BYTE WORD WORD)
  38          joinchain PROCEDURE (WORD WORD) RETURNS (WORD)
  39          jumpfwd PROCEDURE (BYTE BYTE PW WORD)
  40          label PROCEDURE (WORD)
  41          setlabel PROCEDURE (WORD)
  42          fixlongs PROCEDURE (POBJ)
  43          error PROCEDURE (BYTE)
  44          errorp PROCEDURE (BYTE)
  45          empty3 PROCEDURE
  46          newobj PROCEDURE (PB BYTE) RETURNS (POBJ)
  47          lookup PROCEDURE RETURNS (POBJ)
  48          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  49          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  50          next PROCEDURE
  51          trace PROCEDURE (BYTE)
  52          skipstmt PROCEDURE
  53          constexpr PROCEDURE RETURNS (BYTE WORD)
  54          statement PROCEDURE
  55          orcond PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  56          call PROCEDURE (POBJ BYTE) RETURNS (POBJ)
  57          assignment PROCEDURE (POBJ)
  58          pc WORD
  59          nerrors WORD
  60          codebuf ARRAY [1000 BYTE]
  61          tconst POBJ
  62          tlabel POBJ
  63          tok BYTE
  64          ident PB
  65        
  66        INTERNAL
  67          sccsid ARRAY [* BYTE] := '@[$]P.PARP2.p%T1.1 11/05/81 11:30:54 - 87wega3.2c.%00'
  68        
  69        GLOBAL
  70          retjumps WORD  ! the jumps of the RETURN !
  71          loopstart WORD := %FFFF  ! the start of the innermost loop, %FFFF none !
  72        
  73        INTERNAL
  74          loopexits WORD  ! the jumps of its EXIT !
  75        
  76        GLOBAL
  77        
  78          ! EXIT [FROM label] !
  79          exitstmt PROCEDURE
  80          LOCAL
  81            o POBJ
  82          ENTRY
  83   1        trace(%3D)
  84   2        empty3
  85   3        IF tok <> KFROM THEN
  86   4          jumpfwd(%F8, 2, #loopexits, 0)
  87            ELSE
  88   5          next
  89   6          o := lookup
  90   7          IF o <> NIL ANDIF o^.kind = OLABEL THEN
  91   8            next
  92   9            jumpfwd(%F8, 2, PW #o^.link, 0)
  93              ELSE
  94  10            errorp(24)
  95  11            next
  96              FI
  97            FI
  98  12      END exitstmt
  99        
 100          returnstmt PROCEDURE
 101          ENTRY
 102   1        trace(%3E)
 103   2        empty3
 104   3        jumpfwd(%F8, 2, #retjumps, 0)
 105   4      END returnstmt
 106        
 107          ! REPEAT [FROM label] !
 108          repeatstmt PROCEDURE
 109          LOCAL
 110            o POBJ
 111          ENTRY
 112   1        trace(%45)
 113   2        empty3
 114   3        IF tok = KFROM THEN
 115   4          next
 116   5          o := lookup
 117   6          IF o <> NIL ANDIF o^.kind = OLABEL THEN
 118   7            next
 119   8            jumpback(%F8, 2, o^.val, 0)
 120              ELSE
 121   9            errorp(24)
 122  10            next
 123              FI
 124            ELSE
 125  11          jumpback(%F8, 2, loopstart, 0)
 126            FI
 127  12      END repeatstmt
 128        
 129          ! DO ... OD !
 130          dostmt PROCEDURE
 131          LOCAL
 132            exits WORD
 133            start WORD
 134          ENTRY
 135   1        trace(%3F)
 136   2        empty3
 137   3        exits := loopexits
 138   4        start := loopstart
 139   5        label(0)
 140   6        loopstart := pc
 141   7        loopexits := 0
 142            DO
 143   8          IF tok = KOD THEN
 144   9            jumpback(%F8, 2, loopstart, 0)
 145  10            next
 146  11            EXIT
 147              FI
 148  12          IF tok = KEND THEN
 149  13            errorp(21)
 150  14            EXIT
 151              FI
 152  15          statement
 153            OD
 154  16        setlabel(loopexits)
 155  17        loopexits := exits
 156  18        loopstart := start
 157  19      END dostmt
 158        
 159        INTERNAL
 160        
 161          ! label: DO ... OD; the label has the start in val, the jumps of EXIT in link. !
 162          labelstmt PROCEDURE (o POBJ)
 163          LOCAL
 164            exits PPOBJ
 165          ENTRY
 166   1        trace(%40)
 167   2        empty3
 168   3        next
 169   4        IF tok <> KDO THEN
 170   5          errorp(50)
 171   6          skipstmt
 172            ELSE
 173   7          next
 174   8          o^.val := pc
 175   9          o^.kind := OLABEL
 176  10          o^.typ := tlabel
 177  11          exits := #o^.link
 178  12          exits^ := NIL
 179  13          dostmt
 180  14          setlabel(WORD exits^)
 181            FI
 182  15        o^.id := NIL
 183  16      END labelstmt
 184        
 185        GLOBAL
 186        
 187          ! A statement that begins with a name: a label (not declared), a call, or an assignment. !
 188          idstmt PROCEDURE
 189          LOCAL
 190            o POBJ
 191            p POBJ
 192          ENTRY
 193   1        trace(%41)
 194   2        empty3
 195   3        o := lookup
 196   4        IF o <> NIL THEN
 197   5          IF basetype(o) = BPROC THEN
 198   6            p := o^.link
 199                DO
 200   7              IF p = NIL THEN
 201   8                p := call(o, 0)
 202   9                RETURN
 203                  FI
 204  10              IF p^.kind = ORESULT THEN
 205  11                assignment(o)
 206  12                RETURN
 207                  FI
 208  13              p := p^.link
 209                OD
 210              FI
 211  14          assignment(o)
 212            ELSE
 213  15          o := newobj(ident, 1)
 214  16          labelstmt(o)
 215            FI
 216  17      END idstmt
 217        
 218        INTERNAL
 219        
 220          ! IF expression CASE ... : the values with their jumps on the stack of P.GENP2.p, the table behind the statements. !
 221          selectstmt PROCEDURE (t POBJ)
 222          LOCAL
 223            n WORD
 224            total WORD
 225            swref WORD
 226            swpc WORD
 227            size WORD
 228            k BYTE
 229            v WORD
 230            jumps WORD
 231          ENTRY
 232   1        trace(%42)
 233   2        empty3
 234   3        jumps := 0
 235   4        casepush(0)
 236   5        size := WORD typesize(t)
 237   6        swref, swpc := casejump(size)
 238   7        total := 0
 239            DO
 240   8          n := 0
 241   9          next
 242              DO
 243  10            IF tok = KTHEN THEN
 244  11              next
 245                ELSE
 246  12              k, v := constexpr
 247  13              casepush(v)
 248  14              n += 1
 249  15              IF k <> NONE THEN
 250  16                IF basetype(t)
 251                    CASE BLONG THEN
 252  17                  casepush(0)
 253  18                  REPEAT
 254                    CASE BLINT THEN
 255  19                  IF v < %8000 THEN
 256  20                    casepush(0)
 257  21                    REPEAT
 258                      FI
 259  22                  casepush(%FFFF)
 260  23                  REPEAT
 261                    CASE BBYTE THEN
 262  24                  IF v <= %FF THEN REPEAT FI
 263  25                  errorp(120)
 264  26                  REPEAT
 265                    CASE BSHORT THEN
 266  27                  IF v <= %7F ORIF v >= %FF80 THEN REPEAT FI
 267  28                  errorp(120)
 268  29                  REPEAT
 269                    FI
 270  30                REPEAT
 271                  FI
 272  31              error(113)
 273  32              skipstmt
 274  33              IF tok <> KTHEN THEN
 275  34                errorp(32)
 276                  ELSE
 277  35                next
 278                  FI
 279                FI
 280  36            EXIT
 281              OD
 282  36          label(0)
 283  37          IF n = 0 THEN errorp(113) FI
 284  39          casepush(pc)
 285  40          casepush(n)
 286              DO
 287  41            IF tok
 288                CASE KELSE KFI KCASE KEND THEN
 289  42              EXIT
 290                FI
 291  43            statement
 292              OD
 293  44          jumpfwd(%F8, 2, #jumps, 0)
 294  45          total += n
 295  46          IF tok
 296              CASE KELSE KFI KEND THEN
 297  47            EXIT
 298              FI
 299            OD
 300  48        label(0)
 301  49        IF swref <> 0 THEN storew(pc - swpc OR %8000, #codebuf[swref]) FI
 302  51        casetable(size, total)
 303  52        IF tok = KELSE THEN
 304  53          next
 305              DO
 306  54            IF tok = KFI THEN
 307  55              next
 308  56              EXIT
 309                FI
 310  57            IF tok = KEND THEN
 311  58              errorp(31)
 312  59              EXIT
 313                FI
 314  60            statement
 315              OD
 316            ELSE
 317  61          IF tok = KFI THEN
 318  62            next
 319              ELSE
 320  63            errorp(31)
 321              FI
 322            FI
 323  64        setlabel(jumps)
 324  65      END selectstmt
 325        
 326        GLOBAL
 327        
 328          ! IF condition THEN ... ELSE ... FI, or a CASE. !
 329          ifstmt PROCEDURE
 330          LOCAL
 331            t POBJ
 332            w WORD
 333            jfalse WORD
 334            last WORD
 335            jumps WORD
 336            isif BYTE
 337            err BYTE
 338            nerr WORD
 339          ENTRY
 340   1        trace(%44)
 341   2        empty3
 342   3        jumps := 0
 343   4        nerr := nerrors
 344   5        t, jfalse, w, last := orcond(tconst)
 345   6        fixlongs(t)
 346   7        w := joinchain(last, w)
 347   8        IF tok
 348            CASE KTHEN KCASE THEN
 349   9          err := 0
 350            ELSE
 351  10          err := 1
 352  11          skipstmt
 353            FI
 354  12        IF tok
 355            CASE KTHEN THEN
 356  13          IF t <> POBJ 1 ORIF err = 1 THEN
 357  14            isif := 1
 358  15            IF nerr = nerrors THEN errorp(111) FI
 359              ELSE
 360  17            setlabel(jfalse)
 361  18            isif := 0
 362              FI
 363  19          next
 364              DO
 365  20            IF tok
 366                CASE KELSE THEN
 367  21              jumpfwd(%F8, 2, #jumps, 0)
 368  22              EXIT
 369                CASE KFI KEND THEN
 370  23              EXIT
 371                FI
 372  24            statement
 373              OD
 374  25          IF isif = 0 THEN setlabel(w) FI
 375  27          IF tok
 376              CASE KELSE THEN
 377  28            next
 378                DO
 379  29              IF tok = KFI THEN
 380  30                next
 381  31                EXIT
 382                  FI
 383  32              IF tok = KEND THEN
 384  33                errorp(31)
 385  34                EXIT
 386                  FI
 387  35              statement
 388                OD
 389  36            setlabel(jumps)
 390              CASE KFI THEN
 391  37            next
 392              ELSE
 393  38            errorp(31)
 394              FI
 395            CASE KCASE THEN
 396  39          IF (t = NIL ORIF t = POBJ 1 ORIF basetype(t) = BPTR ORIF err = 1) ANDIF nerr = nerrors THEN
 397  40            errorp(110)
 398              FI
 399  41          selectstmt(t)
 400            ELSE
 401  42          errorp(32)
 402            FI
 403  43      END ifstmt
 404        
 405        END parp2
