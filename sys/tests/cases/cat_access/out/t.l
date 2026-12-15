plzsys 0.00                              
   1        m MODULE
   2        TYPE
   3          R RECORD [f1 BYTE f2 WORD f3 ^R]
   4          PR ^R
   5        GLOBAL
   6          aw ARRAY [10 WORD]
   7          ab ARRAY [10 BYTE]
   8          a2 ARRAY [4 5 WORD]
   9          r R
  10          ar ARRAY [5 R]
  11          p PR
  12          pw ^WORD
  13          pb ^BYTE
  14          w WORD
  15          b BYTE
  16          ix WORD
  17          ib BYTE
  18          f PROCEDURE (q PR)
  19          LOCAL lw ARRAY [4 WORD]
  20                lr R
  21          ENTRY
  22   1        w := aw[3]
  23   2        w := aw[ix]
  24   3        w := aw[ib]
  25   4        b := ab[ix]
  26   5        w := a2[ix 2]
  27   6        w := a2[ix ix]
  28   7        w := r.f2
  29   8        b := r.f1
  30   9        w := ar[ix].f2
  31  10        w := p^.f2
  32  11        w := q^.f2
  33  12        w := q^.f3^.f2
  34  13        w := pw^
  35  14        b := pb^
  36  15        pw := #aw[ix]
  37  16        pb := INC pb
  38  17        pw := INC pw
  39  18        p := #r
  40  19        w := lw[ix]
  41  20        w := lr.f2
  42  21        aw[ix] := w
  43  22        p^.f2 := w
  44  23      END f
  45        END m
