plzsys 0.00                              
   1        ! P.PARD6.p: /usr/bin/plzsys 0x9d6a..0xa52e (PLZ/SYS), its data 0x834a..0x83dc: the list of tokens of the initial
   2          values: written and read !
   3        
   4        pard6 MODULE
   5        
   6        CONSTANT
   7          IDENT := 1
   8          NUMBER := 2
   9          OTYPE := 3
  10          OCONST := 8
  11          LBRACK := %0B
  12          RBRACK := %0C
  13          NUMSGN := %0E
  14          QUEST := %13
  15          DOTS3 := %26
  16          KDEC := %39
  17          KINC := %3B
  18          KNIL := %3F
  19          KBYTE := %4B
  20          KTYPE := %51
  21          KWORD := %52
  22          KLONG := %54
  23          KINTEGER := %79
  24          KLINT := %8E
  25          KSINT := %91
  26        
  27        TYPE
  28          PB ^BYTE
  29          POBJ ^OBJ
  30          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  31        
  32        EXTERNAL
  33          getw PROCEDURE (PB) RETURNS (WORD)
  34          putwat PROCEDURE (PB WORD)
  35          error PROCEDURE (BYTE)
  36          errorp PROCEDURE (BYTE)
  37          empty3 PROCEDURE
  38          lookup PROCEDURE RETURNS (POBJ)
  39          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  40          roottype PROCEDURE (POBJ) RETURNS (POBJ)
  41          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  42          wrptr PROCEDURE (POBJ) RETURNS (BYTE)
  43          getptr PROCEDURE RETURNS (WORD)
  44          next PROCEDURE
  45          trace PROCEDURE (BYTE)
  46          constexpr PROCEDURE RETURNS (BYTE WORD)
  47          addrconst PROCEDURE (BYTE) RETURNS (POBJ WORD WORD BYTE)
  48          initvalue PROCEDURE (POBJ) RETURNS (BYTE)
  49          initlist PROCEDURE (BYTE POBJ) RETURNS (BYTE)
  50          rdbyte PROCEDURE RETURNS (BYTE)
  51          rdword PROCEDURE RETURNS (WORD)
  52          initconv PROCEDURE RETURNS (BYTE POBJ WORD WORD BYTE BYTE)
  53          codeptr PB
  54          codebuf ARRAY [1000 BYTE]
  55          codeend BYTE
  56          tpointer POBJ
  57          taddr POBJ
  58          tstring POBJ
  59          tok BYTE
  60        
  61        INTERNAL
  62          sccsid ARRAY [* BYTE] := '@[$]P.PARD6.p%T1.1 11/05/81 11:26:36 - 87wega3.2c.%00'
  63        
  64        GLOBAL
  65          itok BYTE  ! the current token of the list !
  66        
  67        INTERNAL
  68          iwide WORD  ! %8000: the numbers of the run are words, 0: bytes, 1: no run is open !
  69          runpos PB  ! the place of the length of a run !
  70          runleft WORD
  71        
  72        GLOBAL
  73        
  74          ! The next token of the list. !
  75          rdtok PROCEDURE
  76          ENTRY
  77   1        trace(%72)
  78   2        iwide := 1
  79   3        IF codeptr < #codeend THEN
  80   4          codeptr := INC codeptr
  81   5          itok := codeptr^
  82            ELSE
  83   6          errorp(243)
  84            FI
  85   7      END rdtok
  86        
  87          ! The address behind a #. !
  88          rdaddr PROCEDURE RETURNS (t POBJ, a POBJ, off WORD, kind BYTE)
  89          ENTRY
  90   1        iwide := 1
  91   2        codeptr := INC codeptr
  92   3        t := POBJ getptr
  93   4        a := POBJ getptr
  94   5        off := rdword
  95   6        kind := rdbyte
  96   7        itok := codeptr^
  97   8      END rdaddr
  98        
  99          ! The next number of a run. !
 100          rdnum PROCEDURE RETURNS (v WORD)
 101          LOCAL
 102            w WORD
 103          ENTRY
 104   1        IF iwide = 1 THEN
 105   2          IF codeptr^ <> 2 THEN errorp(254) FI
 106   4          codeptr := INC codeptr
 107   5          w := rdword
 108   6          runleft := w AND %7FFF
 109   7          iwide := w AND %8000
 110            FI
 111   8        IF iwide = %8000 THEN
 112   9          v := rdword
 113            ELSE
 114  10          v := WORD rdbyte
 115            FI
 116  11        runleft -= 1
 117  12        IF runleft = 0 THEN
 118  13          itok := codeptr^
 119  14          iwide := 1
 120            ELSE
 121  15          IF runleft < 0 THEN errorp(241) FI
 122            FI
 123  17      END rdnum
 124        
 125          ! The place in the list, !
 126          markinit PROCEDURE RETURNS (p PB, wide WORD, t BYTE, left WORD)
 127          ENTRY
 128   1        p := codeptr
 129   2        wide := iwide
 130   3        t := itok
 131   4        left := runleft
 132   5      END markinit
 133        
 134          ! back to it. !
 135          resetinit PROCEDURE (p PB, wide WORD, t BYTE, left WORD)
 136          ENTRY
 137   1        codeptr := p
 138   2        iwide := wide
 139   3        itok := t
 140   4        runleft := left
 141   5      END resetinit
 142        
 143        INTERNAL
 144        
 145          ! A byte into the list (error 234: full). !
 146          wrbyte PROCEDURE (b BYTE) RETURNS (bad BYTE)
 147          ENTRY
 148   1        trace(%6F)
 149   2        bad := 0
 150   3        IF codeptr < #codeend THEN
 151   4          codeptr^ := b
 152   5          codeptr := INC codeptr
 153            ELSE
 154   6          errorp(234)
 155   7          bad := 1
 156            FI
 157   8      END wrbyte
 158        
 159        GLOBAL
 160        
 161          wrword PROCEDURE (w WORD) RETURNS (bad BYTE)
 162          LOCAL
 163            p PB
 164          ENTRY
 165   1        p := PB #w
 166   2        bad := wrbyte(p^)
 167   3        p := INC p
 168   4        bad := wrbyte(p^)
 169   5      END wrword
 170        
 171        INTERNAL
 172        
 173          ! A constant expression. !
 174          initconst PROCEDURE RETURNS (op BYTE, v WORD, off WORD, kind BYTE, bad BYTE)
 175          LOCAL
 176            w WORD
 177          ENTRY
 178   1        bad := 0
 179   2        op, w := constexpr
 180   3        v := w
 181   4        kind := OCONST
 182   5        off := 0
 183   6        IF op <> NUMBER THEN
 184   7          error(80)
 185   8          bad := 1
 186   9          next
 187            FI
 188  10      END initconst
 189        
 190        GLOBAL
 191        
 192          ! One value: constant, #variable, #'text', INC and DEC of it, ?, NIL; %92 and %93 stand for an external variable. !
 193          initprim PROCEDURE RETURNS (op BYTE, t POBJ, v WORD, off WORD, kind BYTE, bad BYTE)
 194          LOCAL
 195            w WORD
 196            base POBJ
 197            o POBJ
 198            u1 WORD
 199            op2 BYTE
 200          ENTRY
 201   1        trace(%75)
 202   2        empty3
 203   3        bad := 0
 204   4        IF tok
 205            CASE NUMSGN THEN
 206   5          next
 207   6          IF tok = IDENT THEN o := lookup FI
 208   8          t, w, off, kind := addrconst(0)
 209   9          v := w
 210  10          IF t = NIL THEN
 211  11            bad := 1
 212  12            errorp(80)
 213              ELSE
 214  13            IF t = taddr THEN
 215  14              t := t^.link
 216  15              IF v = %FFFF THEN
 217  16                v := WORD o
 218  17                op := %92
 219                  ELSE
 220  18                op := NUMSGN
 221                  FI
 222                ELSE
 223  19              IF t = tstring THEN
 224  20                op := KTYPE
 225                  ELSE
 226  21                errorp(253)
 227                  FI
 228                FI
 229              FI
 230            CASE KINC KDEC THEN
 231  22          op2 := tok
 232  23          next
 233  24          op, t, v, off, kind, bad := initprim
 234  25          IF bad <> 1 THEN
 235  26            base := roottype(t)
 236  27            IF (op = KTYPE ORIF op = %93) ANDIF base <> NIL ANDIF base^.typ = tpointer THEN
 237  28              base := base^.link
 238                ELSE
 239  29              IF op
 240                  CASE NUMSGN %92 THEN
 241                  ELSE
 242  30                errorp(151)
 243  31                bad := 1
 244  32                RETURN
 245                  FI
 246                FI
 247  33            IF op2 = KINC THEN
 248  34              off += base^.val
 249                ELSE
 250  35              off -= base^.val
 251                FI
 252              FI
 253            CASE IDENT THEN
 254  36          o := lookup
 255  37          IF o <> NIL ANDIF o^.kind = OTYPE THEN
 256  38            op, t, v, off, kind, bad := initconv
 257              ELSE
 258  39            op, v, off, kind, bad := initconst
 259              FI
 260            CASE KNIL QUEST THEN
 261  40          op := tok
 262  41          next
 263  42          IF op = KNIL THEN
 264  43            t := tpointer
 265              ELSE
 266  44            t := NIL
 267              FI
 268  45          v := 0
 269  46          off := 0
 270  47          kind := OCONST
 271            CASE KBYTE KSINT KWORD KINTEGER KLONG KLINT THEN
 272  48          op, t, v, off, kind, bad := initconv
 273            CASE NUMBER THEN
 274  49          op, v, off, kind, bad := initconst
 275            ELSE
 276  50          op, v, off, kind, bad := initconst
 277            FI
 278  51      END initprim
 279        
 280        INTERNAL
 281        
 282          ! A number: runs of bytes or words with their length. !
 283          wrnum PROCEDURE (n WORD) RETURNS (bad BYTE)
 284          LOCAL
 285            w WORD
 286          ENTRY
 287   1        IF n > %FF THEN
 288   2          w := %8000
 289            ELSE
 290   3          w := 0
 291            FI
 292   4        IF w <> iwide THEN
 293   5          bad := wrbyte(NUMBER)
 294   6          runpos := codeptr
 295   7          bad := wrword(w)
 296   8          iwide := w
 297            FI
 298   9        IF iwide = %8000 THEN
 299  10          bad := wrword(n)
 300            ELSE
 301  11          bad := wrbyte(BYTE n)
 302            FI
 303  12        putwat(runpos, getw(runpos) + 1)
 304  13      END wrnum
 305        
 306        GLOBAL
 307        
 308          ! The whole initial value into the list. !
 309          readinit PROCEDURE RETURNS (bad BYTE)
 310          LOCAL
 311            v WORD
 312            depth WORD
 313            off WORD
 314            op BYTE
 315            kind BYTE
 316            u1 WORD
 317            t POBJ
 318            p PB
 319          ENTRY
 320   1        trace(%6E)
 321   2        bad := 0
 322   3        codeptr := #codebuf[0]
 323   4        depth := 0
 324   5        iwide := 1
 325            DO
 326   6          IF tok
 327              CASE LBRACK THEN
 328   7            depth += 1
 329   8            bad := wrbyte(tok)
 330   9            iwide := 1
 331  10            next
 332              CASE RBRACK THEN
 333  11            depth -= 1
 334  12            bad := wrbyte(tok)
 335  13            iwide := 1
 336  14            next
 337              CASE QUEST DOTS3 KNIL THEN
 338  15            bad := wrbyte(tok)
 339  16            iwide := 1
 340  17            next
 341              ELSE
 342  18            op, t, v, off, kind, bad := initprim
 343  19            IF bad = 0 THEN
 344  20              IF op
 345                  CASE NUMSGN KTYPE %92 %93 THEN
 346  21                iwide := 1
 347  22                bad := wrbyte(op)
 348  23                bad := wrptr(t)
 349  24                bad := wrptr(POBJ v)
 350  25                bad := wrword(off)
 351  26                bad := wrbyte(kind)
 352                  CASE NUMBER THEN
 353  27                bad := wrnum(v)
 354                  ELSE
 355  28                errorp(251)
 356                  FI
 357                FI
 358              FI
 359  29          IF bad = 1 ORIF depth = 0 THEN EXIT FI
 360            OD
 361  30        p := DEC codeptr
 362  31        codeptr := DEC #codebuf[0]
 363  32        rdtok
 364  33      END readinit
 365        
 366          ! The value of a variable or element of the type t. !
 367          inittype PROCEDURE (t POBJ) RETURNS (bad BYTE)
 368          ENTRY
 369   1        IF typesize(t) <> 0 THEN
 370   2          bad := initvalue(t)
 371            ELSE
 372   3          bad := initlist(basetype(t), t)
 373            FI
 374   4      END inittype
 375        
 376        END pard6
