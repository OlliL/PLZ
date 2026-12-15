plzsys 0.00                              
   1        ! P.SCANZ.p: /usr/bin/plzsys 0x71b6..0x7404 (PLZ/SYS), its data 0x7d6a..0x7dae: the parts of the scanner: numbers, the
   2          check behind a word !
   3        
   4        scanz MODULE
   5        
   6        CONSTANT
   7          NUMBER := 2
   8        
   9        EXTERNAL
  10          error PROCEDURE (BYTE)
  11          empty3 PROCEDURE
  12          nextch PROCEDURE
  13          noext BYTE
  14          nextlen BYTE
  15          tok BYTE
  16          tokval WORD
  17          ch BYTE
  18          tokpos BYTE
  19          prevch BYTE
  20          cclass ARRAY [128 BYTE]
  21        
  22        INTERNAL
  23          sccsid ARRAY [* BYTE] := '@[$]P.SCANZ.p%T1.1 11/05/81 10:41:11 - 87wega3.2c.%00'
  24        
  25        GLOBAL
  26        
  27          ! An error at the current character. !
  28          scanerr PROCEDURE (err BYTE)
  29          ENTRY
  30   1        tokpos := nextlen - 1
  31   2        error(err)
  32   3      END scanerr
  33        
  34          ! Warning 1 when no delimiter stands behind a word or number. !
  35          chkdelim PROCEDURE
  36          ENTRY
  37   1        empty3
  38   2        IF cclass[ch]
  39            CASE 6 7 8 3 2 THEN
  40   3          scanerr(1)
  41            FI
  42   4      END chkdelim
  43        
  44          decimal PROCEDURE
  45          LOCAL
  46            d WORD
  47            v WORD
  48            u1 WORD
  49          ENTRY
  50   1        empty3
  51   2        tok := NUMBER
  52   3        tokval := WORD (ch - '0')
  53            DO
  54   4          nextch
  55   5          IF cclass[ch] <> 8 THEN EXIT FI
  56   6          IF tokval > %1999 THEN
  57   7            IF noext = 0 THEN
  58   8              scanerr(240)
  59                ELSE
  60   9              scanerr(10)
  61                FI
  62  10            tokval := 0
  63              FI
  64  11          v := tokval * %0A
  65  12          d := WORD (ch - '0')
  66  13          IF %FFFF - d < v THEN
  67  14            IF noext = 0 THEN
  68  15              scanerr(240)
  69                ELSE
  70  16              scanerr(10)
  71                FI
  72              FI
  73  17          tokval := v + d
  74            OD
  75  18        chkdelim
  76  19      END decimal
  77        
  78          ! The value of a hexadecimal digit. !
  79          digit PROCEDURE RETURNS (v BYTE, bad BYTE)
  80          ENTRY
  81   1        empty3
  82   2        bad := 0
  83   3        IF cclass[ch] = 8 THEN
  84   4          v := ch - '0'
  85            ELSE
  86   5          IF cclass[ch] = 6 THEN
  87   6            v := ch AND %4F - %37
  88              ELSE
  89   7            bad := 1
  90              FI
  91            FI
  92   8      END digit
  93        
  94          hexnum PROCEDURE
  95          LOCAL
  96            d BYTE
  97            bad BYTE
  98          ENTRY
  99   1        empty3
 100   2        tok := NUMBER
 101   3        nextch
 102   4        d, bad := digit
 103   5        IF bad = 1 THEN
 104   6          scanerr(13)
 105            ELSE
 106   7          tokval := WORD d
 107              DO
 108   8            nextch
 109   9            d, bad := digit
 110  10            IF bad = 1 THEN EXIT FI
 111  11            IF tokval > %0FFF THEN
 112  12              IF noext = 0 THEN
 113  13                scanerr(240)
 114                  ELSE
 115  14                scanerr(16)
 116                  FI
 117  15              tokval := 0
 118                FI
 119  16            tokval := tokval * %10 + WORD d
 120              OD
 121            FI
 122  17        chkdelim
 123  18      END hexnum
 124        
 125          ! Whether a + or - has a blank before and none behind it. !
 126          signalone PROCEDURE RETURNS (r BYTE)
 127          ENTRY
 128   1        IF cclass[prevch] = 4 ANDIF cclass[ch] <> 4 THEN
 129   2          r := 1
 130            ELSE
 131   3          r := 0
 132            FI
 133   4      END signalone
 134        
 135        END scanz
