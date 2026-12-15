plzsys 0.00                              
   1        ! MachCode3.p: /usr/lib/plzcg3 0x6692..0x67ec (PLZ/SYS), its data 0x6ea0..0x70c6: the codes of the instructions !
   2        
   3        machcode3 MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          SBYTE := 1
   8          SWORD := 3
   9          SLONG := 7
  10          SQUAD := %0F
  11          RWORD := %21
  12          RNREP := %41
  13        
  14        TYPE
  15          PB ^BYTE
  16          PREGO ^REGO
  17          REGO RECORD [kind BYTE reg BYTE]
  18          PADRO ^ADRO
  19          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  20          OPCT RECORD [form BYTE b WORD w WORD l WORD]
  21        
  22        EXTERNAL
  23          putob PROCEDURE (BYTE)
  24          putow PROCEDURE (WORD)
  25          badform PROCEDURE (PB)
  26          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  27          words ARRAY [21 WORD]
  28          nwords WORD
  29        
  30        INTERNAL
  31          sccsid ARRAY [* BYTE] := '@[$]MachCode3.p%T1.1 11/05/81 12:43:27 - 87wega3.2c.%00'
  32          ! by the instruction: the form (fmt1, fmt2, fmt3) and the code for byte, word and long (%FFFF: none) !
  33          opcodes ARRAY [53 OPCT] := [[1 0 %0100 %1600] [1 %0600 %0700 %FFFF] [5 %2600 %2700 %FFFF] [6 %FFFF %1F00 %FFFF] [2
  34              %0C08 %0D08 %FFFF] [2 %0C00 %0D00 %FFFF] [1 %0A00 %0B00 %1000] [%18 %0C01 %0D01 %FFFF] [3 %2A00 %2B00 %FFFF] [1
  35              %FFFF %1B00 %1A00] [%17 %B100 %B10A %B107] [3 %2800 %2900 %FFFF] [7 %FFFF %1E00 %FFFF] [8 %FFFF %E000 %FFFF]
  36              [%0C %2000 %2100 %1400] [%12 %FFFF %7600 %FFFF] [%0F %C000 %FFFF ...] [%10 %2000 %2100 %1400] [%11 %FFFF %BD00
  37              %FFFF] [%13 %FFFF %1C01 %FFFF] [1 %FFFF %1900 %1800] [2 %0C02 %0D02 %FFFF] [%15 %FFFF %8D07 %FFFF] [1 %0400
  38              %0500 %FFFF] [%0B %FFFF %1700 %1500] [%0A %FFFF %1300 %1100] [%16 %FFFF %0D09 %FFFF] [9 %FFFF %9E00 %FFFF] [4
  39              %B209 %B309 %B30D] [4 %B201 %B301 %B305] [4 %B209 %B309 %B30D] [4 %B201 %B301 %B305] [%0D %2E00 %2F00 %1D00]
  40              [%0E %0C05 %0D05 %FFFF] [%14 %FFFF %1C09 %FFFF] [1 %0200 %0300 %1200] [2 %0C04 %0D04 %1C08] [1 %0800 %0900
  41              %FFFF] [%19 %BA04 %BB04 %FFFF] [0 %FFFF ...] [0 %FFFF ...] [0 %FFFF ...] [%1A %F000 %F080 %FFFF] [%1B %BA01
  42              %BB01 %FFFF] [%1C %BA06 %BB06 %FFFF] [0 %3000 %3100 %3500] [0 %7000 %7100 %7500] [0 %3200 %3300 %3700] [0 %7200
  43              %7300 %7700] [0 %FFFF %3400 %FFFF] [0 %FFFF %7400 %FFFF] [%1D %FFFF %1C09 %FFFF] [%13 %FFFF %1C01 %FFFF]]
  44          ! by the mode of an operand: the two upper bits of the code, %FFFF: not allowed !
  45          modebits ARRAY [14 WORD] := [%FFFF 0 %8000 0 %4000 %4000 %FFFF %FFFF %FFFF %FFFF %FFFF 0 0 %4000]
  46          tgetbin ARRAY [* BYTE] := 'GetBin: QuadSize encountered%00%00'
  47        
  48        GLOBAL
  49        
  50          getbin PROCEDURE (size BYTE, op BYTE) RETURNS (form BYTE, code WORD)
  51          ENTRY
  52   1        IF size = SNONE THEN size := SWORD FI
  53   3        form := opcodes[op].form
  54   4        IF size
  55            CASE SBYTE THEN
  56   5          code := opcodes[op].b
  57            CASE SWORD THEN
  58   6          code := opcodes[op].w
  59            CASE SLONG THEN
  60   7          code := opcodes[op].l
  61            CASE SQUAD THEN
  62   8          badform(#tgetbin[0])
  63            FI
  64   9      END getbin
  65        
  66          modeof PROCEDURE (o PREGO, text PB) RETURNS (r WORD)
  67          ENTRY
  68   1        r := modebits[opkind(PADRO o)]
  69   2        IF r = %FFFF THEN badform(text) FI
  70   4      END modeof
  71        
  72          flushwords PROCEDURE
  73          LOCAL
  74            k WORD
  75          ENTRY
  76   1        IF nwords > 0 THEN
  77   2          IF nwords > 1 THEN
  78   3            putob(RNREP)
  79   4            putob(BYTE nwords)
  80              FI
  81   5          putob(RWORD)
  82   6          k := 0
  83              DO
  84   7            IF k = nwords THEN EXIT FI
  85   8            putow(words[k])
  86   9            k += 1
  87              OD
  88  10          nwords := 0
  89            FI
  90  11      END flushwords
  91        
  92        END machcode3
