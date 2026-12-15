plzsys 0.00                              
   1        ! P.GENP3.p: /usr/bin/plzsys 0x28ba..0x313c (PLZ/SYS), its data 0x03d8..0x043c: jumps and labels: the jumps to a place
   2          not yet known form a chain through the code (the links behind the jump codes) !
   3        
   4        genp3 MODULE
   5        
   6        CONSTANT
   7          EQ := %10
   8          LT := %11
   9          GT := %12
  10          LE := %1E
  11          GE := %1F
  12          NE := %20
  13        
  14        TYPE
  15          PB ^BYTE
  16          PW ^WORD
  17        
  18        EXTERNAL
  19          msbfirst PROCEDURE (WORD) RETURNS (WORD)
  20          putz PROCEDURE (BYTE)
  21          putzw PROCEDURE (WORD)
  22          putzn PROCEDURE (WORD)
  23          storew PROCEDURE (WORD PB)
  24          store_ext PROCEDURE (BYTE BYTE BYTE WORD)
  25          backup PROCEDURE
  26          store_pseudo PROCEDURE (BYTE WORD)
  27          errorp PROCEDURE (BYTE)
  28          empty3 PROCEDURE
  29          subptr PROCEDURE (PB PB) RETURNS (WORD)
  30          trace PROCEDURE (BYTE)
  31          opc1 BYTE
  32          rand1 WORD
  33          ptr1 PB
  34          pc WORD
  35          uflpos BYTE
  36          prev_jp BYTE
  37          nerrors WORD
  38          codeptr PB
  39          codebuf ARRAY [1000 BYTE]
  40        
  41        INTERNAL
  42          sccsid ARRAY [* BYTE] := '@[$]P.GENP3.p%T1.1 11/05/81 10:23:29 - 87wega3.2c.%00'
  43        
  44        GLOBAL
  45          pjqp PW  ! the chain that the last jump was added to !
  46        
  47        INTERNAL
  48          caseop ARRAY [6 BYTE] := [0 3 2 0 %0E 0]  ! the code of a CASE by size !
  49        
  50        GLOBAL
  51        
  52          ! The word at p. !
  53          getw PROCEDURE (p PB) RETURNS (r WORD)
  54          LOCAL
  55            q PB
  56            s PB
  57          ENTRY
  58   1        q := p
  59   2        s := PB #r
  60   3        s^ := q^
  61   4        q := INC q
  62   5        s := INC s
  63   6        s^ := q^
  64   7      END getw
  65        
  66          ! w at p. !
  67          putwat PROCEDURE (p PB, w WORD)
  68          LOCAL
  69            q PB
  70            s PB
  71          ENTRY
  72   1        q := p
  73   2        s := PB #w
  74   3        q^ := s^
  75   4        q := INC q
  76   5        s := INC s
  77   6        q^ := s^
  78   7      END putwat
  79        
  80          ! The next jump of a chain and the place of the link. !
  81          chainnext PROCEDURE (ref WORD) RETURNS (next WORD, pos WORD)
  82          ENTRY
  83   1        IF ref = 0 THEN
  84   2          next := 0
  85   3          pos := 0
  86            ELSE
  87   4          pos := ref + 2
  88   5          IF codebuf[ref] < %A8 THEN
  89   6            IF codebuf[pos] >= %80 THEN
  90   7              pos += 2
  91                ELSE
  92   8              pos += 1
  93                FI
  94              FI
  95   9          next := getw(#codebuf[pos])
  96            FI
  97  10      END chainnext
  98        
  99          ! Fills in the jumps of a chain: the distance to adr. !
 100          fillchain PROCEDURE (ref WORD, adr WORD)
 101          LOCAL
 102            w WORD
 103            op WORD
 104            d WORD
 105            at WORD
 106            dist WORD
 107            pos WORD
 108          ENTRY
 109   1        trace(%DF)
 110   2        empty3
 111   3        IF nerrors = 0 THEN
 112              DO
 113   4            IF ref = 0 THEN EXIT FI
 114   5            at := msbfirst(getw(#codebuf[ref]))
 115   6            d := at AND %07FF
 116   7            op := at AND %F800
 117   8            dist := adr - d
 118   9            IF INTEGER dist < -%0400 ORIF INTEGER dist > %03FF THEN
 119  10              errorp(252)
 120  11              EXIT
 121                FI
 122  12            w := dist AND %07FF OR op
 123  13            storew(w, #codebuf[ref])
 124  14            ref, pos := chainnext(ref)
 125  15            storew(%3C * %0100, #codebuf[pos])
 126              OD
 127  16          uflpos := 0
 128            FI
 129  17      END fillchain
 130        
 131          ! The offset of a jump code in codebuf (behind its prefix). !
 132          codeoff PROCEDURE (p PB) RETURNS (r WORD)
 133          ENTRY
 134   1        r := subptr(p, #codebuf[0])
 135   2        IF p^ = %3E THEN r += 1 FI
 136   4      END codeoff
 137        
 138          ! The jump over the statements of a CASE to its table. !
 139          casejump PROCEDURE (size WORD) RETURNS (ref WORD, at WORD)
 140          ENTRY
 141   1        trace(%E2)
 142   2        empty3
 143   3        IF prev_jp = 1 THEN
 144   4          ref := 0
 145            ELSE
 146   5          store_ext(%3A, caseop[size], caseop[size], 0)
 147   6          putzw(0)
 148   7          ref := codeoff(DEC DEC codeptr)
 149   8          at := pc
 150   9          prev_jp := 1
 151            FI
 152  10      END casejump
 153        
 154          ! A jump to a known place. !
 155          jumpback PROCEDURE (op BYTE, size BYTE, adr WORD, n WORD)
 156          LOCAL
 157            d WORD
 158            w WORD
 159            b BYTE
 160          ENTRY
 161   1        IF prev_jp <> 1 THEN
 162   2          d := adr - (pc + 2)
 163   3          IF op <> %F8 THEN
 164   4            IF size = 4 THEN
 165   5              d -= 1
 166                ELSE
 167   6              IF size = 0 THEN
 168   7                IF n < %80 THEN
 169   8                  d -= 2
 170                    ELSE
 171   9                  d -= 3
 172                    FI
 173                  FI
 174                FI
 175              FI
 176  10          IF INTEGER d < -%0400 ORIF INTEGER d > %03FF THEN errorp(252) FI
 177  12          w := d AND %07FF
 178  13          IF uflpos = 1 ANDIF op = %F8 THEN
 179  14            fillchain(rand1, adr)
 180  15            backup
 181  16            IF prev_jp = 1 THEN RETURN FI
 182              FI
 183  17          b := BYTE (w / %0100) + op
 184  18          IF op <> %F8 ANDIF (size = 4 ORIF size = 0) THEN
 185  19            store_ext(%3E, b, op, d)
 186  20            putz(BYTE w)
 187  21            IF size = 0 THEN putzn(n) FI
 188              ELSE
 189  23            store_ext(0, b, op, d)
 190  24            putz(BYTE w)
 191              FI
 192  25          IF op = %F8 THEN
 193  26            prev_jp := 1
 194  27            pjqp := NIL
 195              FI
 196            FI
 197  28      END jumpback
 198        
 199          ! Joins two chains. !
 200          joinchain PROCEDURE (a WORD, b WORD) RETURNS (r WORD)
 201          LOCAL
 202            n WORD
 203            pos WORD
 204          ENTRY
 205   1        empty3
 206   2        IF nerrors = 0 THEN
 207   3          IF a = 0 THEN
 208   4            r := b
 209              ELSE
 210   5            r := a
 211   6            n := r
 212                DO
 213   7              n, pos := chainnext(n)
 214   8              IF n = 0 THEN EXIT FI
 215                OD
 216   9            putwat(#codebuf[pos], b)
 217              FI
 218            FI
 219  10      END joinchain
 220        
 221          ! A jump to a place not yet known: added to the chain. !
 222          jumpfwd PROCEDURE (op BYTE, size BYTE, chain PW, n WORD)
 223          LOCAL
 224            old WORD
 225            d WORD
 226          ENTRY
 227   1        trace(%DC)
 228   2        empty3
 229   3        IF prev_jp <> 1 THEN
 230   4          IF uflpos = 1 ANDIF op = %F8 THEN
 231   5            chain^ := joinchain(rand1, chain^)
 232   6            backup
 233   7            IF prev_jp = 1 THEN RETURN FI
 234              FI
 235   8          IF op = %F8 THEN size := 2 FI
 236  10          IF size
 237              CASE 4 THEN
 238  11            d := pc + 3
 239  12            store_ext(%3E, BYTE (d / %0100) + op, op, 0)
 240  13            putz(BYTE d)
 241              CASE 0 THEN
 242  14            IF n < %80 THEN
 243  15              d := pc + 4
 244                ELSE
 245  16              d := pc + 5
 246                FI
 247  17            store_ext(%3E, BYTE (d / %0100) + op, op, 0)
 248  18            putz(BYTE d)
 249  19            putzn(n)
 250              ELSE
 251  20            d := pc + 2
 252  21            store_ext(0, BYTE (d / %0100) + op, op, 0)
 253  22            putz(BYTE d)
 254              FI
 255  23          old := chain^
 256  24          chain^ := codeoff(ptr1)
 257  25          store_pseudo(2, old)
 258  26          IF op = %F8 THEN
 259  27            prev_jp := 1
 260  28            pjqp := chain
 261              FI
 262            FI
 263  29      END jumpfwd
 264        
 265          ! The jump of a relation of numbers (taken when the relation is false). !
 266          reljump PROCEDURE (rel BYTE, signed BYTE, size BYTE) RETURNS (r WORD)
 267          LOCAL
 268            op BYTE
 269            unsop BYTE
 270          ENTRY
 271   1        trace(%E4)
 272   2        empty3
 273   3        IF signed = 0 THEN
 274   4          unsop := %28
 275            ELSE
 276   5          unsop := 0
 277            FI
 278   6        IF rel
 279            CASE NE THEN
 280   7          op := %A8
 281   8          unsop := 0
 282            CASE EQ THEN
 283   9          op := %D0
 284  10          unsop := 0
 285            CASE GE THEN
 286  11          op := %C0
 287            CASE LE THEN
 288  12          op := %C8
 289            CASE GT THEN
 290  13          op := %B0
 291            CASE LT THEN
 292  14          op := %B8
 293            ELSE
 294  15          errorp(251)
 295            FI
 296  16        r := 0
 297  17        jumpfwd(op + unsop, size, #r, 0)
 298  18      END reljump
 299        
 300          ! The jump of = or <> of structures of n bytes. !
 301          structjump PROCEDURE (rel BYTE, dir BYTE, n WORD) RETURNS (r WORD)
 302          LOCAL
 303            op BYTE
 304          ENTRY
 305   1        trace(%DB)
 306   2        empty3
 307   3        IF dir = 1 THEN
 308   4          dir := 0
 309            ELSE
 310   5          dir := %70 - %98
 311            FI
 312   6        IF rel
 313            CASE NE THEN
 314   7          op := %98
 315            CASE EQ THEN
 316   8          op := %A0
 317            ELSE
 318   9          errorp(164)
 319            FI
 320  10        r := 0
 321  11        jumpfwd(op + dir, 0, #r, n)
 322  12      END structjump
 323        
 324          ! Turns the condition of a jump around. !
 325          negjump PROCEDURE (ref WORD)
 326          LOCAL
 327            op WORD
 328          ENTRY
 329   1        trace(%DE)
 330   2        empty3
 331   3        IF ref <> 0 ANDIF nerrors = 0 THEN
 332   4          op := WORD codebuf[ref] AND %F8
 333   5          IF op <= %F0 THEN
 334   6            IF op >= %D8 THEN
 335   7              op := %01C8 - op
 336                ELSE
 337   8              IF op >= %A8 THEN
 338   9                op := %0178 - op
 339                  ELSE
 340  10                IF op >= %98 THEN
 341  11                  op := %0138 - op
 342                    ELSE
 343  12                  IF op = %70 THEN
 344  13                    op := %78
 345                      ELSE
 346  14                    IF op = %78 THEN
 347  15                      op := %70
 348                        ELSE
 349  16                      errorp(246)
 350                        FI
 351                      FI
 352                    FI
 353                  FI
 354                FI
 355              ELSE
 356  17            errorp(246)
 357              FI
 358  18          codebuf[ref] := BYTE op OR codebuf[ref] AND 7
 359            FI
 360  19      END negjump
 361        
 362          ! A label for the jumps of a chain. !
 363          label PROCEDURE (chain WORD)
 364          ENTRY
 365   1        trace(%F3)
 366   2        empty3
 367   3        prev_jp := 0
 368   4        IF opc1 = %37 ANDIF (rand1 = 0 ANDIF chain = 0 ORIF rand1 <> 0 ANDIF chain <> 0) THEN
 369   5          rand1 := joinchain(chain, rand1)
 370            ELSE
 371   6          IF opc1 = %37 ANDIF chain = 0 THEN
 372   7            chain := rand1
 373   8            rand1 := 0
 374              FI
 375   9          store_pseudo(%37, chain)
 376            FI
 377  10      END label
 378        
 379        END genp3
