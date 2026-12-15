plzsys 0.00                              
   1        ! Driver.u.p: /usr/bin/plzcg 0x038c..0x044a (PLZ/SYS), its data 0x02ea..0x0382: the command line as one text with
   2          blanks and %0D at its end !
   3        
   4        driver_u MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          WA ARRAY [128 WORD]
   9          PWA ^WA
  10        
  11        EXTERNAL
  12          cgmain PROCEDURE (PB)
  13        
  14        INTERNAL
  15          sccsid ARRAY [* BYTE] := '@[$]Driver.u.p%T1.1 11/05/81 11:40:10 - 87wega3.2c.%00'
  16          cmdline ARRAY [101 BYTE]
  17        
  18        GLOBAL
  19        
  20          pmain PROCEDURE (argv PWA, argc WORD)
  21          LOCAL
  22            k WORD
  23            p PB
  24            n BYTE
  25            start BYTE
  26            u1 ARRAY [4 BYTE]
  27          ENTRY
  28   1        k := 0
  29   2        n := 0
  30   3        start := 0
  31            lab1: DO
  32   4          IF k = 1 THEN start := n FI
  33   6          IF k >= argc THEN EXIT FI
  34   7          p := PB argv^[k]
  35   8          IF k >= 1 THEN
  36   9            cmdline[n] := %20
  37  10            n += 1
  38              FI
  39              DO
  40  11            IF p^ = 0 THEN EXIT FI
  41  12            IF n >= %64 THEN EXIT FROM lab1 FI
  42  13            cmdline[n] := p^
  43  14            n += 1
  44  15            p := INC p
  45              OD
  46  16          k += 1
  47            OD
  48  17        cmdline[n] := %0D
  49  18        cgmain(#cmdline[start])
  50  19      END pmain
  51        
  52        END driver_u
