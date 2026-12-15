plzsys 0.00                              
   1        ! P.PARD7.p: /usr/bin/plzsys 0xa52e..0xa630 (PLZ/SYS), its data 0x83dc..0x8422: the type converters of the initial
   2          values !
   3        
   4        pard7 MODULE
   5        
   6        CONSTANT
   7          CARET := %0F
   8          KTYPE := %51
   9        
  10        TYPE
  11          PB ^BYTE
  12          POBJ ^OBJ
  13          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  14        
  15        EXTERNAL
  16          error PROCEDURE (BYTE)
  17          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  18          next PROCEDURE
  19          simpletype PROCEDURE RETURNS (POBJ)
  20          pointertype PROCEDURE (BYTE) RETURNS (POBJ)
  21          initprim PROCEDURE RETURNS (BYTE POBJ WORD WORD BYTE BYTE)
  22          tok BYTE
  23        
  24        INTERNAL
  25          sccsid ARRAY [* BYTE] := '@[$]P.PARD7.p%T1.1 11/05/81 11:27:48 - 87wega3.2c.%00'
  26        
  27        GLOBAL
  28        
  29          ! TYPE value. !
  30          initconv PROCEDURE RETURNS (op BYTE, t POBJ, v WORD, off WORD, kind BYTE, bad BYTE)
  31          LOCAL
  32            t2 POBJ
  33          ENTRY
  34   1        t := simpletype
  35   2        IF t = NIL ANDIF tok <> CARET THEN t := pointertype(9) FI
  36   4        IF t = NIL THEN
  37   5          error(80)
  38   6          bad := 1
  39   7          next
  40            ELSE
  41   8          op, t2, v, off, kind, bad := initprim
  42   9          IF bad <> 1 THEN
  43  10            IF op
  44                CASE %92 %93 THEN
  45  11              op := %93
  46                ELSE
  47  12              op := KTYPE
  48                FI
  49  13            IF op <> %93 THEN
  50  14              IF typesize(t)
  51                  CASE 1 THEN
  52  15                v := WORD (BYTE v)
  53                  CASE 2 THEN
  54  16                v := v
  55                  FI
  56                FI
  57              FI
  58            FI
  59  17      END initconv
  60        
  61        END pard7
