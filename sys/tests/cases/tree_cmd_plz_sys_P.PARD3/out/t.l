plzsys 0.00                              
   1        ! P.PARD3.p: /usr/bin/plzsys 0x838e..0x8c02 (PLZ/SYS), its data 0x81ba..0x824e: the declarations of variables: data,
   2          parameters, locals; the types !
   3        
   4        pard3 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          IDENT := 1
   9          OINTERN := 1
  10          OEXTERN := 2
  11          OTYPE := 3
  12          STRTOK := 3
  13          OLOCAL := 6
  14          BPTR := 7
  15          BARRAY := 8
  16          OCONST := 8
  17          BRECORD := 9
  18          OLABEL := %0A
  19          ODIM := %0B
  20          OFWDTYP := %0C
  21          ASSIGN := %21
  22          KBYTE := %4B
  23          KWORD := %52
  24          KLONG := %54
  25          KINTEGER := %79
  26          KPROC := %8C
  27          KLINT := %8E
  28          KSINT := %91
  29        
  30        TYPE
  31          PB ^BYTE
  32          POBJ ^OBJ
  33          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  34        
  35        EXTERNAL
  36          dataspace PROCEDURE (WORD)
  37          databyte PROCEDURE (BYTE WORD)
  38          datastring PROCEDURE
  39          overflow PROCEDURE (WORD WORD) RETURNS (BYTE)
  40          dbgsym PROCEDURE (POBJ)
  41          error PROCEDURE (BYTE)
  42          errorp PROCEDURE (BYTE)
  43          empty3 PROCEDURE
  44          lookup PROCEDURE RETURNS (POBJ)
  45          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  46          next PROCEDURE
  47          trace PROCEDURE (BYTE)
  48          skipdecl PROCEDURE
  49          padding PROCEDURE (WORD BYTE) RETURNS (WORD)
  50          takeid PROCEDURE RETURNS (POBJ)
  51          firstid PROCEDURE RETURNS (POBJ)
  52          nextid PROCEDURE (POBJ) RETURNS (POBJ)
  53          pointertype PROCEDURE (BYTE) RETURNS (POBJ)
  54          recordtype PROCEDURE (BYTE) RETURNS (POBJ)
  55          arraytype PROCEDURE (BYTE) RETURNS (POBJ)
  56          initvars PROCEDURE (POBJ BYTE)
  57          idlist PROCEDURE (BYTE)
  58          procdecl PROCEDURE
  59          selectors PROCEDURE (POBJ BYTE) RETURNS (WORD POBJ)
  60          evenalign BYTE
  61          tbyte POBJ
  62          tshort POBJ
  63          tword POBJ
  64          tint POBJ
  65          tlong POBJ
  66          tlint POBJ
  67          tarray POBJ
  68          tconst POBJ
  69          taddr POBJ
  70          tstring POBJ
  71          tok BYTE
  72          ident PB
  73          declclass BYTE
  74          idlast POBJ
  75          idfirst POBJ
  76          idcount BYTE
  77          localsize WORD
  78        
  79        INTERNAL
  80          sccsid ARRAY [* BYTE] := '@[$]P.PARD3.p%T1.1 11/05/81 11:23:13 - 87wega3.2c.%00'
  81          dimension POBJ
  82          nextern WORD  ! the number of the next EXTERNAL object in use !
  83        
  84        GLOBAL
  85          datasize WORD
  86        
  87        GLOBAL
  88        
  89          ! The bytes before a variable of the type t at pos. !
  90          typepad PROCEDURE (t POBJ, pos WORD) RETURNS (r WORD)
  91          LOCAL
  92            n BYTE
  93            max BYTE
  94          ENTRY
  95   1        r := 0
  96   2        IF evenalign > 1 THEN
  97   3          IF basetype(t)
  98              CASE BARRAY THEN
  99   4            r := typepad(t^.link^.typ, pos)
 100              CASE BRECORD THEN
 101   5            max := 1
 102                DO
 103   6              t := t^.link
 104   7              IF t <> NIL THEN
 105   8                n := BYTE typepad(t^.typ, 1) + 1
 106   9                IF n > max THEN max := n FI
 107  11                IF max <> evenalign THEN REPEAT FI
 108                  FI
 109  12              EXIT
 110                OD
 111  12            r := padding(pos, max)
 112              ELSE
 113  13            max := BYTE t^.val
 114  14            IF evenalign > max THEN
 115  15              r := padding(pos, max)
 116                ELSE
 117  16              r := padding(pos, evenalign)
 118                FI
 119              FI
 120            FI
 121  17      END typepad
 122        
 123        INTERNAL
 124        
 125          ! Whether a structure has unused bytes. !
 126          hasgaps PROCEDURE (t POBJ) RETURNS (r BYTE)
 127          LOCAL
 128            f POBJ
 129            pos WORD
 130          ENTRY
 131   1        r := 0
 132   2        IF basetype(t)
 133            CASE BRECORD THEN
 134   3          f := t^.link
 135   4          pos := 0
 136              DO
 137   5            IF f = NIL THEN EXIT FI
 138   6            IF f^.val > pos THEN
 139   7              r := 1
 140   8              RETURN
 141                FI
 142   9            r := hasgaps(f^.typ)
 143  10            IF r = 1 THEN RETURN FI
 144  11            pos += f^.typ^.val
 145  12            f := f^.link
 146              OD
 147  13          IF t^.val > pos THEN r := 1 FI
 148            CASE BARRAY THEN
 149  15          r := hasgaps(t^.link^.typ)
 150            FI
 151  16      END hasgaps
 152        
 153        GLOBAL
 154        
 155          ! n bytes without a value (0 for a structure with gaps). !
 156          fillrest PROCEDURE (t POBJ, n WORD)
 157          ENTRY
 158   1        IF evenalign = 1 THEN
 159   2          dataspace(n)
 160            ELSE
 161   3          IF hasgaps(t) = 1 THEN
 162   4            databyte(0, n)
 163              ELSE
 164   5            dataspace(n)
 165              FI
 166            FI
 167   6      END fillrest
 168        
 169        INTERNAL
 170        
 171          ! Type and kind for all names of the list. !
 172          settypes PROCEDURE (t POBJ, kind BYTE)
 173          LOCAL
 174            o POBJ
 175          ENTRY
 176   1        trace(%24)
 177   2        empty3
 178   3        o := firstid
 179            DO
 180   4          IF o = NIL THEN EXIT FI
 181   5          o^.typ := t
 182   6          o^.kind := kind
 183   7          o := nextid(o)
 184            OD
 185   8      END settypes
 186        
 187        GLOBAL
 188        
 189          ! datasize += n; error 237 beyond 64 KB. !
 190          adddata PROCEDURE (n WORD)
 191          ENTRY
 192   1        IF overflow(datasize, n) = 1 THEN errorp(237) FI
 193   3        datasize += n
 194   4      END adddata
 195        
 196          ! An EXTERNAL object gets its number at its first use. !
 197          useextern PROCEDURE (o POBJ)
 198          ENTRY
 199   1        IF o^.kind = OEXTERN ANDIF o^.val = %FFFF THEN
 200   2          o^.val := nextern
 201   3          nextern += 1
 202   4          dbgsym(o)
 203            FI
 204   5      END useextern
 205        
 206          ! The names of the list become variables: their address; star 1: the size is not known yet (ARRAY [* ...]). !
 207          allocate PROCEDURE (t POBJ, kind BYTE) RETURNS (star BYTE)
 208          LOCAL
 209            o POBJ
 210            n WORD
 211          ENTRY
 212   1        trace(%1E)
 213   2        empty3
 214   3        star := 0
 215            DO
 216   4          o := takeid
 217   5          IF o = NIL THEN EXIT FI
 218   6          o^.typ := t
 219   7          o^.kind := kind
 220   8          IF kind
 221              CASE OEXTERN THEN
 222   9            REPEAT
 223              CASE OINTERN OGLOBAL THEN
 224  10            n := typepad(t, datasize)
 225  11            dataspace(n)
 226  12            adddata(n)
 227  13            o^.val := datasize
 228  14            IF t^.val = %FFFF THEN
 229  15              star := 1
 230                ELSE
 231  16              adddata(t^.val)
 232                FI
 233              CASE OLOCAL THEN
 234  17            localsize += typepad(t, localsize)
 235  18            o^.val := localsize
 236  19            localsize += t^.val
 237              ELSE
 238  20            errorp(245)
 239              FI
 240  21          dbgsym(o)
 241            OD
 242  22      END allocate
 243        
 244          ! The name of a type that is no structure, or NIL. !
 245          simpletype PROCEDURE RETURNS (t POBJ)
 246          ENTRY
 247   1        trace(%1F)
 248   2        empty3
 249   3        IF tok
 250            CASE KBYTE THEN
 251   4          next
 252   5          t := tbyte
 253            CASE KWORD THEN
 254   6          next
 255   7          t := tword
 256            CASE KLONG THEN
 257   8          next
 258   9          t := tlong
 259            CASE KINTEGER THEN
 260  10          next
 261  11          t := tint
 262            CASE KSINT THEN
 263  12          next
 264  13          t := tshort
 265            CASE KLINT THEN
 266  14          next
 267  15          t := tlint
 268            CASE IDENT THEN
 269  16          t := lookup
 270  17          IF t <> NIL THEN
 271  18            IF t^.kind = OTYPE THEN
 272  19              IF basetype(t) < BPTR THEN
 273  20                next
 274                  ELSE
 275  21                t := NIL
 276                  FI
 277                ELSE
 278  22              t := NIL
 279                FI
 280              FI
 281            ELSE
 282  23          t := NIL
 283            FI
 284  24      END simpletype
 285        
 286          ! A type; kind what is declared with it (OFIELD ..; 9 the target of a pointer or the elements of an array). !
 287          gettype PROCEDURE (kind BYTE) RETURNS (t POBJ)
 288          ENTRY
 289   1        trace(%20)
 290   2        empty3
 291   3        t := simpletype
 292   4        IF t = NIL THEN
 293   5          t := arraytype(kind)
 294   6          IF t = NIL THEN
 295   7            t := recordtype(kind)
 296   8            IF t = NIL THEN t := pointertype(kind) FI
 297              FI
 298            FI
 299  10      END gettype
 300        
 301          ! The current string as data. !
 302          putstring PROCEDURE
 303          ENTRY
 304   1        IF overflow(datasize, WORD ident^) = 1 THEN error(237) FI
 305   3        datasize += WORD ident^
 306   4        datastring
 307   5        next
 308   6      END putstring
 309        
 310          ! Behind a # (size 0): a variable with constant selectors, or a string: its type, its number or address, the offset;
 311            behind SIZEOF (size 1). !
 312          addrconst PROCEDURE (size BYTE) RETURNS (t POBJ, val WORD, off WORD, kind BYTE)
 313          LOCAL
 314            o POBJ
 315            mode BYTE
 316          ENTRY
 317   1        trace(%2A)
 318   2        empty3
 319   3        off := 0
 320   4        t := taddr
 321   5        taddr^.link := NIL
 322   6        IF tok
 323            CASE IDENT THEN
 324   7          o := lookup
 325   8          next
 326   9          IF o <> NIL THEN
 327  10            kind := o^.kind
 328  11            IF kind
 329                CASE OLABEL 9 ODIM OFWDTYP THEN
 330  12              errorp(101)
 331                CASE OTYPE OCONST THEN
 332  13              IF size = 1 THEN
 333  14                IF kind = OTYPE THEN
 334  15                  taddr^.link := o
 335                    ELSE
 336  16                  taddr^.link := tconst
 337                    FI
 338                  ELSE
 339  17                errorp(101)
 340                  FI
 341                ELSE
 342  18              IF size = 1 THEN
 343  19                mode := 0
 344                  ELSE
 345  20                mode := 1
 346  21                useextern(o)
 347  22                val := o^.val
 348                  FI
 349  23              off, taddr^.link := selectors(o^.typ, mode)
 350                FI
 351              ELSE
 352  24            errorp(50)
 353              FI
 354            CASE STRTOK THEN
 355  25          IF size = 1 THEN errorp(101) FI
 356  27          t := tstring
 357  28          val := datasize
 358  29          kind := OINTERN
 359  30          putstring
 360            ELSE
 361  31          IF size = 1 THEN taddr^.link := simpletype FI
 362  33          IF taddr^.link = NIL THEN
 363  34            error(101)
 364  35            next
 365              FI
 366            FI
 367  36      END addrconst
 368        
 369          ! The declarations of a GLOBAL, INTERNAL or EXTERNAL class. !
 370          vardecls PROCEDURE
 371          LOCAL
 372            t POBJ
 373            star BYTE
 374            n BYTE
 375          ENTRY
 376   1        trace(%23)
 377   2        empty3
 378            DO
 379   3          IF tok <> IDENT THEN EXIT FI
 380   4          idlist(0)
 381   5          IF tok = KPROC THEN
 382   6            procdecl
 383              ELSE
 384   7            t := gettype(declclass)
 385   8            IF t <> NIL THEN
 386   9              IF declclass <> OEXTERN THEN
 387  10                IF tok = ASSIGN THEN
 388  11                  next
 389  12                  settypes(t, declclass)
 390  13                  initvars(t, declclass)
 391                    ELSE
 392  14                  n := idcount
 393  15                  star := allocate(t, declclass)
 394  16                  fillrest(t, t^.val * WORD n)
 395  17                  IF t^.typ = tarray THEN
 396  18                    dimension := t^.link
 397  19                    IF dimension^.id = PB 1 THEN error(64) FI
 398                      FI
 399                    FI
 400                  ELSE
 401  21                star := allocate(t, declclass)
 402  22                IF tok = ASSIGN THEN
 403  23                  error(82)
 404  24                  skipdecl
 405                    FI
 406                  FI
 407                ELSE
 408  25              error(60)
 409                FI
 410              FI
 411            OD
 412  26      END vardecls
 413        
 414          ! An object to the list of the names being declared. !
 415          addid PROCEDURE (o POBJ)
 416          ENTRY
 417   1        empty3
 418   2        IF idlast = NIL THEN
 419   3          idlast := o
 420   4          idfirst := idlast
 421            ELSE
 422   5          idlast^.link := o
 423   6          idlast := o
 424            FI
 425   7        idlast^.link := NIL
 426   8        idcount += 1
 427   9      END addid
 428        
 429        END pard3
