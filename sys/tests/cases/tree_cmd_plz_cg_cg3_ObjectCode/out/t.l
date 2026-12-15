plzsys 0.00                              
   1        ! ObjectCode.p: /usr/lib/plzcg3 0x67ec..0x6a52 (PLZ/SYS), its data 0x70c6..0x7128: words and addresses into the object
   2          file !
   3        
   4        objectcode MODULE
   5        
   6        CONSTANT
   7          RBYTE := %20
   8          RWORD := %21
   9          REXT := %23
  10          RREL := %25
  11          ISTMS := %33
  12          ILDMS := %34
  13          RADDR := %42
  14          ROFFS := %45
  15          RSHORT := %48
  16          RSEGOF := %4A
  17        
  18        EXTERNAL
  19          putob PROCEDURE (BYTE)
  20          putow PROCEDURE (WORD)
  21          flushwords PROCEDURE
  22          segment BYTE
  23          opcount ARRAY [46 BYTE]
  24        
  25        INTERNAL
  26          sccsid ARRAY [* BYTE] := '@[$]ObjectCode.p%T1.1 11/05/81 12:43:39 - 87wega3.2c.%00'
  27        
  28        GLOBAL
  29          words ARRAY [21 WORD]  ! the words of code not written yet !
  30          nwords WORD
  31        
  32        GLOBAL
  33        
  34          initwords PROCEDURE
  35          ENTRY
  36   1        nwords := 0
  37   2      END initwords
  38        
  39          putcw PROCEDURE (w WORD)
  40          ENTRY
  41   1        IF %14 + 1 = nwords THEN flushwords FI
  42   3        words[nwords] := w
  43   4        nwords += 1
  44   5      END putcw
  45        
  46        INTERNAL
  47        
  48          putcb PROCEDURE (b BYTE)
  49          ENTRY
  50   1        flushwords
  51   2        putob(RBYTE)
  52   3        putob(b)
  53   4      END putcb
  54        
  55          putseg PROCEDURE (val WORD, off WORD, sect BYTE, short BYTE)
  56          ENTRY
  57   1        IF segment = 1 THEN
  58   2          IF short = 1 THEN putob(RSHORT) FI
  59   4          putob(RSEGOF)
  60   5          putob(RREL)
  61   6          putob(sect)
  62   7          putow(0)
  63   8          IF short = 1 THEN
  64   9            putob(RBYTE)
  65  10            putob(BYTE (val + off))
  66              ELSE
  67  11            putob(RWORD)
  68  12            putow(val + off)
  69              FI
  70            ELSE
  71  13          putob(RWORD)
  72  14          putow(val + off)
  73            FI
  74  15      END putseg
  75        
  76        GLOBAL
  77        
  78          ! An address in a section: 0 code, 1 data, 2 the frame of the procedure (a constant). !
  79          putadr PROCEDURE (val WORD, off WORD, sect BYTE)
  80          ENTRY
  81   1        flushwords
  82   2        IF sect = 2 THEN
  83   3          putseg(val, off, sect, 0)
  84            ELSE
  85   4          IF val <> 0 THEN
  86   5            putob(ROFFS)
  87   6            putow(val)
  88              FI
  89   7          IF segment = 1 THEN
  90   8            putob(RREL)
  91   9            putob(sect)
  92              ELSE
  93  10            putob(RADDR)
  94  11            putob(sect)
  95  12            putob(RWORD)
  96              FI
  97  13          putow(off)
  98            FI
  99  14      END putadr
 100        
 101          ! A short segmented address. !
 102          putsadr PROCEDURE (val WORD, off WORD, sect BYTE)
 103          ENTRY
 104   1        flushwords
 105   2        IF sect = 2 THEN
 106   3          putseg(val, off, sect, 1)
 107            ELSE
 108   4          IF segment = 1 THEN putob(RSHORT) FI
 109   6          putadr(val, off, sect)
 110            FI
 111   7      END putsadr
 112        
 113          putext PROCEDURE (val WORD, num WORD)
 114          ENTRY
 115   1        flushwords
 116   2        IF val <> 0 THEN
 117   3          putob(ROFFS)
 118   4          putow(val)
 119            FI
 120   5        putob(REXT)
 121   6        putow(num)
 122   7      END putext
 123        
 124          opnds PROCEDURE (op BYTE) RETURNS (n BYTE)
 125          ENTRY
 126   1        IF op = ISTMS ORIF op = ILDMS THEN
 127   2          n := 3
 128            ELSE
 129   3          n := opcount[op]
 130            FI
 131   4      END opnds
 132        
 133        END objectcode
