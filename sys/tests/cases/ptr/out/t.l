plzsys 0.00                              
   1        p MODULE
   2        TYPE
   3          PR ^R
   4          R RECORD [a BYTE b WORD c LONG n PR v ARRAY [4 WORD]]
   5          PB ^BYTE
   6          PW ^WORD
   7          PL ^LONG
   8          PPR ^PR
   9          A ARRAY [5 R]
  10          PA ^A
  11        EXTERNAL
  12          er R
  13          ea A
  14          xf PROCEDURE (PR) RETURNS (PR)
  15        GLOBAL
  16          g R
  17          ga A
  18          gp PR
  19          pb PB
  20          pw PW
  21          pl PL
  22          pp PPR
  23          pa PA
  24          w WORD
  25          i INTEGER
  26          b BYTE
  27          l LONG
  28          bb ARRAY [20 BYTE]
  29        GLOBAL
  30          p0 PROCEDURE (q PR) RETURNS (r PR)
  31          LOCAL
  32            lr R
  33          ENTRY
  34   1        gp := #g
  35   2        gp := #er
  36   3        gp := #ga[0]
  37   4        gp := #ga[2]
  38   5        gp := #ga[w]
  39   6        gp := #lr
  40   7        gp := NIL
  41   8        gp := gp^.n
  42   9      END p0
  43          p1 PROCEDURE (q PR) RETURNS (r PR)
  44          LOCAL
  45            lr R
  46          ENTRY
  47   1        gp := gp^.n^.n
  48   2        gp := INC gp
  49   3        gp := DEC gp
  50   4        gp := INC INC gp
  51   5        gp := xf(gp)
  52   6        gp := xf(#lr)
  53   7        gp := xf(INC gp)
  54   8        gp := pp^
  55   9      END p1
  56          p2 PROCEDURE (q PR) RETURNS (r PR)
  57          LOCAL
  58            lr R
  59          ENTRY
  60   1        gp := #pp^^
  61   2        gp := #pa^[1]
  62   3        gp := #pa^[w]
  63   4        gp := PR pb
  64   5        gp := PR w
  65   6        gp := PR WORD pb
  66   7        w := WORD gp
  67   8        w := WORD #g
  68   9      END p2
  69          p3 PROCEDURE (q PR) RETURNS (r PR)
  70          LOCAL
  71            lr R
  72          ENTRY
  73   1        w := WORD #lr
  74   2        w := WORD INC gp
  75   3        pb := #g.a
  76   4        pb := #gp^.a
  77   5        pb := #bb[w]
  78   6        pb := #bb[3]
  79   7        pb := INC pb
  80   8        pb := DEC DEC DEC pb
  81   9      END p3
  82          p4 PROCEDURE (q PR) RETURNS (r PR)
  83          LOCAL
  84            lr R
  85          ENTRY
  86   1        pb := PB (WORD pb + 20)
  87   2        pb := PB #w
  88   3        pw := #gp^.v[2]
  89   4        pw := #gp^.v[w]
  90   5        pw := #g.b
  91   6        pw := PW #l
  92   7        pl := #g.c
  93   8        pl := #gp^.n^.c
  94   9      END p4
  95          p5 PROCEDURE (q PR) RETURNS (r PR)
  96          LOCAL
  97            lr R
  98          ENTRY
  99   1        pl^ := 1
 100   2        pw^ := w
 101   3        pb^ := b
 102   4        pw^ += 1
 103   5        pw^ -= w
 104   6        pb^ := pb^ + 1
 105   7        gp^.a := 1
 106   8        gp^.b := gp^.b + 1
 107   9      END p5
 108          p6 PROCEDURE (q PR) RETURNS (r PR)
 109          LOCAL
 110            lr R
 111          ENTRY
 112   1        gp^.c += 1
 113   2        gp^.n := gp
 114   3        gp^.n^.b := 5
 115   4        gp^.v[0] := 1
 116   5        gp^.v[w] := w
 117   6        ga[w].b := ga[i].b
 118   7        ga[w].v[i] := 3
 119   8        pa^[w].v[2] := pa^[1].v[w]
 120   9      END p6
 121          p7 PROCEDURE (q PR) RETURNS (r PR)
 122          LOCAL
 123            lr R
 124          ENTRY
 125   1        pp^^.b := 7
 126   2        g := gp^
 127   3        gp^ := g
 128   4        ga[1] := ga[2]
 129   5        ga[w] := gp^
 130   6        lr := g
 131   7        g := lr
 132   8        er := ea[w]
 133   9      END p7
 134          p8 PROCEDURE (q PR) RETURNS (r PR)
 135          LOCAL
 136            lr R
 137          ENTRY
 138   1        IF gp = NIL THEN w := 1 FI
 139   3        IF gp <> NIL THEN w := 1 FI
 140   5        IF gp = #g THEN w := 1 FI
 141   7        IF gp < q THEN w := 1 FI
 142   9        IF pb >= #bb[19] THEN w := 1 FI
 143  11        IF gp^.n = gp THEN w := 1 FI
 144  13        DO IF pb^ = 0 THEN EXIT FI pb := INC pb OD
 145  15        w := WORD pb - WORD #bb[0]
 146  16      END p8
 147          p9 PROCEDURE (q PR) RETURNS (r PR)
 148          LOCAL
 149            lr R
 150          ENTRY
 151   1        b := bb[pb^]
 152   2        b := bb[bb[b]]
 153   3        q := #lr
 154   4        q^.b := 1
 155   5        w := SIZEOF R
 156   6        w := SIZEOF g.v
 157   7        w := SIZEOF PR
 158   8      END p9
 159        END p
