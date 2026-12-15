plzsys 0.00                              
   1        d MODULE
   2        GLOBAL
   3          d1 PROCEDURE (a0 WORD) RETURNS (r WORD)
   4          LOCAL
   5            x WORD
   6          ENTRY
   7   1        x := a0
   8   2        r := a0
   9   3      END d1
  10          d2 PROCEDURE (a0 a1 WORD) RETURNS (r WORD)
  11          LOCAL
  12            x WORD
  13          ENTRY
  14   1        x := a1
  15   2        r := a0 + a1
  16   3      END d2
  17          d3 PROCEDURE (a0 a1 a2 WORD) RETURNS (r WORD)
  18          LOCAL
  19            x WORD
  20          ENTRY
  21   1        x := a2
  22   2        r := a0 + a1 + a2
  23   3      END d3
  24          d4 PROCEDURE (a0 a1 a2 a3 WORD) RETURNS (r WORD)
  25          LOCAL
  26            x WORD
  27          ENTRY
  28   1        x := a3
  29   2        r := a0 + a1 + a2 + a3
  30   3      END d4
  31          d5 PROCEDURE (a0 a1 a2 a3 a4 WORD) RETURNS (r WORD)
  32          LOCAL
  33            x WORD
  34          ENTRY
  35   1        x := a4
  36   2        r := a0 + a1 + a2 + a3 + a4
  37   3      END d5
  38          d6 PROCEDURE (a0 a1 a2 a3 a4 a5 WORD) RETURNS (r WORD)
  39          LOCAL
  40            x WORD
  41          ENTRY
  42   1        x := a5
  43   2        r := a0 + a1 + a2 + a3 + a4 + a5
  44   3      END d6
  45          d7 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 WORD) RETURNS (r WORD)
  46          LOCAL
  47            x WORD
  48          ENTRY
  49   1        x := a6
  50   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6
  51   3      END d7
  52          d8 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 WORD) RETURNS (r WORD)
  53          LOCAL
  54            x WORD
  55          ENTRY
  56   1        x := a7
  57   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7
  58   3      END d8
  59          d9 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 WORD) RETURNS (r WORD)
  60          LOCAL
  61            x WORD
  62          ENTRY
  63   1        x := a8
  64   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8
  65   3      END d9
  66          d10 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 WORD) RETURNS (r WORD)
  67          LOCAL
  68            x WORD
  69          ENTRY
  70   1        x := a9
  71   2        r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
  72   3      END d10
  73        END d
