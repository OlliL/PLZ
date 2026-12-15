plzsys 0.00                              
   1        ! Size.p: /usr/lib/plzcg2 0xed52..0xedce (PLZ/SYS), its data 0x9ea0..0x9edc: sizes !
   2        
   3        size MODULE
   4        
   5        CONSTANT
   6          SBYTE := 1
   7          SWORD := 3
   8          SLONG := 7
   9          SQUAD := %0F
  10        
  11        EXTERNAL
  12          fatal PROCEDURE (BYTE)
  13        
  14        INTERNAL
  15          sccsid ARRAY [* BYTE] := '@[$]Size.p%T1.1 11/05/81 12:19:23 - 87wega3.2c.%00'
  16        
  17        GLOBAL
  18        
  19          larger PROCEDURE (a BYTE, b BYTE) RETURNS (r BYTE)
  20          ENTRY
  21   1        IF a > b THEN
  22   2          r := a
  23            ELSE
  24   3          r := b
  25            FI
  26   4      END larger
  27        
  28          doubled PROCEDURE (size BYTE) RETURNS (r BYTE)
  29          ENTRY
  30   1        IF size
  31            CASE SBYTE THEN
  32   2          r := SWORD
  33            CASE SWORD THEN
  34   3          r := SLONG
  35            CASE SLONG THEN
  36   4          r := SQUAD
  37            ELSE
  38   5          fatal(170)
  39            FI
  40   6      END doubled
  41        
  42        END size
