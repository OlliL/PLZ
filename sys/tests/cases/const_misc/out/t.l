plzsys 0.00                              
   1        k MODULE
   2        CONSTANT
   3          A := 'a'
   4          AB := 'AB'
   5          Q := '%Q'
   6          N := -1
   7          M := -A
   8          P := (A + 1) * (A - 1)
   9          NN := NOT 0
  10          AA := ABS (-5)
  11          S1 := SIZEOF BYTE
  12          S2 := SIZEOF LONG * 2
  13          X := %ABCD
  14          Y := %abcd
  15          Z := A + AB MOD 7 AND 15 OR 16 XOR 3
  16        TYPE
  17          T ARRAY [A S2 BYTE]
  18        GLOBAL
  19          t T
  20          v ARRAY [SIZEOF T MOD 100 WORD]
  21          n WORD := SIZEOF t
  22          m WORD := SIZEOF v
  23        END k
