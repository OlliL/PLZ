plzsys 0.00                              
   1        ! MemoryOps.p: /usr/lib/plzcg2 0x87f6..0x88c0 (PLZ/SYS), its data 0x853e..0x8572: += and -= in the memory !
   2        
   3        memoryops MODULE
   4        
   5        CONSTANT
   6          IADD := 0
   7          MIMM := 1
   8          SBYTE := 1
   9          MREG := 2
  10          SWORD := 3
  11          IST := %20
  12          ZISS := %2F
  13        
  14        TYPE
  15          PDESC ^DESC
  16          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  17        
  18        EXTERNAL
  19          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  20          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  21          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  22          dval PROCEDURE (PDESC) RETURNS (WORD)
  23        
  24        INTERNAL
  25          sccsid ARRAY [* BYTE] := '@[$]MemoryOps.p%T1.1 11/05/81 12:13:45 - 87wega3.2c.%00'
  26        
  27        GLOBAL
  28        
  29          ! 1..16: INC, DEC. !
  30          isstep PROCEDURE (o PDESC) RETURNS (yes BYTE)
  31          LOCAL
  32            size BYTE
  33            v WORD
  34          ENTRY
  35   1        yes := 0
  36   2        IF dmode(o) = MIMM THEN
  37   3          size := dsize(o)
  38   4          IF size = SBYTE ORIF size = SWORD THEN
  39   5            v := dval(o)
  40   6            IF v > 0 ANDIF v < %11 THEN yes := 1 FI
  41              FI
  42            FI
  43   8      END isstep
  44        
  45          addmem PROCEDURE (op BYTE, o1 PDESC, o2 PDESC) RETURNS (done BYTE)
  46          ENTRY
  47   1        done := 0
  48   2        IF dmode(o2) = MREG ANDIF op <> ZISS THEN
  49   3          gen2(IADD, dsize(o2), o2, o1)
  50   4          gen2(IST, dsize(o2), o1, o2)
  51   5          done := 1
  52            FI
  53   6      END addmem
  54        
  55        END memoryops
