plzsys 0.00                              
   1        ! Format.p: /usr/lib/plzcg3 0x40c8..0x4302 (PLZ/SYS), its data 0x6548..0x6586: from the instructions to the machine
   2          code !
   3        
   4        format MODULE
   5        
   6        CONSTANT
   7          ICASE := %28
   8          ILABEL := %29
   9          ISTMT := %2D
  10        
  11        TYPE
  12          PINST ^INST
  13          POPND ^OPND
  14          OPND RECORD [kind BYTE]
  15          PREGO ^REGO
  16          REGO RECORD [kind BYTE reg BYTE]
  17          PADRO ^ADRO
  18          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  19          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  20        
  21        EXTERNAL
  22          alloc PROCEDURE (WORD BYTE) RETURNS (PREGO)
  23          instop PROCEDURE (PINST) RETURNS (BYTE)
  24          instsize PROCEDURE (PINST) RETURNS (BYTE)
  25          nextinst PROCEDURE (PINST) RETURNS (PINST)
  26          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  27          forms1 PROCEDURE (BYTE BYTE BYTE WORD PREGO PADRO POPND POPND)
  28          forms2 PROCEDURE (BYTE BYTE BYTE WORD PADRO PREGO PADRO POPND)
  29          forms3 PROCEDURE (BYTE BYTE BYTE WORD PREGO PREGO PREGO POPND)
  30          getbin PROCEDURE (BYTE BYTE) RETURNS (BYTE WORD)
  31          flushwords PROCEDURE
  32          initwords PROCEDURE
  33          opnds PROCEDURE (BYTE) RETURNS (BYTE)
  34          memmask BYTE
  35        
  36        INTERNAL
  37          sccsid ARRAY [* BYTE] := '@[$]Format.p%T1.1 11/05/81 12:41:44 - 87wega3.2c.%00'
  38        
  39        GLOBAL
  40        
  41          putcode PROCEDURE (i PINST)
  42          LOCAL
  43            op BYTE
  44            size BYTE
  45            n BYTE
  46            form BYTE
  47            o1 POPND
  48            o2 POPND
  49            o3 POPND
  50            o4 POPND
  51            code WORD
  52          ENTRY
  53   1        initwords
  54            DO
  55   2          IF i = NIL THEN EXIT FI
  56   3          op := instop(i)
  57   4          IF op
  58              CASE ILABEL ICASE ISTMT THEN
  59   5            i := nextinst(i)
  60              ELSE
  61   6            size := instsize(i)
  62   7            form, code := getbin(size, op)
  63   8            n := opnds(op)
  64   9            IF n > 0 THEN o1 := operand(i, 1) FI
  65  11            IF n > 1 THEN o2 := operand(i, 2) FI
  66  13            IF n > 2 THEN o3 := operand(i, 3) FI
  67  15            IF n > 3 THEN o4 := operand(i, 4) FI
  68  17            IF form <= %0C THEN
  69  18              forms1(op, form, size, code, PREGO o1, PADRO o2, o3, o4)
  70                ELSE
  71  19              IF form <= %18 ORIF form = %1D THEN
  72  20                forms2(op, form, size, code, PADRO o1, PREGO o2, PADRO o3, o4)
  73                  ELSE
  74  21                forms3(op, form, size, code, PREGO o1, PREGO o2, PREGO o3, o4)
  75                  FI
  76                FI
  77  22            i := nextinst(i)
  78              FI
  79            OD
  80  23        flushwords
  81  24      END putcode
  82        
  83          newinst PROCEDURE (op BYTE, size BYTE) RETURNS (r PINST)
  84          LOCAL
  85            len WORD
  86            k BYTE
  87          ENTRY
  88   1        len := WORD opnds(op) * 2 + %0A
  89   2        r := PINST alloc(len, memmask)
  90   3        r^.op := op
  91   4        r^.size := size
  92   5        r^.len := 0
  93   6        r^.next := NIL
  94   7        r^.prev := NIL
  95   8        k := 0
  96            DO
  97   9          IF opnds(op) = k THEN EXIT FI
  98  10          r^.opnds[k] := NIL
  99  11          k += 1
 100            OD
 101  12      END newinst
 102        
 103        END format
