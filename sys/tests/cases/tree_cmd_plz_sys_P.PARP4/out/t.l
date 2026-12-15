plzsys 0.00                              
   1        ! P.PARP4.p: /usr/bin/plzsys 0xb848..0xbe18 (PLZ/SYS), its data 0x85b8..0x8620: calls and assignments !
   2        
   3        parp4 MODULE
   4        
   5        CONSTANT
   6          U80 := 0
   7          BBYTE := 1
   8          IDENT := 1
   9          BSHORT := 4
  10          OPARM := 4
  11          BPTR := 7
  12          LPAR := 9
  13          RPAR := %0A
  14          EQ := %10
  15          ASSIGN := %21
  16          ADDTO := %22
  17          SUBFROM := %23
  18        
  19        TYPE
  20          PB ^BYTE
  21          POBJ ^OBJ
  22          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  23          PPOBJ ^POBJ
  24        
  25        EXTERNAL
  26          beginleft PROCEDURE
  27          endleft PROCEDURE
  28          copyleft PROCEDURE
  29          store_pseudo PROCEDURE (BYTE WORD)
  30          store PROCEDURE (BYTE)
  31          storestruct PROCEDURE (WORD)
  32          copystruct PROCEDURE (WORD)
  33          isstruct PROCEDURE RETURNS (BYTE PB PB)
  34          dropcode PROCEDURE (PB PB)
  35          gencall PROCEDURE (POBJ BYTE)
  36          assign PROCEDURE (BYTE POBJ)
  37          reserve PROCEDURE (WORD)
  38          error PROCEDURE (BYTE)
  39          errorp PROCEDURE (BYTE)
  40          empty3 PROCEDURE
  41          lookup PROCEDURE RETURNS (POBJ)
  42          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  43          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  44          compatible PROCEDURE (POBJ POBJ) RETURNS (BYTE)
  45          next PROCEDURE
  46          trace PROCEDURE (BYTE)
  47          skipto PROCEDURE (BYTE)
  48          skipstmt PROCEDURE
  49          useextern PROCEDURE (POBJ)
  50          expr PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  51          leftside PROCEDURE (POBJ) RETURNS (POBJ)
  52          nerrors WORD
  53          machine BYTE
  54          noext BYTE
  55          tproc POBJ
  56          tconst POBJ
  57          tok BYTE
  58        
  59        INTERNAL
  60          sccsid ARRAY [* BYTE] := '@[$]P.PARP4.p%T1.2 04/21/82 11:39:16 - 87wega3.2c.%00'
  61          targets ARRAY [32 BYTE]  ! the types of the variables before the := (a, b := f) !
  62          targget PPOBJ
  63          targput PPOBJ
  64          targcnt BYTE
  65        
  66        INTERNAL
  67        
  68          notargets PROCEDURE
  69          ENTRY
  70   1        empty3
  71   2        targcnt := 0
  72   3        targget := PPOBJ #targets[0]
  73   4        targput := PPOBJ #targets[0]
  74   5      END notargets
  75        
  76          ! Error 233 at 16. !
  77          addtarget PROCEDURE (t POBJ)
  78          ENTRY
  79   1        empty3
  80   2        IF targcnt = %10 THEN
  81   3          error(233)
  82            ELSE
  83   4          targput^ := t
  84   5          targput := INC targput
  85   6          targcnt += 1
  86            FI
  87   7      END addtarget
  88        
  89          nexttarget PROCEDURE RETURNS (t POBJ)
  90          ENTRY
  91   1        empty3
  92   2        IF targget = targput THEN
  93   3          t := NIL
  94            ELSE
  95   4          t := targget^
  96   5          targget := INC targget
  97            FI
  98   6      END nexttarget
  99        
 100        GLOBAL
 101        
 102          ! A call; use 0: as a statement, 1: in an expression (one result), 2: behind :=. !
 103          call PROCEDURE (p POBJ, use BYTE) RETURNS (t POBJ)
 104          LOCAL
 105            o POBJ
 106            nparm WORD
 107            nres WORD
 108            size WORD
 109            rsize WORD
 110            parm POBJ
 111            res POBJ
 112            t2 POBJ
 113            psize BYTE
 114            w WORD
 115            n WORD
 116            u1 ARRAY [3 BYTE]
 117            b BYTE
 118          ENTRY
 119   1        trace(%56)
 120   2        empty3
 121   3        next
 122   4        nparm := 0
 123   5        nres := 0
 124   6        size := 0
 125   7        rsize := 0
 126   8        o := p^.link
 127   9        parm := o
 128            DO
 129  10          IF o = NIL ORIF o^.kind <> OPARM THEN EXIT FI
 130  11          nparm += 1
 131  12          o := o^.link
 132            OD
 133  13        res := o
 134            DO
 135  14          IF o = NIL THEN EXIT FI
 136  15          nres += 1
 137  16          n := o^.typ^.val
 138  17          size += n AND 1 + n
 139  18          IF machine <> U80 THEN rsize += n FI
 140  20          o := o^.link
 141            OD
 142  21        psize := 5
 143  22        IF use = 1 THEN
 144  23          IF nres <> 1 THEN
 145  24            errorp(130)
 146  25            skipstmt
 147  26            t := NIL
 148  27            RETURN
 149              FI
 150  28          psize := typesize(res)
 151            FI
 152  29        IF use = 0 ANDIF nres <> 0 THEN
 153  30          errorp(131)
 154  31          skipstmt
 155  32          t := NIL
 156            ELSE
 157  33          reserve(size)
 158  34          IF size <> 0 THEN store_pseudo(5, rsize) FI
 159  36          IF tok = LPAR THEN
 160  37            next
 161                DO
 162  38              IF tok = RPAR THEN EXIT FI
 163  39              IF nparm = 0 THEN
 164  40                error(136)
 165  41                skipto(RPAR)
 166                  ELSE
 167  42                nparm -= 1
 168  43                t2, w, w, w := expr(parm^.typ)
 169  44                IF t2 = tconst THEN
 170  45                  b := basetype(parm^.typ)
 171  46                  IF b = BBYTE ORIF b = BSHORT THEN store_pseudo(4, 0) FI
 172                    FI
 173  48                IF t2 <> NIL THEN
 174  49                  IF compatible(t2, parm^.typ) = 0 THEN errorp(156) FI
 175                    ELSE
 176  51                  error(157)
 177  52                  IF tok <> RPAR THEN next FI
 178                    FI
 179                  FI
 180  54              parm := parm^.link
 181                OD
 182  55            next
 183              FI
 184  56          IF nparm > 0 THEN errorp(135) FI
 185  58          useextern(p)
 186  59          gencall(p, psize)
 187  60          IF use = 1 THEN
 188  61            t := res^.typ
 189              ELSE
 190  62            t := NIL
 191  63            IF use <> 0 THEN
 192                  DO
 193  64                o := nexttarget
 194  65                IF o = NIL THEN EXIT FI
 195  66                IF nres = 0 THEN
 196  67                  errorp(134)
 197  68                  EXIT
 198                    FI
 199  69                IF compatible(res^.typ, o) = 0 THEN errorp(158) FI
 200  71                nres -= 1
 201  72                res := res^.link
 202                  OD
 203  73              IF nres > 0 THEN errorp(133) FI
 204                FI
 205              FI
 206            FI
 207  75      END call
 208        
 209          ! v := e, v += e, v -= e; a, b := f(...). !
 210          assignment PROCEDURE (o POBJ)
 211          LOCAL
 212            t POBJ
 213            t2 POBJ
 214            w WORD
 215            op BYTE
 216            nerr WORD
 217            size BYTE
 218            struct BYTE
 219            p1 PB
 220            p2 PB
 221          ENTRY
 222   1        trace(%54)
 223   2        empty3
 224   3        notargets
 225   4        beginleft
 226   5        t := leftside(o)
 227   6        size := typesize(t)
 228   7        IF tok = EQ THEN
 229   8          error(44)
 230   9          tok := ASSIGN
 231            FI
 232  10        IF tok
 233            CASE ASSIGN ADDTO SUBFROM THEN
 234  11          IF tok <> ASSIGN ANDIF (basetype(t) = BPTR ORIF size = 0) THEN error(44) FI
 235  13          op := tok
 236  14          next
 237  15          endleft
 238  16          nerr := nerrors
 239  17          t2, w, w, w := expr(t)
 240  18          IF nerrors = nerr THEN
 241  19            IF t2 <> NIL THEN
 242  20              IF t2 <> POBJ 1 THEN
 243  21                IF compatible(t2, t) = 1 THEN
 244  22                  struct, p1, p2 := isstruct
 245  23                  IF struct = 1 THEN dropcode(p1, p2) FI
 246  25                  copyleft
 247  26                  IF noext <> 0 ANDIF size = 0 THEN errorp(153) FI
 248  28                  IF struct = 1 THEN
 249  29                    copystruct(t^.val)
 250                      ELSE
 251  30                    assign(op, t)
 252                      FI
 253                    ELSE
 254  31                  errorp(160)
 255                    FI
 256                  ELSE
 257  32                errorp(115)
 258                  FI
 259                ELSE
 260  33              error(115)
 261                FI
 262              FI
 263            CASE IDENT THEN
 264  34          addtarget(t)
 265              DO
 266  35            IF size <> 0 THEN
 267  36              store(size)
 268                ELSE
 269  37              storestruct(t^.val)
 270                FI
 271  38            IF tok <> IDENT THEN EXIT FI
 272  39            o := lookup
 273  40            IF o = NIL THEN
 274  41              error(50)
 275  42              next
 276                ELSE
 277  43              t := leftside(o)
 278  44              addtarget(t)
 279  45              size := typesize(t)
 280                FI
 281              OD
 282  46          IF tok = ASSIGN THEN
 283  47            endleft
 284  48            next
 285  49            o := lookup
 286  50            IF o = NIL THEN
 287  51              error(51)
 288  52              skipstmt
 289                ELSE
 290  53              IF o^.typ = tproc THEN
 291  54                o := call(o, 2)
 292  55                copyleft
 293                  ELSE
 294  56                error(132)
 295  57                skipstmt
 296                  FI
 297                FI
 298              ELSE
 299  58            error(44)
 300              FI
 301            ELSE
 302  59          error(44)
 303            FI
 304  60      END assignment
 305        
 306        END parp4
