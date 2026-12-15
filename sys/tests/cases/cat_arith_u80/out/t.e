plzsys 0.00                              
   8          w PROCEDURE
              ^
***error(S)    70
  26  17      END w
                ^
***warning(S)     4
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
end of compilation:  14 error(s)      1 warning(s)
    0 data bytes      0 z-code bytes    symbol table  1% full
