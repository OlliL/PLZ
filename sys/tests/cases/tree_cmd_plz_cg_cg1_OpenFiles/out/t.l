plzsys 0.00                              
   1        ! OpenFiles.p: /usr/bin/plzcg 0x29ce..0x2d04 (PLZ/SYS), its data 0x60f0..0x618c: the command line: options and file
   2          names !
   3        
   4        openfiles MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8        
   9        EXTERNAL
  10          fatal PROCEDURE (BYTE)
  11          files ARRAY [9 PB]
  12          optlist BYTE
  13          opttree BYTE
  14          optshare BYTE
  15          optverb BYTE
  16          optdebug BYTE
  17        
  18        INTERNAL
  19          sccsid ARRAY [* BYTE] := '@[$]OpenFiles.p%T1.1 11/05/81 11:56:39 - 87wega3.2c.%00'
  20          y6124 ARRAY [2 BYTE]
  21        
  22        GLOBAL
  23          cmdptr PB
  24        
  25        INTERNAL
  26          casebit BYTE := ' '  ! ' ': the extension in small letters !
  27        
  28        GLOBAL
  29          nameptr PB  ! the next place in namebuf !
  30          extz ARRAY [* BYTE] := '.Z%00'
  31          nameout ARRAY [* BYTE] := 't.out%00'
  32          noext BYTE
  33          extl ARRAY [* BYTE] := '.L%00'
  34          extd ARRAY [* BYTE] := '.D%00'
  35        
  36        INTERNAL
  37        
  38          isend PROCEDURE (c BYTE) RETURNS (yes BYTE)
  39          ENTRY
  40   1        IF c
  41            CASE ';' %0D ' ' THEN
  42   2          yes := 1
  43            ELSE
  44   3          yes := 0
  45            FI
  46   4      END isend
  47        
  48          isblank PROCEDURE (c BYTE) RETURNS (yes BYTE)
  49          ENTRY
  50   1        IF c
  51            CASE ' ' 9 THEN
  52   2          yes := 1
  53            ELSE
  54   3          yes := 0
  55            FI
  56   4      END isblank
  57        
  58        GLOBAL
  59        
  60          ! Up to a blank or the end, a blank behind it. !
  61          copyname PROCEDURE (src PB, dst PB) RETURNS (last PB, next PB)
  62          LOCAL
  63            c BYTE
  64          ENTRY
  65            DO
  66   1          c := src^
  67   2          IF isblank(c) = 1 ORIF isend(c) = 1 THEN EXIT FI
  68   3          dst^ := c
  69   4          src := INC src
  70   5          dst := INC dst
  71            OD
  72   6        dst^ := %20
  73   7        next := INC dst
  74   8        last := DEC src
  75   9      END copyname
  76        
  77          skipblanks PROCEDURE
  78          ENTRY
  79            DO
  80   1          IF isblank(cmdptr^) <> 1 THEN EXIT FI
  81   2          cmdptr := INC cmdptr
  82            OD
  83   3      END skipblanks
  84        
  85        INTERNAL
  86        
  87          getname PROCEDURE (lu BYTE)
  88          ENTRY
  89   1        skipblanks
  90   2        files[lu] := nameptr
  91   3        cmdptr, nameptr := copyname(cmdptr, nameptr)
  92   4      END getname
  93        
  94        GLOBAL
  95        
  96          ! 1: the name ends with .z or .Z. !
  97          hasz PROCEDURE (name PB) RETURNS (yes BYTE)
  98          LOCAL
  99            p PB
 100          ENTRY
 101   1        yes := 0
 102   2        p := name
 103            DO
 104   3          IF p^ = %20 THEN EXIT FI
 105   4          p := INC p
 106            OD
 107   5        p := DEC p
 108   6        IF p^ OR %20 = %7A THEN
 109   7          p := DEC p
 110   8          IF p^ = %2E THEN yes := 1 FI
 111            FI
 112  10      END hasz
 113        
 114          ! The extension .z replaced by ext, or ext added; behind a Z in capital letters. !
 115          setext PROCEDURE (name PB, ext PB)
 116          LOCAL
 117            p PB
 118            ep PB
 119            c BYTE
 120          ENTRY
 121   1        p := name
 122            DO
 123   2          IF p^ = %20 THEN EXIT FI
 124   3          p := INC p
 125            OD
 126   4        ep := p
 127   5        p := DEC p
 128   6        IF p^ = %5A THEN casebit := 0 FI
 129   8        IF p^ OR %20 = %7A THEN
 130   9          p := DEC p
 131  10          IF p^ = %2E THEN
 132  11            nameptr := p
 133              ELSE
 134  12            nameptr := ep
 135              FI
 136            ELSE
 137  13          nameptr := ep
 138            FI
 139            DO
 140  14          IF ext^ = 0 THEN EXIT FI
 141  15          c := ext^
 142  16          IF c <> '.' THEN c := c OR casebit FI
 143  18          nameptr^ := c
 144  19          nameptr := INC nameptr
 145  20          ext := INC ext
 146            OD
 147  21        nameptr^ := %20
 148  22        nameptr := INC nameptr
 149  23      END setext
 150        
 151          ! -o file, -l, -t, -s, -v, -d; a word without - is the Z code file. !
 152          options PROCEDURE
 153          ENTRY
 154            DO
 155   1          IF cmdptr^
 156              CASE %0D %3B THEN
 157   2            EXIT
 158              CASE %20 9 THEN
 159              CASE %2D THEN
 160   3            cmdptr := INC cmdptr
 161   4            IF cmdptr^
 162                CASE %6F %4F THEN
 163   5              cmdptr := INC cmdptr
 164   6              getname(5)
 165                CASE %6C %4C THEN
 166   7              optlist := 1
 167                CASE %74 %54 THEN
 168   8              opttree := 1
 169                CASE %73 %53 THEN
 170   9              optshare := 1
 171                CASE %76 %56 THEN
 172  10              optverb := 1
 173                CASE %64 %44 THEN
 174  11              optdebug := 1
 175                ELSE
 176  12              fatal(3)
 177                FI
 178              ELSE
 179  13            getname(4)
 180              FI
 181  14          cmdptr := INC cmdptr
 182            OD
 183  15      END options
 184        
 185        END openfiles
