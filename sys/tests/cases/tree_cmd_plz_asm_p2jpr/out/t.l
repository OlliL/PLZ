plzsys 0.00                              
   1        ! p2jpr.p: /lib/as2 and /lib/asz2 0x362c..0x3722 (PLZ/SYS), module p2jpr of the overlay of pass 2 (u8as: e.p2jpr.),
   2          with its data: the jump opcodes (transjprinst) !
   3        
   4        p2jpr MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8          TRUE := %FF
   9          FALSE := 0
  10          UNIX := 1
  11        
  12        TYPE
  13          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  14          PSYM ^SYM
  15          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  16          REC RECORD [kind b1 BYTE f2 f4 WORD b6 b7 BYTE f8 fa WORD bc bd BYTE]
  17          PREC ^REC
  18        
  19        EXTERNAL
  20          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  21          getifilebyte PROCEDURE RETURNS (BYTE)
  22          getifileword PROCEDURE RETURNS (WORD)
  23          longtable ARRAY [4 BYTE]
  24          sectab ARRAY [15 SECT]
  25          shorttable ARRAY [4 BYTE]
  26          currentsection BYTE
  27        
  28        GLOBAL
  29          transjprinst PROCEDURE RETURNS (r WORD)
  30          LOCAL
  31            p PSYM
  32            c BYTE
  33          ENTRY
  34   1        r := getifileword
  35   2        c := getifilebyte
  36   3        p := symaddr(r)
  37   4        IF p^.attr AND %80 <> 0 THEN
  38   5          p := symaddr(p^.vhi)
  39   6          sectab[currentsection].i += WORD (longtable[p^.grp] - shorttable[p^.grp])
  40   7          IF p^.attr = %DA THEN
  41   8            IF c = 1 THEN r := %B8 ELSE r := %B5 FI
  42              ELSE
  43  11            r := %27
  44              FI
  45            ELSE
  46  12          p := symaddr(p^.vhi)
  47  13          IF p^.attr = %DA THEN
  48  14            IF c = 1 THEN r := %BB ELSE r := %BA FI
  49              ELSE
  50  17            r := %29
  51              FI
  52            FI
  53  18      END transjprinst
  54        END p2jpr
