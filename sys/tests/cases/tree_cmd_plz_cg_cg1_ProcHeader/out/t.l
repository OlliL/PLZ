plzsys 0.00                              
   1        ! ProcHeader.p: /usr/bin/plzcg 0x323c..0x3490 (PLZ/SYS), its data 0x6206..0x625a: the head of the Z code and of the
   2          object file !
   3        
   4        procheader MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          RSECT := 4
   9          RCASE := %0B
  10          RMOD := %0C
  11          RSW := %0F
  12        
  13        TYPE
  14          PB ^BYTE
  15          PAIR RECORD [val WORD adr WORD]
  16          PTAB ARRAY [64 PAIR]
  17          PPTAB ^PTAB
  18        
  19        EXTERNAL
  20          setproc PROCEDURE (BYTE)
  21          getzb PROCEDURE RETURNS (BYTE)
  22          getzw PROCEDURE RETURNS (WORD)
  23          putob PROCEDURE (BYTE)
  24          putow PROCEDURE (WORD)
  25          copyb PROCEDURE RETURNS (BYTE)
  26          copyw PROCEDURE RETURNS (WORD)
  27          getzn PROCEDURE (PB BYTE)
  28          puton PROCEDURE (PB BYTE)
  29          where PROCEDURE RETURNS (WORD)
  30          alloc PROCEDURE (WORD BYTE) RETURNS (PPTAB)
  31          fatal PROCEDURE (BYTE)
  32          datasize WORD
  33          codesize WORD
  34          segment BYTE
  35          hasprocs WORD
  36          modbyte BYTE
  37          modhead PB
  38          optshare BYTE
  39          newz BYTE
  40          datapos WORD
  41          codepos WORD
  42        
  43        INTERNAL
  44          sccsid ARRAY [* BYTE] := '@[$]ProcHeader.p%T1.1 11/05/81 11:57:57 - 87wega3.2c.%00'
  45          tstack ARRAY [* BYTE] := 'LOCAL_STACK'
  46        
  47        INTERNAL
  48        
  49          getsect PROCEDURE RETURNS (size WORD)
  50          LOCAL
  51            b BYTE
  52            n BYTE
  53          ENTRY
  54   1        IF copyb <> RSECT THEN fatal(134) FI
  55   3        n := copyb - 3
  56   4        b := copyb
  57   5        size := copyw
  58            DO
  59   6          IF n = 0 THEN EXIT FI
  60   7          b := copyb
  61   8          n -= 1
  62            OD
  63   9      END getsect
  64        
  65          ! The section LOCAL_STACK, segmented and not shared. !
  66          putstack PROCEDURE
  67          ENTRY
  68   1        IF segment <> 0 ANDIF optshare <> 1 THEN
  69   2          putob(RSECT)
  70   3          putob(%0E)
  71   4          putob(0)
  72   5          putow(0)
  73   6          puton(#tstack[0], RCASE)
  74            FI
  75   7      END putstack
  76        
  77        GLOBAL
  78        
  79          prochdr PROCEDURE
  80          LOCAL
  81            kind BYTE
  82            n BYTE
  83            b BYTE
  84            w WORD
  85            vers BYTE
  86          ENTRY
  87   1        kind := copyb
  88   2        n := copyb
  89   3        IF kind
  90            CASE 1 THEN
  91   4          segment := 1
  92   5          w := getzw
  93   6          w := getzw
  94   7          putow(0)
  95   8          putow(0)
  96   9          n -= 4
  97            CASE 2 THEN
  98  10          IF optshare = 1 THEN fatal(135) FI
  99  12          segment := 0
 100  13          w := getzw
 101  14          putow(0)
 102  15          n -= 2
 103            ELSE
 104  16          fatal(130)
 105            FI
 106  17        setproc(segment)
 107  18        modhead := PB alloc(WORD n, SNONE)
 108  19        getzn(modhead, n)
 109  20        puton(modhead, n)
 110  21        IF copyb <> RMOD THEN fatal(131) FI
 111  23        n := getzb
 112  24        b := getzb
 113  25        vers := getzb
 114  26        IF vers
 115            CASE 0 THEN
 116  27          newz := 0
 117  28          n += 1
 118            CASE 1 THEN
 119  29          newz := 1
 120            ELSE
 121  30          fatal(132)
 122            FI
 123  31        putob(n)
 124  32        putob(0)
 125  33        putob(1)
 126  34        hasprocs := copyw
 127  35        modbyte := copyb
 128  36        b := copyb
 129  37        IF newz = 1 THEN
 130  38          b := copyb
 131  39          IF b <> 1 THEN fatal(132) FI
 132            ELSE
 133  41          putob(0)
 134            FI
 135  42        datapos := where
 136  43        datasize := getsect
 137  44        codepos := where
 138  45        codesize := getsect
 139  46        putstack
 140  47        w := copyw
 141  48        IF copyb <> RSW ORIF copyb <> 0 THEN fatal(133) FI
 142  50      END prochdr
 143        
 144        END procheader
