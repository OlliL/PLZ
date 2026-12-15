plzsys 0.00                              
   1        d MODULE
   2        CONSTANT
   3          K := 3
   4          MASK := %FF
   5        TYPE
   6          R RECORD [a BYTE b WORD c LONG]
   7          PB ^BYTE
   8          PR ^R
   9          N ARRAY [2 ARRAY [3 BYTE]]
  10        EXTERNAL
  11          ex WORD
  12          er R
  13          ea ARRAY [5 R]
  14          ef PROCEDURE
  15        GLOBAL
  16          gb0 BYTE
  17          gb1 BYTE := 1
  18          gb2 BYTE := K * 2 + 1
  19          gb3 gb4 gb5 BYTE := [1 2 3]
  20          gb6 gb7 BYTE := [5]
  21          gb8 gb9 BYTE := [? 7]
  22          gab ARRAY [5 BYTE] := [1 2 3 4 5]
  23          gbb ARRAY [5 BYTE] := [1 2]
  24          gcb ARRAY [50 BYTE] := [1 2 ...]
  25          gdb ARRAY [* BYTE] := [9 8 7]
  26          geb ARRAY [2 3 BYTE] := [1 2 3 4 5 6]
  27          gfb ARRAY [2 ARRAY [3 BYTE]] := [[1 2 3] [4 5 6]]
  28          ggb ARRAY [3 ARRAY [3 BYTE]] := [[1 ...] [2 ? 3] ...]
  29          ghb ARRAY [3 BYTE] := [0 ...]
  30          gs0 SHORT_INTEGER
  31          gs1 SHORT_INTEGER := 1
  32          gs2 SHORT_INTEGER := K * 2 + 1
  33          gs3 gs4 gs5 SHORT_INTEGER := [1 2 3]
  34          gs6 gs7 SHORT_INTEGER := [5]
  35          gs8 gs9 SHORT_INTEGER := [? 7]
  36          gas ARRAY [5 SHORT_INTEGER] := [1 2 3 4 5]
  37          gbs ARRAY [5 SHORT_INTEGER] := [1 2]
  38          gcs ARRAY [50 SHORT_INTEGER] := [1 2 ...]
  39          gds ARRAY [* SHORT_INTEGER] := [9 8 7]
  40          ges ARRAY [2 3 SHORT_INTEGER] := [1 2 3 4 5 6]
  41          gfs ARRAY [2 ARRAY [3 SHORT_INTEGER]] := [[1 2 3] [4 5 6]]
  42          ggs ARRAY [3 ARRAY [3 SHORT_INTEGER]] := [[1 ...] [2 ? 3] ...]
  43          ghs ARRAY [3 SHORT_INTEGER] := [0 ...]
  44          gw0 WORD
  45          gw1 WORD := 1
  46          gw2 WORD := K * 2 + 1
  47          gw3 gw4 gw5 WORD := [1 2 3]
  48          gw6 gw7 WORD := [5]
  49          gw8 gw9 WORD := [? 7]
  50          gaw ARRAY [5 WORD] := [1 2 3 4 5]
  51          gbw ARRAY [5 WORD] := [1 2]
  52          gcw ARRAY [50 WORD] := [1 2 ...]
  53          gdw ARRAY [* WORD] := [9 8 7]
  54          gew ARRAY [2 3 WORD] := [1 2 3 4 5 6]
  55          gfw ARRAY [2 ARRAY [3 WORD]] := [[1 2 3] [4 5 6]]
  56          ggw ARRAY [3 ARRAY [3 WORD]] := [[1 ...] [2 ? 3] ...]
  57          ghw ARRAY [3 WORD] := [0 ...]
  58          gi0 INTEGER
  59          gi1 INTEGER := 1
  60          gi2 INTEGER := K * 2 + 1
  61          gi3 gi4 gi5 INTEGER := [1 2 3]
  62          gi6 gi7 INTEGER := [5]
  63          gi8 gi9 INTEGER := [? 7]
  64          gai ARRAY [5 INTEGER] := [1 2 3 4 5]
  65          gbi ARRAY [5 INTEGER] := [1 2]
  66          gci ARRAY [50 INTEGER] := [1 2 ...]
  67          gdi ARRAY [* INTEGER] := [9 8 7]
  68          gei ARRAY [2 3 INTEGER] := [1 2 3 4 5 6]
  69          gfi ARRAY [2 ARRAY [3 INTEGER]] := [[1 2 3] [4 5 6]]
  70          ggi ARRAY [3 ARRAY [3 INTEGER]] := [[1 ...] [2 ? 3] ...]
  71          ghi ARRAY [3 INTEGER] := [0 ...]
  72          gl0 LONG
  73          gl1 LONG := 1
  74          gl2 LONG := K * 2 + 1
  75          gl3 gl4 gl5 LONG := [1 2 3]
  76          gl6 gl7 LONG := [5]
  77          gl8 gl9 LONG := [? 7]
  78          gal ARRAY [5 LONG] := [1 2 3 4 5]
  79          gbl ARRAY [5 LONG] := [1 2]
  80          gcl ARRAY [50 LONG] := [1 2 ...]
  81          gdl ARRAY [* LONG] := [9 8 7]
  82          gel ARRAY [2 3 LONG] := [1 2 3 4 5 6]
  83          gfl ARRAY [2 ARRAY [3 LONG]] := [[1 2 3] [4 5 6]]
  84          ggl ARRAY [3 ARRAY [3 LONG]] := [[1 ...] [2 ? 3] ...]
  85          ghl ARRAY [3 LONG] := [0 ...]
  86          gj0 LONG_INTEGER
  87          gj1 LONG_INTEGER := 1
  88          gj2 LONG_INTEGER := K * 2 + 1
  89          gj3 gj4 gj5 LONG_INTEGER := [1 2 3]
  90          gj6 gj7 LONG_INTEGER := [5]
  91          gj8 gj9 LONG_INTEGER := [? 7]
  92          gaj ARRAY [5 LONG_INTEGER] := [1 2 3 4 5]
  93          gbj ARRAY [5 LONG_INTEGER] := [1 2]
  94          gcj ARRAY [50 LONG_INTEGER] := [1 2 ...]
  95          gdj ARRAY [* LONG_INTEGER] := [9 8 7]
  96          gej ARRAY [2 3 LONG_INTEGER] := [1 2 3 4 5 6]
  97          gfj ARRAY [2 ARRAY [3 LONG_INTEGER]] := [[1 2 3] [4 5 6]]
  98          ggj ARRAY [3 ARRAY [3 LONG_INTEGER]] := [[1 ...] [2 ? 3] ...]
  99          ghj ARRAY [3 LONG_INTEGER] := [0 ...]
 100          gt1 ARRAY [* BYTE] := 'text'
 101          gt2 ARRAY [* BYTE] := 'a' 'bc' 'def%R%L%T%P%Q%%%00%fF'
 102          gr1 R := [1 2 3]
 103          gr2 R := [1]
 104          gr3 ARRAY [3 R] := [[1 2 3] [4 5 6]]
 105          gr4 ARRAY [4 R] := [[1 2 3] ...]
 106          gr5 gr6 R := [[1 2 3] [4 5 6]]
 107          gn1 gn2 N := [[[1 2 3] [4 5 6]] [[7 8 9] []]]
 108          gp1 PB := NIL
 109          gp2 PB := #'string'
 110          gp3 PR := #er
 111          gp4 PR := #gr1
 112          gp5 PR := #ea[2]
 113          gp6 PR := INC #ea[2]
 114          gp7 ARRAY [3 PR] := [#er NIL #gr3[1]]
 115          gp8 PB := #gt1[2]
 116          gp9 PB := PB #gr1
 117          gq1 PB := #gr1.a
 118          gq2 ARRAY [3 PB] := [#'one' #'two' #'three']
 119          gx ARRAY [4 WORD] := [%FFFF (-1) MASK 'AB']
 120        INTERNAL
 121          ib0 BYTE
 122          ib1 BYTE := 1
 123          ib2 BYTE := K * 2 + 1
 124          ib3 ib4 ib5 BYTE := [1 2 3]
 125          ib6 ib7 BYTE := [5]
 126          ib8 ib9 BYTE := [? 7]
 127          iab ARRAY [5 BYTE] := [1 2 3 4 5]
 128          ibb ARRAY [5 BYTE] := [1 2]
 129          icb ARRAY [50 BYTE] := [1 2 ...]
 130          idb ARRAY [* BYTE] := [9 8 7]
 131          ieb ARRAY [2 3 BYTE] := [1 2 3 4 5 6]
 132          ifb ARRAY [2 ARRAY [3 BYTE]] := [[1 2 3] [4 5 6]]
 133          igb ARRAY [3 ARRAY [3 BYTE]] := [[1 ...] [2 ? 3] ...]
 134          ihb ARRAY [3 BYTE] := [0 ...]
 135          is0 SHORT_INTEGER
 136          is1 SHORT_INTEGER := 1
 137          is2 SHORT_INTEGER := K * 2 + 1
 138          is3 is4 is5 SHORT_INTEGER := [1 2 3]
 139          is6 is7 SHORT_INTEGER := [5]
 140          is8 is9 SHORT_INTEGER := [? 7]
 141          ias ARRAY [5 SHORT_INTEGER] := [1 2 3 4 5]
 142          ibs ARRAY [5 SHORT_INTEGER] := [1 2]
 143          ics ARRAY [50 SHORT_INTEGER] := [1 2 ...]
 144          ids ARRAY [* SHORT_INTEGER] := [9 8 7]
 145          ies ARRAY [2 3 SHORT_INTEGER] := [1 2 3 4 5 6]
 146          ifs ARRAY [2 ARRAY [3 SHORT_INTEGER]] := [[1 2 3] [4 5 6]]
 147          igs ARRAY [3 ARRAY [3 SHORT_INTEGER]] := [[1 ...] [2 ? 3] ...]
 148          ihs ARRAY [3 SHORT_INTEGER] := [0 ...]
 149          iw0 WORD
 150          iw1 WORD := 1
 151          iw2 WORD := K * 2 + 1
 152          iw3 iw4 iw5 WORD := [1 2 3]
 153          iw6 iw7 WORD := [5]
 154          iw8 iw9 WORD := [? 7]
 155          iaw ARRAY [5 WORD] := [1 2 3 4 5]
 156          ibw ARRAY [5 WORD] := [1 2]
 157          icw ARRAY [50 WORD] := [1 2 ...]
 158          idw ARRAY [* WORD] := [9 8 7]
 159          iew ARRAY [2 3 WORD] := [1 2 3 4 5 6]
 160          ifw ARRAY [2 ARRAY [3 WORD]] := [[1 2 3] [4 5 6]]
 161          igw ARRAY [3 ARRAY [3 WORD]] := [[1 ...] [2 ? 3] ...]
 162          ihw ARRAY [3 WORD] := [0 ...]
 163          ii0 INTEGER
 164          ii1 INTEGER := 1
 165          ii2 INTEGER := K * 2 + 1
 166          ii3 ii4 ii5 INTEGER := [1 2 3]
 167          ii6 ii7 INTEGER := [5]
 168          ii8 ii9 INTEGER := [? 7]
 169          iai ARRAY [5 INTEGER] := [1 2 3 4 5]
 170          ibi ARRAY [5 INTEGER] := [1 2]
 171          ici ARRAY [50 INTEGER] := [1 2 ...]
 172          idi ARRAY [* INTEGER] := [9 8 7]
 173          iei ARRAY [2 3 INTEGER] := [1 2 3 4 5 6]
 174          ifi ARRAY [2 ARRAY [3 INTEGER]] := [[1 2 3] [4 5 6]]
 175          igi ARRAY [3 ARRAY [3 INTEGER]] := [[1 ...] [2 ? 3] ...]
 176          ihi ARRAY [3 INTEGER] := [0 ...]
 177          il0 LONG
 178          il1 LONG := 1
 179          il2 LONG := K * 2 + 1
 180          il3 il4 il5 LONG := [1 2 3]
 181          il6 il7 LONG := [5]
 182          il8 il9 LONG := [? 7]
 183          ial ARRAY [5 LONG] := [1 2 3 4 5]
 184          ibl ARRAY [5 LONG] := [1 2]
 185          icl ARRAY [50 LONG] := [1 2 ...]
 186          idl ARRAY [* LONG] := [9 8 7]
 187          iel ARRAY [2 3 LONG] := [1 2 3 4 5 6]
 188          ifl ARRAY [2 ARRAY [3 LONG]] := [[1 2 3] [4 5 6]]
 189          igl ARRAY [3 ARRAY [3 LONG]] := [[1 ...] [2 ? 3] ...]
 190          ihl ARRAY [3 LONG] := [0 ...]
 191          ij0 LONG_INTEGER
 192          ij1 LONG_INTEGER := 1
 193          ij2 LONG_INTEGER := K * 2 + 1
 194          ij3 ij4 ij5 LONG_INTEGER := [1 2 3]
 195          ij6 ij7 LONG_INTEGER := [5]
 196          ij8 ij9 LONG_INTEGER := [? 7]
 197          iaj ARRAY [5 LONG_INTEGER] := [1 2 3 4 5]
 198          ibj ARRAY [5 LONG_INTEGER] := [1 2]
 199          icj ARRAY [50 LONG_INTEGER] := [1 2 ...]
 200          idj ARRAY [* LONG_INTEGER] := [9 8 7]
 201          iej ARRAY [2 3 LONG_INTEGER] := [1 2 3 4 5 6]
 202          ifj ARRAY [2 ARRAY [3 LONG_INTEGER]] := [[1 2 3] [4 5 6]]
 203          igj ARRAY [3 ARRAY [3 LONG_INTEGER]] := [[1 ...] [2 ? 3] ...]
 204          ihj ARRAY [3 LONG_INTEGER] := [0 ...]
 205          it1 ARRAY [* BYTE] := 'text'
 206          it2 ARRAY [* BYTE] := 'a' 'bc' 'def%R%L%T%P%Q%%%00%fF'
 207          ir1 R := [1 2 3]
 208          ir2 R := [1]
 209          ir3 ARRAY [3 R] := [[1 2 3] [4 5 6]]
 210          ir4 ARRAY [4 R] := [[1 2 3] ...]
 211          ir5 ir6 R := [[1 2 3] [4 5 6]]
 212          in1 in2 N := [[[1 2 3] [4 5 6]] [[7 8 9] []]]
 213          ip1 PB := NIL
 214          ip2 PB := #'string'
 215          ip3 PR := #er
 216          ip4 PR := #ir1
 217          ip5 PR := #ea[2]
 218          ip6 PR := INC #ea[2]
 219          ip7 ARRAY [3 PR] := [#er NIL #ir3[1]]
 220          ip8 PB := #it1[2]
 221          ip9 PB := PB #ir1
 222          iq1 PB := #ir1.a
 223          iq2 ARRAY [3 PB] := [#'one' #'two' #'three']
 224          ix ARRAY [4 WORD] := [%FFFF (-1) MASK 'AB']
 225        END d
