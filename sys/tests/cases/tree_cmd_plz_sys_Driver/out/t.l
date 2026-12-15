plzsys 0.00                              
   1        ! Driver.p: /usr/bin/plzsys 0x7a00..0x7abe (PLZ/SYS), its data 0x7f7e..0x8014: the arguments of the command line
   2          joined to one line !
   3        
   4        driver MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          WA ARRAY [128 WORD]
   9          PWA ^WA
  10        
  11        EXTERNAL
  12          start PROCEDURE (PB)
  13        
  14        INTERNAL
  15          sccsid ARRAY [* BYTE] := '@[$]Driver.p%T1.1 11/05/81 10:36:15 - 87wega3.2c.%00'
  16          argline ARRAY [101 BYTE]
  17        
  18        GLOBAL
  19        
  20          ! The arguments with blanks between them, %0D at the end; the name of the program is left out. !
  21          pmain PROCEDURE (argc WORD, argv PWA)
  22          LOCAL
  23            i WORD
  24            p PB
  25            n BYTE
  26            n1 BYTE
  27            u1 ARRAY [4 BYTE]
  28          ENTRY
  29   1        i := 0
  30   2        n := 0
  31   3        n1 := 0
  32            lab1: DO
  33   4          IF i = 1 THEN n1 := n FI
  34   6          IF i >= argc THEN EXIT FI
  35   7          p := PB argv^[i]
  36   8          IF i >= 1 THEN
  37   9            argline[n] := %20
  38  10            n += 1
  39              FI
  40              DO
  41  11            IF p^ = 0 THEN EXIT FI
  42  12            IF n >= %64 THEN EXIT FROM lab1 FI
  43  13            argline[n] := p^
  44  14            n += 1
  45  15            p := INC p
  46              OD
  47  16          i += 1
  48            OD
  49  17        argline[n] := %0D
  50  18        start(#argline[n1])
  51  19      END pmain
  52        
  53        END driver
