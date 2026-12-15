plzsys 0.00                              
   1        ! IO.Level3.p: /usr/bin/plzcg 0x0d94..0x104a (PLZ/SYS), its data 0x0d7c..0x0db0: numbers and texts !
   2        
   3        io_level3 MODULE
   4        
   5        TYPE
   6          PB ^BYTE
   7        
   8        EXTERNAL
   9          putch PROCEDURE (BYTE BYTE)
  10          blanks PROCEDURE (BYTE BYTE)
  11        
  12        INTERNAL
  13          sccsid ARRAY [* BYTE] := '@[$]IO.Level3.p%T1.1 11/05/81 11:41:01 - 87wega3.2c.%00'
  14        
  15        GLOBAL
  16        
  17          putdec PROCEDURE (lu BYTE, n WORD)
  18          ENTRY
  19   1        IF n > 9 THEN putdec(lu, n / %0A) FI
  20   3        putch(lu, BYTE (n MOD %0A) + %30)
  21   4      END putdec
  22        
  23          puthex PROCEDURE (lu BYTE, n WORD)
  24          ENTRY
  25   1        IF n > %0F THEN puthex(lu, n / %10) FI
  26   3        n := n AND %0F
  27   4        IF n < %0A THEN
  28   5          putch(lu, BYTE n + %30)
  29            ELSE
  30   6          putch(lu, BYTE (n - %0A) + %41)
  31            FI
  32   7      END puthex
  33        
  34          putdecw PROCEDURE (lu BYTE, n WORD, width BYTE)
  35          ENTRY
  36   1        IF width <> 0 THEN
  37   2          IF n > 9 THEN
  38   3            putdecw(lu, n / %0A, width - 1)
  39              ELSE
  40   4            blanks(lu, width - 1)
  41              FI
  42   5          putch(lu, BYTE (n MOD %0A) + %30)
  43            FI
  44   6      END putdecw
  45        
  46          puthexw PROCEDURE (lu BYTE, n WORD, width BYTE)
  47          ENTRY
  48   1        IF width <> 0 THEN
  49   2          IF n > %0F THEN
  50   3            puthexw(lu, n / %10, width - 1)
  51              ELSE
  52   4            blanks(lu, width - 1)
  53              FI
  54   5          n := n AND %0F
  55   6          IF n < %0A THEN
  56   7            putch(lu, BYTE n + %30)
  57              ELSE
  58   8            putch(lu, BYTE (n - %0A) + %41)
  59              FI
  60            FI
  61   9      END puthexw
  62        
  63          putstr PROCEDURE (lu BYTE, p PB)
  64          ENTRY
  65            DO
  66   1          IF p^ = 0 THEN EXIT FI
  67   2          putch(lu, p^)
  68   3          p := INC p
  69            OD
  70   4      END putstr
  71        
  72        INTERNAL
  73        
  74          hexbytes PROCEDURE (lu BYTE, n WORD, k BYTE)
  75          ENTRY
  76   1        IF k > 1 THEN hexbytes(lu, n / %0100, k - 1) FI
  77   3        puthex(lu, WORD (BYTE n / %10))
  78   4        puthex(lu, WORD (BYTE n AND %0F))
  79   5      END hexbytes
  80        
  81        GLOBAL
  82        
  83          puthex4 PROCEDURE (lu BYTE, n WORD)
  84          ENTRY
  85   1        hexbytes(lu, n, 2)
  86   2      END puthex4
  87        
  88        END io_level3
