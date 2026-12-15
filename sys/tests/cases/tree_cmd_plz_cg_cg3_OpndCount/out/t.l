plzsys 0.00                              
   1        ! OpndCount.p: /usr/lib/plzcg3 0x6a52..0x6dd2 (PLZ/SYS), its data 0x7128..0x7224: the length of the instructions !
   2        
   3        opndcount MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          MIMM := 1
   8          SBYTE := 1
   9          MREG := 2
  10          MIR := 3
  11          SWORD := 3
  12          MDA := 4
  13          MX := 5
  14          MBA := 6
  15          MBX := 7
  16          SLONG := 7
  17          MLAB := 9
  18          MIMMS := %0B
  19          MCC := %0C
  20          MSX := %0D
  21          ISTMS := %33
  22        
  23        TYPE
  24          PINST ^INST
  25          POPND ^OPND
  26          OPND RECORD [kind BYTE]
  27          PADRO ^ADRO
  28          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  29          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  30        
  31        EXTERNAL
  32          fatal PROCEDURE (BYTE)
  33          instop PROCEDURE (PINST) RETURNS (BYTE)
  34          instsize PROCEDURE (PINST) RETURNS (BYTE)
  35          nextinst PROCEDURE (PINST) RETURNS (PINST)
  36          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  37          setlen PROCEDURE (PINST BYTE)
  38          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  39          adrsize BYTE
  40          idxsize BYTE
  41        
  42        INTERNAL
  43          sccsid ARRAY [* BYTE] := '@[$]OpndCount.p%T1.1 11/05/81 12:43:50 - 87wega3.2c.%00'
  44        
  45        GLOBAL
  46          opcount ARRAY [46 BYTE] := [2 2 2 1 1 1 2 2 2 2 1 2 2 2 2 2 2 2 2 3 2 1 0 2 2 2 2 1 2 2 2 2 2 2 3 2 1 2 4 4 2 1 2 3
  47              4 1]  ! the number of operands by the instruction !
  48        
  49        INTERNAL
  50          lencode ARRAY [54 BYTE] := [3 3 2 1 1 1 3 5 2 3 1 2 7 8 3 3 4 3 2 6 3 1 %0A 3 %14 3 3 9 5 5 5 5 %14 %0B 6 3 1 3 %0F
  51              0 0 0 8 %0E %0F 0 0 0 0 0 0 0 6 0]  ! how to count the length, by the instruction !
  52        
  53        INTERNAL
  54        
  55          ! The bytes an operand takes behind the instruction. !
  56          extralen PROCEDURE (size BYTE, kind BYTE) RETURNS (n BYTE)
  57          ENTRY
  58   1        IF kind
  59            CASE MIMM MIMMS MCC THEN
  60            CASE MREG MIR THEN
  61   2          size := SNONE
  62            CASE MDA MX MLAB THEN
  63   3          size := adrsize
  64            CASE MBA MSX THEN
  65   4          size := idxsize
  66            CASE MBX THEN
  67   5          size := SWORD
  68            ELSE
  69   6          fatal(140)
  70            FI
  71   7        IF size
  72            CASE SNONE THEN
  73   8          n := 0
  74            CASE SBYTE THEN
  75   9          n := 2
  76            CASE SWORD THEN
  77  10          n := 2
  78            CASE SLONG THEN
  79  11          n := 4
  80            FI
  81  12      END extralen
  82        
  83        GLOBAL
  84        
  85          setlens PROCEDURE (i PINST)
  86          LOCAL
  87            op BYTE
  88            n BYTE
  89            o1 POPND
  90            o2 POPND
  91          ENTRY
  92            DO
  93   1          IF i = NIL THEN EXIT FI
  94   2          IF instop(i) = ISTMS THEN
  95   3            o1 := operand(i, 1)
  96   4            o2 := operand(i, 2)
  97   5            n := extralen(instsize(i), opkind(PADRO o1)) + 4 + extralen(instsize(i), opkind(PADRO o2))
  98   6            setlen(i, n)
  99   7            i := nextinst(i)
 100   8            EXIT
 101              FI
 102   9          op := instop(i)
 103  10          IF lencode[instop(i)]
 104              CASE 0 THEN
 105  11            n := 0
 106              CASE 1 2 %14 THEN
 107  12            o1 := operand(i, 1)
 108  13            n := extralen(instsize(i), opkind(PADRO o1)) + 2
 109              CASE 3 7 THEN
 110  14            o2 := operand(i, 2)
 111  15            n := extralen(instsize(i), opkind(PADRO o2)) + 2
 112              CASE 4 8 9 %0A THEN
 113  16            n := 2
 114              CASE 5 THEN
 115  17            o1 := operand(i, 1)
 116  18            n := extralen(instsize(i), opkind(PADRO o1)) + 4
 117              CASE 6 THEN
 118  19            o1 := operand(i, 1)
 119  20            o2 := operand(i, 2)
 120  21            n := extralen(instsize(i), opkind(PADRO o1)) + 4 + extralen(instsize(i), opkind(PADRO o2))
 121              CASE %0B THEN
 122  22            o1 := operand(i, 1)
 123  23            o2 := operand(i, 2)
 124  24            n := extralen(instsize(i), opkind(PADRO o1)) + 2 + extralen(instsize(i), opkind(PADRO o2))
 125              CASE %0E %0F THEN
 126  25            n := 4
 127              ELSE
 128  26            fatal(144)
 129              FI
 130  27          setlen(i, n)
 131  28          i := nextinst(i)
 132            OD
 133  29      END setlens
 134        
 135        END opndcount
