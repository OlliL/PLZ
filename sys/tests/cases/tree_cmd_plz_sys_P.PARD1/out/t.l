plzsys 0.00                              
   1        ! P.PARD1.p: /usr/bin/plzsys 0x7b30..0x7e58 (PLZ/SYS), its data 0x8066..0x8134: the way out of errors, operators,
   2          constant expressions (sum) !
   3        
   4        pard1 MODULE
   5        
   6        CONSTANT
   7          IDENT := 1
   8          PLUS := 5
   9          MINUS := 6
  10          STAR := 7
  11          SLASH := 8
  12          LPAR := 9
  13          BPROC := %0A
  14          RPAR := %0A
  15          EQ := %10
  16          LT := %11
  17          GT := %12
  18          LE := %1E
  19          GE := %1F
  20          NE := %20
  21          ASSIGN := %21
  22          ADDTO := %22
  23          SUBFROM := %23
  24          KIF := %28
  25          KFI := %29
  26          KDO := %2A
  27          KOD := %2B
  28          KOR := %2C
  29          KAND := %37
  30          KABS := %38
  31          KDEC := %39
  32          KEND := %3A
  33          KINC := %3B
  34          KMOD := %3C
  35          KNOT := %3D
  36          KXOR := %3E
  37          KCASE := %4C
  38          KELSE := %4D
  39          KEXIT := %4E
  40          KTHEN := %50
  41          KTYPE := %51
  42          KGLOBAL := %6E
  43          KREPEAT := %71
  44          KRETURN := %72
  45          KCONST := %82
  46          KEXTERN := %83
  47          KINTERN := %84
  48          NONE := %FF
  49        
  50        TYPE
  51          PB ^BYTE
  52          POBJ ^OBJ
  53          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  54        
  55        EXTERNAL
  56          error PROCEDURE (BYTE)
  57          errorp PROCEDURE (BYTE)
  58          empty3 PROCEDURE
  59          lookup PROCEDURE RETURNS (POBJ)
  60          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  61          next PROCEDURE
  62          signalone PROCEDURE RETURNS (BYTE)
  63          trace PROCEDURE (BYTE)
  64          constterm PROCEDURE RETURNS (BYTE WORD)
  65          expr PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  66          tconst POBJ
  67          tok BYTE
  68          nskipped BYTE
  69        
  70        INTERNAL
  71          sccsid ARRAY [* BYTE] := '@[$]P.PARD1.p%T1.1 11/05/81 11:21:56 - 87wega3.2c.%00'
  72        
  73        INTERNAL
  74        
  75          ! The next token; only 4 times for one token (a loop of errors). !
  76          skip1 PROCEDURE
  77          ENTRY
  78   1        IF nskipped >= 4 THEN
  79   2          next
  80            ELSE
  81   3          nskipped += 1
  82            FI
  83   4      END skip1
  84        
  85        GLOBAL
  86        
  87          ! Up to the next class of declarations. !
  88          skipdecl PROCEDURE
  89          ENTRY
  90   1        trace(4)
  91   2        empty3
  92            DO
  93   3          IF tok
  94              CASE KGLOBAL KCONST KEXTERN KINTERN KTYPE THEN
  95   4            EXIT
  96              FI
  97   5          next
  98            OD
  99   6        skip1
 100   7      END skipdecl
 101        
 102          ! Up to the token t. !
 103          skipto PROCEDURE (t BYTE)
 104          ENTRY
 105   1        trace(5)
 106   2        empty3
 107            DO
 108   3          IF t = tok THEN EXIT FI
 109   4          next
 110            OD
 111   5        skip1
 112   6      END skipto
 113        
 114          ! Up to the next statement; an assignment or call is read on. !
 115          skipstmt PROCEDURE
 116          LOCAL
 117            t POBJ
 118            w WORD
 119          ENTRY
 120   1        trace(6)
 121   2        empty3
 122   3        skip1
 123            DO
 124   4          IF tok
 125              CASE KIF KTHEN KCASE KDO KFI KOD KRETURN KEXIT KREPEAT KEND THEN
 126   5            EXIT
 127              CASE KELSE THEN
 128   6            next
 129   7            EXIT
 130              CASE ASSIGN ADDTO SUBFROM THEN
 131   8            next
 132   9            IF tok = IDENT THEN
 133  10              t := lookup
 134  11              IF t <> NIL ANDIF basetype(t) = BPROC THEN
 135  12                next
 136  13                IF tok <> LPAR THEN EXIT FI
 137  14                skipto(RPAR)
 138  15                next
 139  16                EXIT
 140                  FI
 141                FI
 142  17            t, w, w, w := expr(tconst)
 143  18            EXIT
 144              FI
 145  19          next
 146            OD
 147  20      END skipstmt
 148        
 149          ! + - OR XOR, or NONE. !
 150          addop PROCEDURE RETURNS (op BYTE)
 151          ENTRY
 152   1        trace(%14)
 153   2        empty3
 154   3        IF tok
 155            CASE PLUS MINUS THEN
 156   4          IF signalone = 1 THEN error(0) FI
 157   6          op := tok
 158   7          next
 159            CASE KOR KXOR THEN
 160   8          op := tok
 161   9          next
 162            ELSE
 163  10          op := NONE
 164            FI
 165  11      END addop
 166        
 167          ! * / AND MOD !
 168          mulop PROCEDURE RETURNS (op BYTE)
 169          ENTRY
 170   1        trace(%13)
 171   2        empty3
 172   3        IF tok
 173            CASE STAR SLASH KMOD KAND THEN
 174   4          op := tok
 175   5          next
 176            ELSE
 177   6          op := NONE
 178            FI
 179   7      END mulop
 180        
 181          ! = <> < > <= >= !
 182          relop PROCEDURE RETURNS (op BYTE)
 183          ENTRY
 184   1        trace(%12)
 185   2        empty3
 186   3        IF tok
 187            CASE EQ NE LT GT LE GE THEN
 188   4          op := tok
 189   5          next
 190            ELSE
 191   6          op := NONE
 192            FI
 193   7      END relop
 194        
 195          ! + - ABS NOT INC DEC !
 196          unaryop PROCEDURE RETURNS (op BYTE)
 197          ENTRY
 198   1        trace(%11)
 199   2        empty3
 200   3        IF tok
 201            CASE PLUS MINUS KABS KNOT KINC KDEC THEN
 202   4          op := tok
 203   5          next
 204            ELSE
 205   6          op := NONE
 206            FI
 207   7      END unaryop
 208        
 209          ! A constant expression: its value; t NONE: there is none. !
 210          constexpr PROCEDURE RETURNS (t BYTE, v WORD)
 211          LOCAL
 212            op BYTE
 213            w WORD
 214          ENTRY
 215   1        trace(%0D)
 216   2        empty3
 217   3        t, v := constterm
 218   4        IF t <> NONE THEN
 219              DO
 220   5            op := addop
 221   6            IF op = NONE THEN EXIT FI
 222   7            t, w := constterm
 223   8            IF t <> NONE THEN
 224   9              IF op
 225                  CASE PLUS THEN
 226  10                v += w
 227                  CASE MINUS THEN
 228  11                v -= w
 229                  CASE KOR THEN
 230  12                v := v OR w
 231                  CASE KXOR THEN
 232  13                v := v XOR w
 233                  FI
 234                ELSE
 235  14              errorp(112)
 236                FI
 237              OD
 238            FI
 239  15      END constexpr
 240        
 241        END pard1
