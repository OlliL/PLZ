plzsys 0.00                              
   1        ! P.PARD4.p: /usr/bin/plzsys 0x8c02..0x94d4 (PLZ/SYS), its data 0x824e..0x82e2: the list of the names being declared,
   2          the structured types !
   3        
   4        pard4 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          IDENT := 1
   9          OINTERN := 1
  10          OTYPE := 3
  11          OPARM := 4
  12          OFIELD := 5
  13          OLOCAL := 6
  14          BPTR := 7
  15          ORESULT := 7
  16          STAR := 7
  17          BARRAY := 8
  18          BRECORD := 9
  19          LBRACK := %0B
  20          ODIM := %0B
  21          OFWDTYP := %0C
  22          RBRACK := %0C
  23          CARET := %0F
  24          KARRAY := %5F
  25          KRECORD := %70
  26          NONE := %FF
  27        
  28        TYPE
  29          PB ^BYTE
  30          POBJ ^OBJ
  31          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  32        
  33        EXTERNAL
  34          dbgtype PROCEDURE (POBJ BYTE)
  35          error PROCEDURE (BYTE)
  36          errorp PROCEDURE (BYTE)
  37          empty3 PROCEDURE
  38          newobj PROCEDURE (PB BYTE) RETURNS (POBJ)
  39          lookup PROCEDURE RETURNS (POBJ)
  40          declare PROCEDURE RETURNS (POBJ BYTE)
  41          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  42          same PROCEDURE (PB PB BYTE) RETURNS (BYTE)
  43          next PROCEDURE
  44          trace PROCEDURE (BYTE)
  45          skipdecl PROCEDURE
  46          skipto PROCEDURE (BYTE)
  47          constexpr PROCEDURE RETURNS (BYTE WORD)
  48          padding PROCEDURE (WORD BYTE) RETURNS (WORD)
  49          typepad PROCEDURE (POBJ WORD) RETURNS (WORD)
  50          gettype PROCEDURE (BYTE) RETURNS (POBJ)
  51          addid PROCEDURE (POBJ)
  52          tbyte POBJ
  53          tpointer POBJ
  54          tarray POBJ
  55          trecord POBJ
  56          tok BYTE
  57          ident PB
  58        
  59        INTERNAL
  60          sccsid ARRAY [* BYTE] := '@[$]P.PARD4.p%T1.1 11/05/81 11:24:22 - 87wega3.2c.%00'
  61          dim POBJ
  62        
  63        GLOBAL
  64          idlast POBJ
  65          idfirst POBJ  ! the list of the names being declared !
  66          idcount BYTE
  67        
  68        GLOBAL
  69        
  70          ! Takes the first name of the list. !
  71          takeid PROCEDURE RETURNS (o POBJ)
  72          ENTRY
  73   1        empty3
  74   2        o := idfirst
  75   3        IF o <> NIL THEN
  76   4          idfirst := idfirst^.link
  77   5          o^.link := NIL
  78            FI
  79   6      END takeid
  80        
  81          firstid PROCEDURE RETURNS (o POBJ)
  82          ENTRY
  83   1        empty3
  84   2        o := idfirst
  85   3      END firstid
  86        
  87          nextid PROCEDURE (o POBJ) RETURNS (r POBJ)
  88          ENTRY
  89   1        empty3
  90   2        IF o = NIL THEN
  91   3          r := NIL
  92            ELSE
  93   4          r := o^.link
  94            FI
  95   5      END nextid
  96        
  97          clearids PROCEDURE
  98          ENTRY
  99   1        empty3
 100   2        idcount := 0
 101   3        idlast := NIL
 102   4        idfirst := NIL
 103   5      END clearids
 104        
 105          ! The declarations of a TYPE class. !
 106          typedecls PROCEDURE
 107          LOCAL
 108            t POBJ
 109            o POBJ
 110            err BYTE
 111          ENTRY
 112   1        trace(%29)
 113   2        empty3
 114            DO
 115   3          IF tok <> IDENT THEN EXIT FI
 116   4          clearids
 117   5          o, err := declare
 118   6          IF err <> 255 ANDIF o^.kind <> OFWDTYP THEN error(err) FI
 119   8          addid(o)
 120   9          next
 121  10          t := gettype(OTYPE)
 122  11          IF t = NIL THEN
 123  12            error(60)
 124  13            skipdecl
 125              ELSE
 126  14            IF t <> o THEN
 127  15              o := takeid
 128  16              o^.typ := t
 129  17              o^.val := t^.val
 130  18              o^.kind := OTYPE
 131  19              o^.link := t^.link
 132                FI
 133              FI
 134            OD
 135  20      END typedecls
 136        
 137          ! ^TYPE, also of a type declared later, or the name of a pointer type. !
 138          pointertype PROCEDURE (kind BYTE) RETURNS (t POBJ)
 139          LOCAL
 140            t2 POBJ
 141            err BYTE
 142            named BYTE
 143          ENTRY
 144   1        trace(%2B)
 145   2        empty3
 146   3        IF tok
 147            CASE CARET THEN
 148   4          named := 0
 149   5          IF kind
 150              CASE OTYPE THEN
 151   6            t := takeid
 152              CASE OLOCAL OPARM ORESULT THEN
 153   7            named := 1
 154   8            t := newobj(NIL, 1)
 155              ELSE
 156   9            t := newobj(NIL, 1)
 157              FI
 158  10          t^.typ := tpointer
 159  11          t^.val := tpointer^.val
 160  12          t^.kind := OTYPE
 161  13          next
 162  14          t2 := gettype(9)
 163  15          IF t2 <> NIL THEN
 164  16            IF t2^.kind
 165                CASE OTYPE OFWDTYP %FF THEN
 166                ELSE
 167  17              errorp(68)
 168  18              t2 := NIL
 169                FI
 170              ELSE
 171  19            IF tok = IDENT THEN
 172  20              t2, err := declare
 173  21              next
 174  22              IF err = 255 THEN
 175  23                t2^.kind := OFWDTYP
 176                  ELSE
 177  24                IF t2^.kind <> OFWDTYP THEN
 178  25                  errorp(68)
 179  26                  t2 := NIL
 180                    FI
 181                  FI
 182                ELSE
 183  27              errorp(68)
 184  28              t2 := NIL
 185                FI
 186              FI
 187  29          t^.link := t2
 188  30          dbgtype(t, named)
 189            CASE IDENT THEN
 190  31          t := lookup
 191  32          IF t <> NIL THEN
 192  33            IF basetype(t) <> BPTR THEN
 193  34              t := NIL
 194                ELSE
 195  35              next
 196                FI
 197              FI
 198            ELSE
 199  36          t := NIL
 200            FI
 201  37      END pointertype
 202        
 203        INTERNAL
 204        
 205          ! Error 97 when the record has a field of the name. !
 206          chkfield PROCEDURE (rec POBJ)
 207          ENTRY
 208            DO
 209   1          rec := rec^.link
 210   2          IF rec = NIL THEN RETURN FI
 211   3          IF same(ident, rec^.id, 0) = 1 THEN EXIT FI
 212            OD
 213   4        error(97)
 214   5      END chkfield
 215        
 216          ! The fields of a record. !
 217          fields PROCEDURE (rec POBJ) RETURNS (size WORD)
 218          LOCAL
 219            t POBJ
 220            o POBJ
 221            first POBJ
 222            last POBJ
 223            pad WORD
 224            max BYTE
 225            a BYTE
 226          ENTRY
 227   1        trace(%2C)
 228   2        empty3
 229   3        first := rec
 230   4        last := first
 231   5        size := 0
 232   6        max := 1
 233            DO
 234   7          IF tok <> IDENT THEN EXIT FI
 235              DO
 236   8            IF tok <> IDENT THEN EXIT FI
 237   9            o := lookup
 238  10            IF o <> NIL ANDIF o^.kind = OTYPE THEN EXIT FI
 239  11            chkfield(rec)
 240  12            o := newobj(ident, 1)
 241  13            first^.link := o
 242  14            first := o
 243  15            first^.link := NIL
 244  16            next
 245              OD
 246  17          t := gettype(OFIELD)
 247  18          IF t = NIL ORIF t = rec THEN
 248  19            error(67)
 249  20            t := tbyte
 250              FI
 251              DO
 252  21            IF last^.link = NIL THEN EXIT FI
 253  22            last := last^.link
 254  23            last^.typ := t
 255  24            a := BYTE typepad(t, 1) + 1
 256  25            IF a > max THEN max := a FI
 257  27            pad := padding(size, a)
 258  28            last^.val := size + pad
 259  29            size += t^.val + pad
 260  30            last^.kind := OFIELD
 261              OD
 262            OD
 263  31        size += padding(size, max)
 264  32      END fields
 265        
 266        GLOBAL
 267        
 268          recordtype PROCEDURE (kind BYTE) RETURNS (t POBJ)
 269          LOCAL
 270            n WORD
 271            named BYTE
 272          ENTRY
 273   1        trace(%2D)
 274   2        empty3
 275   3        IF tok
 276            CASE KRECORD THEN
 277   4          named := 0
 278   5          IF kind
 279              CASE OTYPE THEN
 280   6            t := takeid
 281              CASE OPARM ORESULT OLOCAL THEN
 282   7            t := newobj(NIL, 1)
 283   8            named := 1
 284              ELSE
 285   9            t := newobj(NIL, 1)
 286              FI
 287  10          t^.typ := trecord
 288  11          t^.kind := OTYPE
 289  12          next
 290  13          IF tok <> LBRACK THEN
 291  14            errorp(43)
 292              ELSE
 293  15            next
 294              FI
 295  16          n := fields(t)
 296  17          IF n = 0 THEN error(3) FI
 297  19          t^.val := n
 298  20          IF tok <> RBRACK THEN
 299  21            errorp(42)
 300              ELSE
 301  22            next
 302              FI
 303  23          dbgtype(t, named)
 304            CASE IDENT THEN
 305  24          t := lookup
 306  25          IF t <> NIL THEN
 307  26            IF basetype(t) <> BRECORD THEN
 308  27              t := NIL
 309                ELSE
 310  28              next
 311                FI
 312              FI
 313            ELSE
 314  29          t := NIL
 315            FI
 316  30      END recordtype
 317        
 318          ! ARRAY [n .. TYPE]; [* TYPE] takes its size from the initial values. !
 319          arraytype PROCEDURE (kind BYTE) RETURNS (t POBJ)
 320          LOCAL
 321            ndim BYTE
 322            k BYTE
 323            n WORD
 324            dimval WORD
 325            elem POBJ
 326            prev POBJ
 327            named BYTE
 328          ENTRY
 329   1        trace(%2E)
 330   2        empty3
 331   3        IF tok
 332            CASE KARRAY THEN
 333   4          named := 0
 334   5          IF kind
 335              CASE OTYPE THEN
 336   6            t := takeid
 337              CASE OPARM ORESULT OLOCAL THEN
 338   7            t := newobj(NIL, 1)
 339   8            named := 1
 340              ELSE
 341   9            t := newobj(NIL, 1)
 342              FI
 343  10          t^.typ := tarray
 344  11          t^.kind := OTYPE
 345  12          next
 346  13          IF tok <> LBRACK THEN
 347  14            errorp(43)
 348              ELSE
 349  15            next
 350              FI
 351  16          IF tok = STAR THEN
 352  17            IF idcount <> 1 ORIF kind <> OINTERN ANDIF kind <> OGLOBAL THEN error(63) FI
 353  19            ndim := 1
 354  20            n := %FFFF
 355  21            t^.link := newobj(NIL, 1)
 356  22            dim := t^.link
 357  23            dim^.kind := ODIM
 358  24            dim^.id := PB 1
 359  25            dim^.link := NIL
 360  26            dim^.val := %FFFF
 361  27            next
 362              ELSE
 363  28            ndim := 0
 364  29            n := 1
 365  30            prev := t
 366                DO
 367  31              k, dimval := constexpr
 368  32              IF k = NONE THEN EXIT FI
 369  33              IF dimval = 0 THEN error(2) FI
 370  35              ndim += 1
 371  36              dim := newobj(NIL, 1)
 372  37              prev^.link := dim
 373  38              dim^.val := dimval
 374  39              dim^.kind := ODIM
 375  40              dim^.id := NIL
 376  41              prev := dim
 377  42              n := n * dimval
 378                OD
 379  43            prev^.link := NIL
 380  44            IF ndim = 0 THEN
 381  45              error(65)
 382  46              t^.typ := tbyte
 383  47              t^.val := 1
 384  48              skipto(RBRACK)
 385  49              next
 386  50              RETURN
 387                FI
 388              FI
 389  51          elem := gettype(9)
 390  52          IF elem = NIL ORIF elem = t THEN
 391  53            error(66)
 392  54            skipto(RBRACK)
 393  55            elem := tbyte
 394              FI
 395  56          dim := t^.link
 396  57          dim^.typ := elem
 397  58          IF n <> %FFFF THEN t^.val := elem^.val * n FI
 398  60          IF tok <> RBRACK THEN
 399  61            errorp(42)
 400              ELSE
 401  62            next
 402              FI
 403  63          dbgtype(t, named)
 404            CASE IDENT THEN
 405  64          t := lookup
 406  65          IF t <> NIL THEN
 407  66            IF basetype(t) <> BARRAY THEN
 408  67              t := NIL
 409                ELSE
 410  68              next
 411                FI
 412              FI
 413            ELSE
 414  69          t := NIL
 415            FI
 416  70      END arraytype
 417        
 418        END pard4
