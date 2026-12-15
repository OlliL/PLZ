plzsys 0.00                              
   1        s MODULE
   2        TYPE
   3          P RECORD [x y INTEGER]
   4          S RECORD [fr to2 P c BYTE]
   5          T RECORD [a BYTE b WORD c BYTE d LONG e BYTE f ARRAY [3 BYTE] g WORD]
   6          U RECORD [s ARRAY [4 S] t T]
   7        GLOBAL
   8          s1 s2 S
   9          t T
  10          u ARRAY [3 U]
  11          w WORD
  12          f PROCEDURE (s S, t T) RETURNS (r P)
  13          ENTRY
  14   1        s1 := s
  15   2        s1.fr := s.to2
  16   3        s1.fr.x := s.fr.y
  17   4        r := s.fr
  18   5        r.x := INTEGER t.b
  19   6      END f
  20          g PROCEDURE
  21          LOCAL
  22            p P
  23            v U
  24          ENTRY
  25   1        p := f(s1, t)
  26   2        s1 := s2
  27   3        s2.to2 := p
  28   4        t.a := 1
  29   5        t.b := 2
  30   6        t.c := t.a
  31   7        t.d := 3
  32   8        t.e := t.f[w]
  33   9        t.g := SIZEOF T
  34  10        u[w].s[2].fr.y := p.x
  35  11        v := u[1]
  36  12        u[w].t := v.t
  37  13        v.s[w].c := u[0].s[1].c
  38  14        v.t.f[2] := 9
  39  15      END g
  40        END s
