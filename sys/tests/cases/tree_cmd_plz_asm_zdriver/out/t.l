plzsys 0.00                              
   1        ! zdriver.p: /bin/as 0x0f6a..0x1028 (PLZ/SYS), pmain: the arguments joined into one line (blanks between them, CR
   2          at the end, at most 100 characters), handed to asmain without the name of the program. !
   3        
   4        zdriver MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8        
   9        TYPE
  10          ARGV ARRAY [100 ^BYTE]
  11        
  12        EXTERNAL
  13          asmain PROCEDURE (^BYTE)
  14        
  15        INTERNAL
  16          cmdline ARRAY [101 BYTE]
  17        
  18        GLOBAL
  19        
  20          ! The main program (called by smain.s): the arguments joined by blanks into one command line ended by CR (100
  21            characters at most), asmain with the part behind the program name. !
  22          pmain PROCEDURE (argc WORD, argv ^ARGV)
  23          LOCAL
  24            i WORD
  25            p ^BYTE
  26            n s BYTE
  27            x y WORD
  28          ENTRY
  29   1        i := 0
  30   2        n := 0
  31   3        s := 0
  32            loop: DO
  33   4          IF i = 1 THEN s := n FI
  34   6          IF i >= argc THEN EXIT FI
  35   7          p := argv^[i]
  36   8          IF i >= 1 THEN
  37   9            cmdline[n] := ' '
  38  10            n += 1
  39              FI
  40              DO
  41  11            IF p^ = 0 THEN EXIT FI
  42  12            IF n >= 100 THEN EXIT FROM loop FI
  43  13            cmdline[n] := p^
  44  14            n += 1
  45  15            p := INC p
  46              OD
  47  16          i += 1
  48            OD
  49  17        cmdline[n] := CR
  50  18        asmain(#cmdline[s])
  51  19      END pmain
  52        END zdriver
