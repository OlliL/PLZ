plzsys 0.00                              
   1        ! P.PARD5.p: /usr/bin/plzsys 0x94d4..0x9d6a (PLZ/SYS), its data 0x82e2..0x834a: the initial values: they are first
   2          read into codebuf as a list of tokens (readinit), then given to the variables by their types !
   3        
   4        pard5 MODULE
   5        
   6        CONSTANT
   7          BBYTE := 1
   8          BWORD := 2
   9          BLONG := 3
  10          STRTOK := 3
  11          BSHORT := 4
  12          BINT := 5
  13          BLINT := 6
  14          BPTR := 7
  15          BARRAY := 8
  16          BRECORD := 9
  17        
  18        TYPE
  19          PB ^BYTE
  20          POBJ ^OBJ
  21          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  22        
  23        EXTERNAL
  24          dataaddr PROCEDURE (WORD WORD BYTE WORD)
  25          dataspace PROCEDURE (WORD)
  26          databyte PROCEDURE (BYTE WORD)
  27          dataword PROCEDURE (WORD WORD)
  28          datalong PROCEDURE (WORD WORD)
  29          datarep PROCEDURE (WORD)
  30          datastring PROCEDURE
  31          error PROCEDURE (BYTE)
  32          errorp PROCEDURE (BYTE)
  33          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  34          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  35          compatible PROCEDURE (POBJ POBJ) RETURNS (BYTE)
  36          next PROCEDURE
  37          trace PROCEDURE (BYTE)
  38          skipdecl PROCEDURE
  39          fillrest PROCEDURE (POBJ WORD)
  40          adddata PROCEDURE (WORD)
  41          allocate PROCEDURE (POBJ BYTE) RETURNS (BYTE)
  42          rdtok PROCEDURE
  43          rdaddr PROCEDURE RETURNS (POBJ POBJ WORD BYTE)
  44          rdnum PROCEDURE RETURNS (WORD)
  45          markinit PROCEDURE RETURNS (PB WORD BYTE WORD)
  46          resetinit PROCEDURE (PB WORD BYTE WORD)
  47          readinit PROCEDURE RETURNS (BYTE)
  48          inittype PROCEDURE (POBJ) RETURNS (BYTE)
  49          codeptr PB
  50          codeend BYTE
  51          tpointer POBJ
  52          tok BYTE
  53          ident PB
  54          idcount BYTE
  55          itok BYTE
  56        
  57        INTERNAL
  58          sccsid ARRAY [* BYTE] := '@[$]P.PARD5.p%T1.1 11/05/81 11:25:26 - 87wega3.2c.%00'
  59        
  60        INTERNAL
  61        
  62          ! A number for a simple type. !
  63          initsimple PROCEDURE (base BYTE, v WORD, isnum BYTE) RETURNS (bad BYTE)
  64          LOCAL
  65            hi WORD
  66          ENTRY
  67   1        bad := 0
  68   2        IF base
  69            CASE BBYTE BSHORT THEN
  70   3          IF v > %FF ANDIF v < %FF80 THEN
  71   4            errorp(120)
  72   5            bad := 1
  73              ELSE
  74   6            databyte(BYTE v, 1)
  75              FI
  76            CASE BWORD BINT THEN
  77   7          dataword(v, 1)
  78            CASE BLONG THEN
  79   8          datalong(0, v)
  80            CASE BLINT THEN
  81   9          IF v < %8000 THEN
  82  10            hi := 0
  83              ELSE
  84  11            hi := %FFFF
  85              FI
  86  12          datalong(hi, v)
  87            CASE BPTR THEN
  88  13          IF isnum = 0 THEN
  89  14            IF tpointer^.val = 2 THEN
  90  15              dataword(v, 1)
  91                ELSE
  92  16              datalong(0, v)
  93                FI
  94              ELSE
  95  17            errorp(141)
  96  18            bad := 1
  97              FI
  98            ELSE
  99  19          errorp(141)
 100  20          bad := 1
 101            FI
 102  21      END initsimple
 103        
 104        GLOBAL
 105        
 106          ! The value of a simple variable: a number, an address, ? or NIL. !
 107          initvalue PROCEDURE (t POBJ) RETURNS (bad BYTE)
 108          LOCAL
 109            a WORD
 110            off WORD
 111            kind BYTE
 112            op BYTE
 113            t2 POBJ
 114            a2 POBJ
 115          ENTRY
 116   1        trace(%66)
 117   2        bad := 0
 118   3        IF itok
 119            CASE %0E %92 THEN
 120   4          IF basetype(t) <> BPTR THEN
 121   5            errorp(141)
 122   6            bad := 1
 123              ELSE
 124   7            op := itok
 125   8            t2, a2, off, kind := rdaddr
 126   9            IF compatible(t2, t^.link) = 0 THEN
 127  10              errorp(141)
 128  11              bad := 1
 129                ELSE
 130  12              IF op = %92 THEN
 131  13                a := a2^.val
 132                  ELSE
 133  14                a := WORD a2
 134                  FI
 135  15              dataaddr(a, off, kind, 1)
 136                FI
 137              FI
 138            CASE %51 %93 THEN
 139  16          op := itok
 140  17          t2, a2, off, kind := rdaddr
 141  18          IF compatible(t2, t) = 0 THEN
 142  19            errorp(141)
 143  20            bad := 1
 144              ELSE
 145  21            IF op = %93 THEN
 146  22              a := a2^.val
 147                ELSE
 148  23              a := WORD a2
 149                FI
 150  24            IF kind <> 8 ANDIF WORD typesize(t2) = tpointer^.val THEN
 151  25              dataaddr(a, off, kind, 1)
 152                ELSE
 153  26              bad := initsimple(basetype(t2), a + off, 0)
 154                FI
 155              FI
 156            CASE %13 THEN
 157  27          dataspace(t^.val)
 158  28          rdtok
 159            CASE %3F THEN
 160  29          rdtok
 161  30          IF basetype(t) <> BPTR THEN
 162  31            errorp(141)
 163  32            bad := 1
 164              ELSE
 165  33            databyte(0, tpointer^.val)
 166              FI
 167            CASE %0C %0B THEN
 168  34          errorp(80)
 169  35          bad := 1
 170            CASE 2 THEN
 171  36          a := rdnum
 172  37          bad := initsimple(basetype(t), a, 1)
 173            ELSE
 174  38          errorp(252)
 175            FI
 176  39      END initvalue
 177        
 178        INTERNAL
 179        
 180          ! The first element of a structure (base %10: of the list of variables). !
 181          firstelem PROCEDURE (base BYTE, t POBJ) RETURNS (size WORD, elem POBJ, field POBJ)
 182          ENTRY
 183   1        IF base = %10 THEN
 184   2          size := WORD idcount * t^.val
 185   3          elem := t
 186            ELSE
 187   4          size := t^.val
 188   5          field := t^.link
 189   6          elem := field^.typ
 190            FI
 191   7      END firstelem
 192        
 193          ! The next one. !
 194          nextelem PROCEDURE (base BYTE, pos WORD, elem POBJ, field POBJ, t POBJ) RETURNS (newpos WORD, elem2 POBJ, field2 POBJ)
 195          LOCAL
 196            n WORD
 197          ENTRY
 198   1        IF base = BRECORD THEN
 199   2          field2 := field^.link
 200   3          IF field2 <> NIL THEN
 201   4            elem2 := field2^.typ
 202   5            n := field2^.val - field^.val
 203              ELSE
 204   6            elem2 := NIL
 205   7            n := t^.val - field^.val
 206              FI
 207   8          databyte(0, n - elem^.val)
 208   9          newpos := pos + n
 209            ELSE
 210  10          newpos := elem^.val + pos
 211  11          field2 := field
 212  12          elem2 := elem
 213            FI
 214  13      END nextelem
 215        
 216        GLOBAL
 217        
 218          ! A list [...] for a structure; ... repeats the last value. !
 219          initlist PROCEDURE (base BYTE, t POBJ) RETURNS (bad BYTE)
 220          LOCAL
 221            pos WORD
 222            size WORD
 223            op BYTE
 224            p PB
 225            wide WORD
 226            left WORD
 227            elem POBJ
 228            field POBJ
 229          ENTRY
 230   1        trace(%66)
 231   2        bad := 0
 232   3        IF itok <> %0B THEN
 233   4          errorp(43)
 234   5          bad := 1
 235            ELSE
 236   6          op := %FF
 237   7          rdtok
 238   8          pos := 0
 239   9          size, elem, field := firstelem(base, t)
 240              DO
 241  10            IF itok = %0C ORIF pos >= size THEN EXIT FI
 242  11            IF itok = %26 THEN
 243  12              IF base = BARRAY ANDIF field^.id = PB 1 THEN
 244  13                errorp(82)
 245  14                pos := size
 246                  ELSE
 247  15                IF op = %FF ORIF op = %13 THEN
 248  16                  fillrest(t, size - pos)
 249                    ELSE
 250  17                  IF base = BARRAY ANDIF basetype(elem) < BPTR ANDIF typesize(elem) <= 2 THEN
 251  18                    datarep(size - pos)
 252                      ELSE
 253                        DO
 254  19                      IF pos >= size ORIF bad = 1 THEN EXIT FI
 255  20                      resetinit(p, wide, op, left)
 256  21                      bad := inittype(elem)
 257  22                      pos, elem, field := nextelem(base, pos, elem, field, t)
 258                        OD
 259                      FI
 260                    FI
 261  23                pos := size
 262                  FI
 263  24              rdtok
 264  25              EXIT
 265                FI
 266  26            p, wide, op, left := markinit
 267  27            bad := inittype(elem)
 268  28            pos, elem, field := nextelem(base, pos, elem, field, t)
 269              OD
 270  29          IF itok <> %0C THEN
 271  30            errorp(82)
 272                DO
 273  31              rdtok
 274  32              IF itok = %0C ORIF codeptr >= #codeend THEN EXIT FI
 275                OD
 276              FI
 277  33          rdtok
 278  34          IF base = BARRAY ANDIF field^.id = PB 1 THEN
 279  35            t^.val := pos
 280  36            field^.val := pos / elem^.val
 281  37            IF pos = 0 THEN errorp(2) FI
 282              ELSE
 283  39            fillrest(t, size - pos)
 284              FI
 285            FI
 286  40      END initlist
 287        
 288        INTERNAL
 289        
 290          ! Strings for an ARRAY [* BYTE]. !
 291          initstring PROCEDURE (t POBJ)
 292          LOCAL
 293            n WORD
 294            b BYTE
 295          ENTRY
 296   1        b := basetype(t^.link^.typ)
 297   2        IF b <> BBYTE ANDIF b <> BSHORT THEN error(140) FI
 298   4        n := 0
 299            DO
 300   5          IF tok <> STRTOK THEN EXIT FI
 301   6          n += WORD ident^
 302   7          datastring
 303   8          next
 304            OD
 305   9        t^.val := n
 306  10        t^.link^.val := n
 307  11      END initstring
 308        
 309        GLOBAL
 310        
 311          ! Behind :=, the values of the variables of the list. !
 312          initvars PROCEDURE (t POBJ, kind BYTE)
 313          LOCAL
 314            bad BYTE
 315            star BYTE
 316          ENTRY
 317   1        trace(%65)
 318   2        IF tok = STRTOK ANDIF basetype(t) = BARRAY ANDIF t^.link^.id = PB 1 THEN
 319   3          initstring(t)
 320   4          star := allocate(t, kind)
 321            ELSE
 322   5          bad := readinit
 323   6          star := allocate(t, kind)
 324   7          IF bad = 0 THEN
 325   8            IF idcount > 1 THEN
 326   9              bad := initlist(%10, t)
 327                ELSE
 328  10              bad := inittype(t)
 329                FI
 330  11            IF star = 1 THEN
 331  12              IF bad = 1 THEN t^.val := 0 FI
 332  14              adddata(t^.val)
 333                FI
 334              ELSE
 335  15            errorp(82)
 336  16            skipdecl
 337              FI
 338            FI
 339  17      END initvars
 340        
 341          ! From the list of tokens: a byte, !
 342          rdbyte PROCEDURE RETURNS (b BYTE)
 343          ENTRY
 344   1        IF codeptr <= #codeend THEN
 345   2          b := codeptr^
 346   3          codeptr := INC codeptr
 347            ELSE
 348   4          errorp(243)
 349            FI
 350   5      END rdbyte
 351        
 352          ! a word. !
 353          rdword PROCEDURE RETURNS (w WORD)
 354          LOCAL
 355            p PB
 356          ENTRY
 357   1        p := PB #w
 358   2        p^ := rdbyte
 359   3        p := INC p
 360   4        p^ := rdbyte
 361   5      END rdword
 362        
 363        END pard5
