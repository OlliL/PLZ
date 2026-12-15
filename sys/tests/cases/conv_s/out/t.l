plzsys 0.00                              
   1        c MODULE
   2        TYPE
   3          PT ^SHORT_INTEGER
   4          AT ARRAY [10 SHORT_INTEGER]
   5          RT RECORD [f0 BYTE f1 SHORT_INTEGER f2 WORD f3 AT]
   6          PR ^RT
   7          PA ^AT
   8        EXTERNAL
   9          ev ew SHORT_INTEGER
  10          ea AT
  11          er RT
  12          ep PT
  13          ef PROCEDURE RETURNS (SHORT_INTEGER)
  14          eg PROCEDURE (SHORT_INTEGER) RETURNS (SHORT_INTEGER)
  15        GLOBAL
  16          gv gw SHORT_INTEGER
  17          ga AT
  18          gr RT
  19          gp PT
  20        INTERNAL
  21          iv SHORT_INTEGER
  22          k WORD
  23          kb BYTE
  24          ki INTEGER
  25          xb BYTE
  26          xs SHORT_INTEGER
  27          xw WORD
  28          xi INTEGER
  29          xl LONG
  30          xj LONG_INTEGER
  31        GLOBAL
  32          p0 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  33          LOCAL
  34            lv lw SHORT_INTEGER
  35            la AT
  36            lr RT
  37            lp PT
  38            c BYTE
  39          ENTRY
  40   1        xb := BYTE gv
  41   2        xb := BYTE ev
  42   3        xb := BYTE lv
  43   4        xb := BYTE pv
  44   5        xb := BYTE pp^
  45   6        xb := BYTE ga[3]
  46   7        xb := BYTE la[n]
  47   8        xb := BYTE gr.f1
  48   9        xb := BYTE pr^.f1
  49  10        xb := BYTE ef
  50  11        xb := BYTE eg(gv)
  51  12        xb := BYTE (gv + lv)
  52  13      END p0
  53          p1 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  54          LOCAL
  55            lv lw SHORT_INTEGER
  56            la AT
  57            lr RT
  58            lp PT
  59            c BYTE
  60          ENTRY
  61   1        xb := BYTE (gv * 3)
  62   2        xb := BYTE 1
  63   3        xb := BYTE 200
  64   4        xb := BYTE (-1)
  65   5        xb := BYTE gv + BYTE lv
  66   6        xb := BYTE (BYTE pv)
  67   7        xs := SHORT_INTEGER gv
  68   8        xs := SHORT_INTEGER ev
  69   9        xs := SHORT_INTEGER lv
  70  10        xs := SHORT_INTEGER pv
  71  11        xs := SHORT_INTEGER pp^
  72  12        xs := SHORT_INTEGER ga[3]
  73  13      END p1
  74          p2 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  75          LOCAL
  76            lv lw SHORT_INTEGER
  77            la AT
  78            lr RT
  79            lp PT
  80            c BYTE
  81          ENTRY
  82   1        xs := SHORT_INTEGER la[n]
  83   2        xs := SHORT_INTEGER gr.f1
  84   3        xs := SHORT_INTEGER pr^.f1
  85   4        xs := SHORT_INTEGER ef
  86   5        xs := SHORT_INTEGER eg(gv)
  87   6        xs := SHORT_INTEGER (gv + lv)
  88   7        xs := SHORT_INTEGER (gv * 3)
  89   8        xs := SHORT_INTEGER 1
  90   9        xs := SHORT_INTEGER 200
  91  10        xs := SHORT_INTEGER (-1)
  92  11        xs := SHORT_INTEGER gv + SHORT_INTEGER lv
  93  12        xs := SHORT_INTEGER (SHORT_INTEGER pv)
  94  13      END p2
  95          p3 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
  96          LOCAL
  97            lv lw SHORT_INTEGER
  98            la AT
  99            lr RT
 100            lp PT
 101            c BYTE
 102          ENTRY
 103   1        xw := WORD gv
 104   2        xw := WORD ev
 105   3        xw := WORD lv
 106   4        xw := WORD pv
 107   5        xw := WORD pp^
 108   6        xw := WORD ga[3]
 109   7        xw := WORD la[n]
 110   8        xw := WORD gr.f1
 111   9        xw := WORD pr^.f1
 112  10        xw := WORD ef
 113  11        xw := WORD eg(gv)
 114  12        xw := WORD (gv + lv)
 115  13      END p3
 116          p4 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 117          LOCAL
 118            lv lw SHORT_INTEGER
 119            la AT
 120            lr RT
 121            lp PT
 122            c BYTE
 123          ENTRY
 124   1        xw := WORD (gv * 3)
 125   2        xw := WORD 1
 126   3        xw := WORD 200
 127   4        xw := WORD (-1)
 128   5        xw := WORD gv + WORD lv
 129   6        xw := WORD (WORD pv)
 130   7        xi := INTEGER gv
 131   8        xi := INTEGER ev
 132   9        xi := INTEGER lv
 133  10        xi := INTEGER pv
 134  11        xi := INTEGER pp^
 135  12        xi := INTEGER ga[3]
 136  13      END p4
 137          p5 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 138          LOCAL
 139            lv lw SHORT_INTEGER
 140            la AT
 141            lr RT
 142            lp PT
 143            c BYTE
 144          ENTRY
 145   1        xi := INTEGER la[n]
 146   2        xi := INTEGER gr.f1
 147   3        xi := INTEGER pr^.f1
 148   4        xi := INTEGER ef
 149   5        xi := INTEGER eg(gv)
 150   6        xi := INTEGER (gv + lv)
 151   7        xi := INTEGER (gv * 3)
 152   8        xi := INTEGER 1
 153   9        xi := INTEGER 200
 154  10        xi := INTEGER (-1)
 155  11        xi := INTEGER gv + INTEGER lv
 156  12        xi := INTEGER (INTEGER pv)
 157  13      END p5
 158          p6 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 159          LOCAL
 160            lv lw SHORT_INTEGER
 161            la AT
 162            lr RT
 163            lp PT
 164            c BYTE
 165          ENTRY
 166   1        xl := LONG gv
 167   2        xl := LONG ev
 168   3        xl := LONG lv
 169   4        xl := LONG pv
 170   5        xl := LONG pp^
 171   6        xl := LONG ga[3]
 172   7        xl := LONG la[n]
 173   8        xl := LONG gr.f1
 174   9        xl := LONG pr^.f1
 175  10        xl := LONG ef
 176  11        xl := LONG eg(gv)
 177  12        xl := LONG (gv + lv)
 178  13      END p6
 179          p7 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 180          LOCAL
 181            lv lw SHORT_INTEGER
 182            la AT
 183            lr RT
 184            lp PT
 185            c BYTE
 186          ENTRY
 187   1        xl := LONG (gv * 3)
 188   2        xl := LONG 1
 189   3        xl := LONG 200
 190   4        xl := LONG (-1)
 191   5        xl := LONG gv + LONG lv
 192   6        xl := LONG (LONG pv)
 193   7        xj := LONG_INTEGER gv
 194   8        xj := LONG_INTEGER ev
 195   9        xj := LONG_INTEGER lv
 196  10        xj := LONG_INTEGER pv
 197  11        xj := LONG_INTEGER pp^
 198  12        xj := LONG_INTEGER ga[3]
 199  13      END p7
 200          p8 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 201          LOCAL
 202            lv lw SHORT_INTEGER
 203            la AT
 204            lr RT
 205            lp PT
 206            c BYTE
 207          ENTRY
 208   1        xj := LONG_INTEGER la[n]
 209   2        xj := LONG_INTEGER gr.f1
 210   3        xj := LONG_INTEGER pr^.f1
 211   4        xj := LONG_INTEGER ef
 212   5        xj := LONG_INTEGER eg(gv)
 213   6        xj := LONG_INTEGER (gv + lv)
 214   7        xj := LONG_INTEGER (gv * 3)
 215   8        xj := LONG_INTEGER 1
 216   9        xj := LONG_INTEGER 200
 217  10        xj := LONG_INTEGER (-1)
 218  11        xj := LONG_INTEGER gv + LONG_INTEGER lv
 219  12        xj := LONG_INTEGER (LONG_INTEGER pv)
 220  13      END p8
 221          p9 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 222          LOCAL
 223            lv lw SHORT_INTEGER
 224            la AT
 225            lr RT
 226            lp PT
 227            c BYTE
 228          ENTRY
 229   1        xb := BYTE (BYTE gv)
 230   2        xs := SHORT_INTEGER (BYTE gv)
 231   3        xw := WORD (BYTE gv)
 232   4        xi := INTEGER (BYTE gv)
 233   5        xl := LONG (BYTE gv)
 234   6        xj := LONG_INTEGER (BYTE gv)
 235   7        xb := BYTE (SHORT_INTEGER gv)
 236   8        xs := SHORT_INTEGER (SHORT_INTEGER gv)
 237   9        xw := WORD (SHORT_INTEGER gv)
 238  10        xi := INTEGER (SHORT_INTEGER gv)
 239  11        xl := LONG (SHORT_INTEGER gv)
 240  12        xj := LONG_INTEGER (SHORT_INTEGER gv)
 241  13      END p9
 242          p10 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 243          LOCAL
 244            lv lw SHORT_INTEGER
 245            la AT
 246            lr RT
 247            lp PT
 248            c BYTE
 249          ENTRY
 250   1        xb := BYTE (WORD gv)
 251   2        xs := SHORT_INTEGER (WORD gv)
 252   3        xw := WORD (WORD gv)
 253   4        xi := INTEGER (WORD gv)
 254   5        xl := LONG (WORD gv)
 255   6        xj := LONG_INTEGER (WORD gv)
 256   7        xb := BYTE (INTEGER gv)
 257   8        xs := SHORT_INTEGER (INTEGER gv)
 258   9        xw := WORD (INTEGER gv)
 259  10        xi := INTEGER (INTEGER gv)
 260  11        xl := LONG (INTEGER gv)
 261  12        xj := LONG_INTEGER (INTEGER gv)
 262  13      END p10
 263          p11 PROCEDURE (pv SHORT_INTEGER, pp PT, pr PR, n WORD) RETURNS (r SHORT_INTEGER)
 264          LOCAL
 265            lv lw SHORT_INTEGER
 266            la AT
 267            lr RT
 268            lp PT
 269            c BYTE
 270          ENTRY
 271   1        xb := BYTE (LONG gv)
 272   2        xs := SHORT_INTEGER (LONG gv)
 273   3        xw := WORD (LONG gv)
 274   4        xi := INTEGER (LONG gv)
 275   5        xl := LONG (LONG gv)
 276   6        xj := LONG_INTEGER (LONG gv)
 277   7        xb := BYTE (LONG_INTEGER gv)
 278   8        xs := SHORT_INTEGER (LONG_INTEGER gv)
 279   9        xw := WORD (LONG_INTEGER gv)
 280  10        xi := INTEGER (LONG_INTEGER gv)
 281  11        xl := LONG (LONG_INTEGER gv)
 282  12        xj := LONG_INTEGER (LONG_INTEGER gv)
 283  13      END p11
 284        END c
