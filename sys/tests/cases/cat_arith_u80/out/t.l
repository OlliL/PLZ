plzsys 0.00                              
   1        m MODULE
   2        GLOBAL
   3          a b c WORD
   4          i j k INTEGER
   5          x y z BYTE
   6          s t SHORT_INTEGER
   7          l1 l2 l3 LONG
   8          w PROCEDURE
              ^
***error(S)    70
   9          ENTRY
  10   1        a := b + c
  11   2        a := b - c
  12   3        a := b * c
  13   4        a := b / c
  14   5        a := b MOD c
  15   6        a := b AND c
  16   7        a := b OR c
  17   8        a := b XOR c
  18   9        a := NOT b
  19  10        a := - b
  20  11        a += 1
  21  12        a -= c
  22  13        a := b + 1
  23  14        a := b * 4
  24  15        a := b / 2
  25  16        a := 0
  26  17      END w
                ^
***warning(S)     4
  27          n PROCEDURE
  28          ENTRY
  29   1        i := j * k
  30   2        i := j / k
  31   3        i := j MOD k
  32   4        i := ABS j
  33   5        i := - j
  34   6      END n
  35          bt PROCEDURE
  36          ENTRY
  37   1        x := y + z
  38   2        x := y * z
  39   3        x := y / z
  40   4        s := t / s
  41   5        x := 0
  42   6        x += 1
  43   7      END bt
  44          lg PROCEDURE
  45          ENTRY
  46   1        l1 := l2 + l3
                    ^  ^    ^
***error(S)    90 100 100
  47   2        l1 := l2 * l3
                    ^  ^    ^
***error(S)    90 100 100
  48   3        l1 := l2 / l3
                    ^  ^    ^
***error(S)    90 100 100
  49   4        l1 := 0
                    ^
***error(S)    90
  50   6        l1 := LONG a
                    ^    ^
***error(S)    90 100
  51   7      END lg
                ^
***error(S)    44
  52          cv PROCEDURE
  53          ENTRY
  54   1        a := WORD x
  55   2        i := INTEGER s
  56   3        x := BYTE a
  57   4        s := SHORT_INTEGER i
  58   5        i := INTEGER a
  59   6      END cv
  60        END m
