plzsys 0.00                              
   1        ! P.scan.p: /usr/bin/plzsys 0x6c80..0x71b6 (PLZ/SYS), its data 0x79dc..0x7d6a: the scanner: next gives the next token
   2          !
   3        
   4        scan MODULE
   5        
   6        CONSTANT
   7          IDENT := 1
   8          STRTOK := 3
   9          EOFTOK := 4
  10          ASSIGN := %21
  11          DOTDOT := %24
  12          DOTS3 := %26
  13          KLONG := %54
  14          KLINT := %8E
  15          KSINT := %91
  16          NONE := %FF
  17        
  18        TYPE
  19          PB ^BYTE
  20          BA ARRAY [256 BYTE]
  21          PBA ^BA
  22        
  23        EXTERNAL
  24          error PROCEDURE (BYTE)
  25          empty3 PROCEDURE
  26          nextch PROCEDURE
  27          scanerr PROCEDURE (BYTE)
  28          chkdelim PROCEDURE
  29          decimal PROCEDURE
  30          digit PROCEDURE RETURNS (BYTE BYTE)
  31          hexnum PROCEDURE
  32          trace PROCEDURE (BYTE)
  33          rdword PROCEDURE RETURNS (WORD)
  34          newline BYTE
  35          noext BYTE
  36          nextlen BYTE
  37        
  38        INTERNAL
  39          sccsid ARRAY [* BYTE] := '@[$]P.scan.p%T1.1 11/05/81 10:43:48 - 87wega3.2c.%00'
  40          idbuf ARRAY [257 BYTE]  ! the length, the characters !
  41          idptr PB
  42        
  43        GLOBAL
  44          tok BYTE := %FF  ! the current token !
  45          tokval WORD := %FFFF  ! its value: a number, the first two characters of a string !
  46          ident PB := #idbuf[0]  ! its characters !
  47          ch BYTE  ! the current character !
  48          nskipped BYTE  ! skip1 has passed over so many errors !
  49          cached BYTE  ! find has searched the token !
  50          prevpos BYTE  ! the position of the token before (its column in the line) !
  51          tokpos BYTE  ! of the current token !
  52          prevch BYTE  ! the character before the token !
  53          cclass ARRAY [128 BYTE] := [1 0 0 0 0 0 0 0 0 4 4 0 4 4 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 4 4 0 5 0 3 0 2 5 5 5 5
  54              4 5 5 5 8 8 8 8 8 8 8 8 8 8 4 4 5 5 5 5 0 6 6 6 6 6 6 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 5 0 5 5 9 0 6 6 6
  55              6 6 6 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 7 0 0 0 0 4]  ! the classes of the characters (C..) !
  56        
  57        INTERNAL
  58          opers1 ARRAY [32 BYTE] := [5 %0F 1 %2B 1 %2D 1 %2A 1 %2F 1 %28 1 %29 1 %5B 1 %5D 1 %2E 1 %23 1 %5E 1 %3D 1 %3C 1
  59              %3E 1 %3F]  ! the first token code, the number, the length of the words, then the words with their length !
  60          opers2 ARRAY [23 BYTE] := [%1E 7 2 %3C %3D 2 %3E %3D 2 %3C %3E 2 %3A %3D 2 %2B %3D 2 %2D %3D 2 %2E ...]
  61          words2 ARRAY [17 BYTE] := [%28 5 2 %49 %46 2 %46 %49 2 %44 %4F 2 %4F %44 2 %4F %52]
  62          words3 ARRAY [38 BYTE] := [%37 9 3 %41 %4E %44 3 %41 %42 %53 3 %44 %45 %43 3 %45 %4E %44 3 %49 %4E %43 3 %4D %4F
  63              %44 3 %4E %4F %54 3 %58 %4F %52 3 %4E %49 %4C]
  64          words4 ARRAY [52 BYTE] := [%4B %0A 4 %42 %59 %54 %45 4 %43 %41 %53 %45 4 %45 %4C %53 %45 4 %45 %58 %49 %54 4 %46
  65              %52 %4F %4D 4 %54 %48 %45 %4E 4 %54 %59 %50 %45 4 %57 %4F %52 %44 4 %4F %52 %49 %46 4 %4C %4F %4E %47]
  66          words5 ARRAY [26 BYTE] := [%5F 4 5 %41 %52 %52 %41 %59 5 %45 %4E %54 %52 %59 5 %4C %4F %43 %41 %4C 5 %41 %4E %44
  67              %49 %46]
  68          words6 ARRAY [44 BYTE] := [%6E 6 6 %47 %4C %4F %42 %41 %4C 6 %4D %4F %44 %55 %4C %45 6 %52 %45 %43 %4F %52 %44 6
  69              %52 %45 %50 %45 %41 %54 6 %52 %45 %54 %55 %52 %4E 6 %53 %49 %5A %45 %4F %46]
  70          words7 ARRAY [18 BYTE] := [%79 2 7 %49 %4E %54 %45 %47 %45 %52 7 %52 %45 %54 %55 %52 %4E %53]
  71          words8 ARRAY [29 BYTE] := [%82 3 8 %43 %4F %4E %53 %54 %41 %4E %54 8 %45 %58 %54 %45 %52 %4E %41 %4C 8 %49 %4E %54
  72              %45 %52 %4E %41 %4C]
  73          words9 ARRAY [12 BYTE] := [%8C 1 9 %50 %52 %4F %43 %45 %44 %55 %52 %45]
  74          words12 ARRAY [28 BYTE] := [%8E 2 %0C %4C %4F %4E %47 %5F %49 %4E %54 %45 %47 %45 %52 %0C %4C %4F %4E %47 %7F %49
  75              %4E %54 %45 %47 %45 %52]
  76          words13 ARRAY [31 BYTE] := [%91 2 %0D %53 %48 %4F %52 %54 %5F %49 %4E %54 %45 %47 %45 %52 %0D %53 %48 %4F %52 %54
  77              %7F %49 %4E %54 %45 %47 %45 %52 0]
  78          ! the tables by the length of the word !
  79          words ARRAY [15 PBA] := [NIL NIL PBA #words2[0] PBA #words3[0] PBA #words4[0] PBA #words5[0] PBA #words6[0] PBA
  80              #words7[0] PBA #words8[0] PBA #words9[0] NIL NIL PBA #words12[0] PBA #words13[0] NIL]
  81          opers PBA := PBA #opers1[0]
  82          operpair PBA := PBA #opers2[0]
  83        
  84        GLOBAL
  85        
  86          ! An object from the list of initial values. !
  87          getptr PROCEDURE RETURNS (o WORD)
  88          ENTRY
  89   1        o := rdword
  90   2      END getptr
  91        
  92          ! Whether two names are equal; fold %20: q is upper case, p lower case. !
  93          same PROCEDURE (p PB, q PB, fold BYTE) RETURNS (r BYTE)
  94          LOCAL
  95            n BYTE
  96          ENTRY
  97   1        n := q^
  98   2        IF q^ <> p^ THEN
  99   3          r := 0
 100            ELSE
 101              DO
 102   4            IF n = 0 THEN
 103   5              r := 1
 104   6              EXIT
 105                FI
 106   7            q := INC q
 107   8            p := INC p
 108   9            IF q^ XOR fold <> p^ THEN
 109  10              r := 0
 110  11              EXIT
 111                FI
 112  12            n -= 1
 113              OD
 114            FI
 115  13      END same
 116        
 117        INTERNAL
 118        
 119          ! The character behind a % in a string; 1: the string ends (%'). !
 120          escape PROCEDURE RETURNS (ended BYTE)
 121          LOCAL
 122            d BYTE
 123            bad BYTE
 124          ENTRY
 125   1        empty3
 126   2        ended := 0
 127   3        nextch
 128   4        IF ch
 129            CASE 'R' 'r' THEN
 130   5          ch := %0D
 131            CASE 'L' 'l' THEN
 132   6          ch := %0A
 133            CASE 'P' 'p' THEN
 134   7          ch := %0C
 135            CASE 'T' 't' THEN
 136   8          ch := 9
 137            CASE 'Q' 'q' THEN
 138   9          ch := %27
 139            CASE %25 THEN
 140  10          ch := %25
 141            CASE %27 THEN
 142  11          error(12)
 143  12          ch := %25
 144  13          ended := 1
 145            ELSE
 146  14          d, bad := digit
 147  15          IF bad = 0 THEN
 148  16            nextch
 149  17            ch, bad := digit
 150  18            IF bad = 0 THEN
 151  19              ch += d * %10
 152  20              RETURN
 153                FI
 154              FI
 155  21          scanerr(12)
 156            FI
 157  22      END escape
 158        
 159          ! Adds ch to the token (error 230 at 255 characters). !
 160          addch PROCEDURE
 161          ENTRY
 162   1        empty3
 163   2        IF ident^ = 0 - 1 THEN
 164   3          scanerr(230)
 165   4          ident^ := 0
 166   5          idptr := INC ident
 167            ELSE
 168   6          idptr^ := ch
 169   7          ident^ += 1
 170   8          idptr := INC idptr
 171            FI
 172   9      END addch
 173        
 174          ! The token code of the current word in a table, %FF none. !
 175          keyword PROCEDURE (p PBA, fold BYTE) RETURNS (t BYTE)
 176          LOCAL
 177            size BYTE
 178            stop BYTE
 179            i BYTE
 180          ENTRY
 181   1        empty3
 182   2        IF p = NIL THEN
 183   3          t := NONE
 184            ELSE
 185   4          t := p^[0]
 186   5          stop := p^[1] + t
 187   6          size := p^[2] + 1
 188   7          i := 2
 189              DO
 190   8            IF t >= stop THEN
 191   9              t := NONE
 192  10              EXIT
 193                FI
 194  11            IF same(ident, #p^[i], fold) = 1 THEN EXIT FI
 195  12            t += 1
 196  13            i += size
 197              OD
 198            FI
 199  14      END keyword
 200        
 201        GLOBAL
 202        
 203          ! The next token: blanks and comments are passed over; a word is an identifier or a word of the language
 204            (LONG\x7FINTEGER is the old form of LONG_INTEGER); numbers, strings, operators. !
 205          next PROCEDURE
 206          LOCAL
 207            fold BYTE
 208            p PB
 209            e BYTE
 210          ENTRY
 211   1        trace(1)
 212   2        empty3
 213   3        prevch := ch
 214   4        nskipped := 0
 215   5        cached := 0
 216   6        ident^ := 0
 217   7        idptr := INC ident
 218   8        newline := 0
 219            DO
 220   9          IF cclass[ch]
 221              CASE 4 THEN
 222  10            IF ch = '!' THEN
 223                  DO
 224  11                nextch
 225  12                IF ch = '!' THEN EXIT FI
 226                  OD
 227  13              nextch
 228                ELSE
 229  14              IF ch = ':' THEN
 230  15                nextch
 231  16                IF ch <> '=' THEN REPEAT FI
 232  17                nextch
 233  18                tok := ASSIGN
 234  19                EXIT
 235                  FI
 236  20              nextch
 237                FI
 238              CASE 7 6 THEN
 239                DO
 240  21              addch
 241  22              nextch
 242  23              IF cclass[ch] < 6 THEN EXIT FI
 243                OD
 244  24            chkdelim
 245  25            IF ident^ > %0D THEN
 246  26              tok := IDENT
 247  27              IF ident^ <= %7F THEN EXIT FI
 248  28              ident^ := %7F
 249  29              EXIT
 250                FI
 251  30            p := INC ident
 252  31            IF p^ > %5A THEN
 253  32              fold := %20
 254                ELSE
 255  33              fold := 0
 256                FI
 257  34            tok := keyword(words[ident^], fold)
 258  35            IF tok = NONE THEN tok := IDENT FI
 259  37            IF tok = %92 THEN tok := KSINT FI
 260  39            IF tok = %8F THEN tok := KLINT FI
 261  41            IF noext = 0 ORIF tok <> KLINT ANDIF tok <> KLONG THEN EXIT FI
 262  42            tok := IDENT
 263  43            EXIT
 264              CASE 5 THEN
 265  44            addch
 266  45            nextch
 267  46            IF cclass[ch] = 5 THEN
 268  47              addch
 269  48              tok := keyword(operpair, 0)
 270  49              IF tok = DOTDOT THEN
 271  50                nextch
 272  51                addch
 273  52                IF ch <> '.' THEN scanerr(11) FI
 274  54                tok := DOTS3
 275  55                nextch
 276  56                EXIT
 277                  FI
 278  57              IF tok <> NONE THEN
 279  58                nextch
 280  59                EXIT
 281                  FI
 282  60              idptr := DEC idptr
 283  61              ident^ -= 1
 284                FI
 285  62            tok := keyword(opers, 0)
 286  63            IF tok <> NONE THEN EXIT FI
 287  64            scanerr(11)
 288  65            nextch
 289              CASE 8 THEN
 290  66            decimal
 291  67            EXIT
 292              CASE 3 THEN
 293  68            hexnum
 294  69            EXIT
 295              CASE 2 THEN
 296                DO
 297  70              nextch
 298  71              IF ch = %25 THEN
 299  72                e := escape
 300  73                IF e = 1 THEN
 301  74                  addch
 302  75                  EXIT
 303                    FI
 304                  ELSE
 305  76                IF ch = %27 THEN EXIT FI
 306                  FI
 307  77              addch
 308                OD
 309  78            tok := STRTOK
 310  79            nextch
 311  80            chkdelim
 312  81            p := INC ident
 313  82            tokval := WORD p^
 314  83            IF ident^
 315                CASE 0 THEN
 316  84              scanerr(14)
 317  85              EXIT
 318                CASE 1 THEN
 319  86              EXIT
 320                FI
 321  87            p := INC p
 322  88            tokval += WORD p^ * %0100
 323  89            EXIT
 324              CASE 1 THEN
 325  90            tok := EOFTOK
 326  91            ch := ' '
 327  92            EXIT
 328              ELSE
 329  93            scanerr(15)
 330  94            nextch
 331              FI
 332            OD
 333  95        prevpos := tokpos
 334  96        tokpos := nextlen - 2
 335  97      END next
 336        
 337        END scan
