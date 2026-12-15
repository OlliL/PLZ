plzsys 0.00                              
   1        f MODULE
   2        GLOBAL
   3          g WORD
   4          p0 PROCEDURE (a WORD)
   5          LOCAL
   6            b BYTE
   7            v ARRAY [1 BYTE]
   8            w WORD
   9            c d BYTE
  10          ENTRY
  11   1        b := v[0]
  12   2        v[0] := c
  13   3        w := a
  14   4        d := v[w]
  15   5        g := w
  16   6      END p0
  17          p1 PROCEDURE (a WORD)
  18          LOCAL
  19            b BYTE
  20            v ARRAY [2 BYTE]
  21            w WORD
  22            c d BYTE
  23          ENTRY
  24   1        b := v[0]
  25   2        v[1] := c
  26   3        w := a
  27   4        d := v[w]
  28   5        g := w
  29   6      END p1
  30          p2 PROCEDURE (a WORD)
  31          LOCAL
  32            b BYTE
  33            v ARRAY [3 BYTE]
  34            w WORD
  35            c d BYTE
  36          ENTRY
  37   1        b := v[0]
  38   2        v[2] := c
  39   3        w := a
  40   4        d := v[w]
  41   5        g := w
  42   6      END p2
  43          p3 PROCEDURE (a WORD)
  44          LOCAL
  45            b BYTE
  46            v ARRAY [4 BYTE]
  47            w WORD
  48            c d BYTE
  49          ENTRY
  50   1        b := v[0]
  51   2        v[3] := c
  52   3        w := a
  53   4        d := v[w]
  54   5        g := w
  55   6      END p3
  56          p4 PROCEDURE (a WORD)
  57          LOCAL
  58            b BYTE
  59            v ARRAY [5 BYTE]
  60            w WORD
  61            c d BYTE
  62          ENTRY
  63   1        b := v[0]
  64   2        v[4] := c
  65   3        w := a
  66   4        d := v[w]
  67   5        g := w
  68   6      END p4
  69          p5 PROCEDURE (a WORD)
  70          LOCAL
  71            b BYTE
  72            v ARRAY [6 BYTE]
  73            w WORD
  74            c d BYTE
  75          ENTRY
  76   1        b := v[0]
  77   2        v[5] := c
  78   3        w := a
  79   4        d := v[w]
  80   5        g := w
  81   6      END p5
  82          p6 PROCEDURE (a WORD)
  83          LOCAL
  84            b BYTE
  85            v ARRAY [7 BYTE]
  86            w WORD
  87            c d BYTE
  88          ENTRY
  89   1        b := v[0]
  90   2        v[6] := c
  91   3        w := a
  92   4        d := v[w]
  93   5        g := w
  94   6      END p6
  95          p7 PROCEDURE (a WORD)
  96          LOCAL
  97            b BYTE
  98            v ARRAY [8 BYTE]
  99            w WORD
 100            c d BYTE
 101          ENTRY
 102   1        b := v[0]
 103   2        v[7] := c
 104   3        w := a
 105   4        d := v[w]
 106   5        g := w
 107   6      END p7
 108          p8 PROCEDURE (a WORD)
 109          LOCAL
 110            b BYTE
 111            v ARRAY [9 BYTE]
 112            w WORD
 113            c d BYTE
 114          ENTRY
 115   1        b := v[0]
 116   2        v[8] := c
 117   3        w := a
 118   4        d := v[w]
 119   5        g := w
 120   6      END p8
 121          p9 PROCEDURE (a WORD)
 122          LOCAL
 123            b BYTE
 124            v ARRAY [10 BYTE]
 125            w WORD
 126            c d BYTE
 127          ENTRY
 128   1        b := v[0]
 129   2        v[9] := c
 130   3        w := a
 131   4        d := v[w]
 132   5        g := w
 133   6      END p9
 134          p10 PROCEDURE (a WORD)
 135          LOCAL
 136            b BYTE
 137            v ARRAY [14 BYTE]
 138            w WORD
 139            c d BYTE
 140          ENTRY
 141   1        b := v[0]
 142   2        v[13] := c
 143   3        w := a
 144   4        d := v[w]
 145   5        g := w
 146   6      END p10
 147          p11 PROCEDURE (a WORD)
 148          LOCAL
 149            b BYTE
 150            v ARRAY [16 BYTE]
 151            w WORD
 152            c d BYTE
 153          ENTRY
 154   1        b := v[0]
 155   2        v[15] := c
 156   3        w := a
 157   4        d := v[w]
 158   5        g := w
 159   6      END p11
 160          p12 PROCEDURE (a WORD)
 161          LOCAL
 162            b BYTE
 163            v ARRAY [18 BYTE]
 164            w WORD
 165            c d BYTE
 166          ENTRY
 167   1        b := v[0]
 168   2        v[17] := c
 169   3        w := a
 170   4        d := v[w]
 171   5        g := w
 172   6      END p12
 173          p13 PROCEDURE (a WORD)
 174          LOCAL
 175            b BYTE
 176            v ARRAY [127 BYTE]
 177            w WORD
 178            c d BYTE
 179          ENTRY
 180   1        b := v[0]
 181   2        v[126] := c
 182   3        w := a
 183   4        d := v[w]
 184   5        g := w
 185   6      END p13
 186          p14 PROCEDURE (a WORD)
 187          LOCAL
 188            b BYTE
 189            v ARRAY [128 BYTE]
 190            w WORD
 191            c d BYTE
 192          ENTRY
 193   1        b := v[0]
 194   2        v[127] := c
 195   3        w := a
 196   4        d := v[w]
 197   5        g := w
 198   6      END p14
 199          p15 PROCEDURE (a WORD)
 200          LOCAL
 201            b BYTE
 202            v ARRAY [129 BYTE]
 203            w WORD
 204            c d BYTE
 205          ENTRY
 206   1        b := v[0]
 207   2        v[128] := c
 208   3        w := a
 209   4        d := v[w]
 210   5        g := w
 211   6      END p15
 212          p16 PROCEDURE (a WORD)
 213          LOCAL
 214            b BYTE
 215            v ARRAY [1000 BYTE]
 216            w WORD
 217            c d BYTE
 218          ENTRY
 219   1        b := v[0]
 220   2        v[999] := c
 221   3        w := a
 222   4        d := v[w]
 223   5        g := w
 224   6      END p16
 225          p17 PROCEDURE (a WORD)
 226          LOCAL
 227            b BYTE
 228            v ARRAY [20000 BYTE]
 229            w WORD
 230            c d BYTE
 231          ENTRY
 232   1        b := v[0]
 233   2        v[19999] := c
 234   3        w := a
 235   4        d := v[w]
 236   5        g := w
 237   6      END p17
 238          many PROCEDURE (a b c d e f g1 h WORD) RETURNS (r WORD)
 239          LOCAL
 240            l0 BYTE
 241            l1 SHORT_INTEGER
 242            l2 WORD
 243            l3 INTEGER
 244            l4 LONG
 245            l5 LONG_INTEGER
 246            l6 BYTE
 247            l7 SHORT_INTEGER
 248            l8 WORD
 249            l9 INTEGER
 250            l10 LONG
 251            l11 LONG_INTEGER
 252            l12 BYTE
 253            l13 SHORT_INTEGER
 254            l14 WORD
 255            l15 INTEGER
 256            l16 LONG
 257            l17 LONG_INTEGER
 258            l18 BYTE
 259            l19 SHORT_INTEGER
 260          LOCAL
 261            m WORD
 262          ENTRY
 263   1        l2 := h
 264   2        l14 := l2 + g1
 265   3        r := l2 + l8 + l14 + a + h + m
 266   4        l5 := 1
 267   5        l0 := BYTE l5
 268   6      END many
 269        END f
