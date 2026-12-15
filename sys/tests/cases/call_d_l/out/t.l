plzsys 0.00                              
   1        d MODULE
   2        GLOBAL
   3          d1 PROCEDURE (a0 LONG) RETURNS (r LONG)
   4          LOCAL
   5            x LONG
   6          ENTRY
   7   1        x := a0
   8   2        r := a0
   9   3      END d1
  10          d2 PROCEDURE (a0 a1 LONG) RETURNS (r LONG)
  11          LOCAL
  12            x LONG
  13          ENTRY
  14   1        x := a1
  15   2        r := a0 + a1
  16   3      END d2
  17          d3 PROCEDURE (a0 a1 a2 LONG) RETURNS (r LONG)
  18          LOCAL
  19            x LONG
  20          ENTRY
  21   1        x := a2
  22   2        r := a0 + a1 + a2
  23   3      END d3
  24          d4 PROCEDURE (a0 a1 a2 a3 LONG) RETURNS (r LONG)
  25          LOCAL
  26            x LONG
  27          ENTRY
  28   1        x := a3
  29   2        r := a0 + a1 + a2 + a3
  30   3      END d4
  31          d5 PROCEDURE (a0 a1 a2 a3 a4 LONG) RETURNS (r LONG)
  32          LOCAL
  33            x LONG
  34          ENTRY
  35   1        x := a4
  36   2        r := a0 + a1 + a2 + a3 + a4
  37   3      END d5
  38          d6 PROCEDURE (a0 a1 a2 a3 a4 a5 LONG) RETURNS (r LONG)
  39          LOCAL
  40            x LONG
  41          ENTRY
  42   1        x := a5
  43   2        r := a0 + a1 + a2 + a3 + a4 + a5
  44   3      END d6
  45          d7 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 LONG) RETURNS (r LONG)
  46          LOCAL
  47            x LONG
  48          ENTRY
  49   1        x := a6
  50   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6
  51   3      END d7
  52          d8 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 LONG) RETURNS (r LONG)
  53          LOCAL
  54            x LONG
  55          ENTRY
  56   1        x := a7
  57   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7
  58   3      END d8
  59          d9 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 LONG) RETURNS (r LONG)
  60          LOCAL
  61            x LONG
  62          ENTRY
  63   1        x := a8
  64   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8
  65   3      END d9
  66          d10 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 LONG) RETURNS (r LONG)
  67          LOCAL
  68            x LONG
  69          ENTRY
  70   1        x := a9
  71   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
  72   3      END d10
  73        END d
