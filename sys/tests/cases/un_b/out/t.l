plzsys 0.00                              
   1        u MODULE
   2        TYPE
   3          PT ^BYTE
   4          AT ARRAY [10 BYTE]
   5          RT RECORD [f0 BYTE f1 BYTE f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew BYTE
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (BYTE)
  14          eg PROCEDURE (BYTE) RETURNS (BYTE)
  15        GLOBAL
  16          gv gw BYTE
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv BYTE
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25        GLOBAL
  26          p0 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
  27          LOCAL
  28            lv lw BYTE
  29            la AT
  30            lr RT
  31            lp PT
  32            c BYTE
  33          ENTRY
  34   1        r := -gv
  35   2        r := -ev
  36   3        r := -iv
  37   4        r := -lv
  38   5        r := -pv
  39   6        r := -r
  40   7        r := -pp^
  41   8        r := -gp^
  42   9        r := -lp^
  43  10        r := -pr^.f1
  44  11        r := -ga[0]
  45  12        r := -ga[3]
  46  13      END p0
  47          p1 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
  48          LOCAL
  49            lv lw BYTE
  50            la AT
  51            lr RT
  52            lp PT
  53            c BYTE
  54          ENTRY
  55   1        r := -ea[2]
  56   2        r := -la[4]
  57   3        r := -ga[k]
  58   4        r := -ga[n]
  59   5        r := -la[n]
  60   6        r := -ea[kb]
  61   7        r := -gr.f1
  62   8        r := -er.f1
  63   9        r := -ef
  64  10        r := NOT gv
  65  11        r := NOT ev
  66  12        r := NOT iv
  67  13      END p1
  68          p2 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
  69          LOCAL
  70            lv lw BYTE
  71            la AT
  72            lr RT
  73            lp PT
  74            c BYTE
  75          ENTRY
  76   1        r := NOT lv
  77   2        r := NOT pv
  78   3        r := NOT r
  79   4        r := NOT pp^
  80   5        r := NOT gp^
  81   6        r := NOT lp^
  82   7        r := NOT pr^.f1
  83   8        r := NOT ga[0]
  84   9        r := NOT ga[3]
  85  10        r := NOT ea[2]
  86  11        r := NOT la[4]
  87  12        r := NOT ga[k]
  88  13      END p2
  89          p3 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
  90          LOCAL
  91            lv lw BYTE
  92            la AT
  93            lr RT
  94            lp PT
  95            c BYTE
  96          ENTRY
  97   1        r := NOT ga[n]
  98   2        r := NOT la[n]
  99   3        r := NOT ea[kb]
 100   4        r := NOT gr.f1
 101   5        r := NOT er.f1
 102   6        r := NOT ef
 103   7        r := -(-gv)
 104   8        r := -(-ev)
 105   9        r := -(-iv)
 106  10        r := -(-lv)
 107  11        r := -(-pv)
 108  12        r := -(-r)
 109  13      END p3
 110          p4 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
 111          LOCAL
 112            lv lw BYTE
 113            la AT
 114            lr RT
 115            lp PT
 116            c BYTE
 117          ENTRY
 118   1        r := -(-pp^)
 119   2        r := -(-gp^)
 120   3        r := -(-lp^)
 121   4        r := -(-pr^.f1)
 122   5        r := -(-ga[0])
 123   6        r := -(-ga[3])
 124   7        r := -(-ea[2])
 125   8        r := -(-la[4])
 126   9        r := -(-ga[k])
 127  10        r := -(-ga[n])
 128  11        r := -(-la[n])
 129  12        r := -(-ea[kb])
 130  13      END p4
 131          p5 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
 132          LOCAL
 133            lv lw BYTE
 134            la AT
 135            lr RT
 136            lp PT
 137            c BYTE
 138          ENTRY
 139   1        r := -(-gr.f1)
 140   2        r := -(-er.f1)
 141   3        r := -(-ef)
 142   4        r := NOT NOT gv
 143   5        r := NOT NOT ev
 144   6        r := NOT NOT iv
 145   7        r := NOT NOT lv
 146   8        r := NOT NOT pv
 147   9        r := NOT NOT r
 148  10        r := NOT NOT pp^
 149  11        r := NOT NOT gp^
 150  12        r := NOT NOT lp^
 151  13      END p5
 152          p6 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
 153          LOCAL
 154            lv lw BYTE
 155            la AT
 156            lr RT
 157            lp PT
 158            c BYTE
 159          ENTRY
 160   1        r := NOT NOT pr^.f1
 161   2        r := NOT NOT ga[0]
 162   3        r := NOT NOT ga[3]
 163   4        r := NOT NOT ea[2]
 164   5        r := NOT NOT la[4]
 165   6        r := NOT NOT ga[k]
 166   7        r := NOT NOT ga[n]
 167   8        r := NOT NOT la[n]
 168   9        r := NOT NOT ea[kb]
 169  10        r := NOT NOT gr.f1
 170  11        r := NOT NOT er.f1
 171  12        r := NOT NOT ef
 172  13      END p6
 173          p7 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
 174          LOCAL
 175            lv lw BYTE
 176            la AT
 177            lr RT
 178            lp PT
 179            c BYTE
 180          ENTRY
 181   1        r := -(gv + lv)
 182   2        r := NOT (gv AND 15) OR lv
 183   3        r := (gv + lv) * (pv - ew)
 184   4        r := ((gv + lv) * (pv - ew)) / (ev + 1)
 185   5        r := gv * lv + pv * ew
 186   6        r := gv - (lv - (pv - (ew - 1)))
 187   7        r := ga[n] + ga[k] * la[n]
 188   8        r := ef + ef
 189   9        r := ef * ef - ef
 190  10        r := eg(gv + 1) + eg(lv)
 191  11        r := gv + lv + pv + ew + iv + r
 192  12        r := eg(eg(eg(gv)))
 193  13      END p7
 194          p8 PROCEDURE (pv BYTE, pp PT, pr PR, n WORD) RETURNS (r BYTE)
 195          LOCAL
 196            lv lw BYTE
 197            la AT
 198            lr RT
 199            lp PT
 200            c BYTE
 201          ENTRY
 202   1        r := (gv AND 1) + (lv OR 2) XOR pv
 203   2        r := gv + (lv + (pv + (ew + (iv + (gv + (lv + pv))))))
 204   3        r := pp^ + gp^ + lp^ + pr^.f1
 205   4      END p8
 206        END u
