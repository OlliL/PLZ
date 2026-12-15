plzsys 0.00                              
   1        l MODULE
   2        TYPE
   3          PT ^INTEGER
   4          AT ARRAY [10 INTEGER]
   5          RT RECORD [f0 BYTE f1 INTEGER f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew INTEGER
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (INTEGER)
  14          eg PROCEDURE (INTEGER) RETURNS (INTEGER)
  15        GLOBAL
  16          gv gw INTEGER
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv INTEGER
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        GLOBAL
  26          p0 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  27          LOCAL
  28            lv lw INTEGER
  29            la AT
  30            lr RT
  31            lp PT
  32            c BYTE
  33          ENTRY
  34   1        IF pv = 1 THEN gv := 1 ELSE IF pv = 2 THEN gv := 2 ELSE IF pv = 3 THEN gv := 3 ELSE gv := 4 FI FI FI
  35   8      END p0
  36          p1 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  37          LOCAL
  38            lv lw INTEGER
  39            la AT
  40            lr RT
  41            lp PT
  42            c BYTE
  43          ENTRY
  44   1        IF pv = 1 THEN FI
  45   2        IF pv = 1 THEN ELSE FI
  46   3        IF pv = 1 THEN ELSE gv := 1 FI
  47   5        IF pv = 1 THEN gv := 1 ELSE FI
  48   7      END p1
  49          p2 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  50          LOCAL
  51            lv lw INTEGER
  52            la AT
  53            lr RT
  54            lp PT
  55            c BYTE
  56          ENTRY
  57   1        DO OD
                    ^
***warning(S)     8
  58   2      END p2
  59          p3 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  60          LOCAL
  61            lv lw INTEGER
  62            la AT
  63            lr RT
  64            lp PT
  65            c BYTE
  66          ENTRY
  67            DO EXIT OD
  68   1      END p3
  69          p4 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  70          LOCAL
  71            lv lw INTEGER
  72            la AT
  73            lr RT
  74            lp PT
  75            c BYTE
  76          ENTRY
  77   1        DO gv += 1 IF gv > 10 THEN EXIT FI OD
  78   3      END p4
  79          p5 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  80          LOCAL
  81            lv lw INTEGER
  82            la AT
  83            lr RT
  84            lp PT
  85            c BYTE
  86          ENTRY
  87   1        DO gv += 1 IF gv > 10 THEN EXIT ELSE REPEAT FI OD
  88   3      END p5
  89          p6 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
  90          LOCAL
  91            lv lw INTEGER
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97            a: DO b: DO c1: DO
  98   1        IF gv = 1 THEN EXIT FROM a FI
  99   2        IF gv = 2 THEN EXIT FROM b FI
 100   3        IF gv = 3 THEN REPEAT FROM a FI
 101   4        IF gv = 4 THEN REPEAT FROM b FI
 102   5        IF gv = 5 THEN EXIT FI
 103   6        IF gv = 6 THEN REPEAT FI
 104   7        gv += 1
 105            OD
 106   8        lv += 1
 107            OD
 108   9        pv += 1
 109            OD
 110  10      END p6
 111          p7 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 112          LOCAL
 113            lv lw INTEGER
 114            la AT
 115            lr RT
 116            lp PT
 117            c BYTE
 118          ENTRY
 119   1        DO IF gv
 120   2        CASE 1 THEN EXIT
 121   3        CASE 2 THEN REPEAT
 122   4        CASE 3 THEN RETURN
 123   5        ELSE gv := 0
 124            FI
 125   6        gv += 1
 126            OD
 127   7        gv := 5
 128   8      END p7
 129          p8 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 130          LOCAL
 131            lv lw INTEGER
 132            la AT
 133            lr RT
 134            lp PT
 135            c BYTE
 136          ENTRY
 137   1        IF pv = 0 THEN RETURN FI
 138   2        gv := 1
 139   3        IF gv = 0 THEN r := 1 RETURN ELSE r := 2 RETURN FI
 140            r := 3
                ^
***warning(S)     8
 141   7      END p8
 142          p9 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 143          LOCAL
 144            lv lw INTEGER
 145            la AT
 146            lr RT
 147            lp PT
 148            c BYTE
 149          ENTRY
 150            DO
 151   1        IF gv = 1 ANDIF (lv = 2 ORIF pv = 3) THEN EXIT FI
 152   2        DO IF gv = 4 THEN EXIT FI OD
 153            OD
 154   3      END p9
 155          p10 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 156          LOCAL
 157            lv lw INTEGER
 158            la AT
 159            lr RT
 160            lp PT
 161            c BYTE
 162          ENTRY
 163   1        IF gv = 0 THEN
 164   2        IF gv = 1 THEN
 165   3        IF gv = 2 THEN
 166   4        IF gv = 3 THEN
 167   5        IF gv = 4 THEN
 168   6        lv := 1
 169            FI
 170            FI
 171            FI
 172            FI
 173            FI
 174   7      END p10
 175          p11 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 176          LOCAL
 177            lv lw INTEGER
 178            la AT
 179            lr RT
 180            lp PT
 181            c BYTE
 182          ENTRY
 183            DO
 184            DO
 185            DO
 186            DO
 187            DO
 188   1        IF gv = 1 THEN EXIT FI
 189            EXIT OD
 190            EXIT OD
 191            EXIT OD
 192            EXIT OD
 193            EXIT OD
 194   2      END p11
 195          p12 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 196          LOCAL
 197            lv lw INTEGER
 198            la AT
 199            lr RT
 200            lp PT
 201            c BYTE
 202          ENTRY
 203   1        IF gv = 0 THEN
 204   2        IF gv = 1 THEN
 205   3        IF gv = 2 THEN
 206   4        IF gv = 3 THEN
 207   5        IF gv = 4 THEN
 208   6        IF gv = 5 THEN
 209   7        IF gv = 6 THEN
 210   8        IF gv = 7 THEN
 211   9        IF gv = 8 THEN
 212  10        IF gv = 9 THEN
 213  11        IF gv = 10 THEN
 214  12        IF gv = 11 THEN
 215  13        lv := 1
 216            FI
 217            FI
 218            FI
 219            FI
 220            FI
 221            FI
 222            FI
 223            FI
 224            FI
 225            FI
 226            FI
 227            FI
 228  14      END p12
 229          p13 PROCEDURE (pv INTEGER, pp PT, pr PR, n WORD) RETURNS (r INTEGER)
 230          LOCAL
 231            lv lw INTEGER
 232            la AT
 233            lr RT
 234            lp PT
 235            c BYTE
 236          ENTRY
 237            DO
 238            DO
 239            DO
 240            DO
 241            DO
 242            DO
 243            DO
 244            DO
 245            DO
 246            DO
 247            DO
 248            DO
 249   1        IF gv = 1 THEN EXIT FI
 250            EXIT OD
 251            EXIT OD
 252            EXIT OD
 253            EXIT OD
 254            EXIT OD
 255            EXIT OD
 256            EXIT OD
 257            EXIT OD
 258            EXIT OD
 259            EXIT OD
 260            EXIT OD
 261            EXIT OD
 262   2      END p13
 263        END l
