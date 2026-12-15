plzsys 0.00                              
   1        ! AddrMath.p: /usr/bin/plzcg 0x021a..0x0340 (PLZ/SYS), its data 0x0170..0x01b4: unsigned arithmetic with pointers !
   2        
   3        addrmath MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          SBYTE := 1
   8          SWORD := 3
   9          SLONG := 7
  10        
  11        TYPE
  12          PB ^BYTE
  13        
  14        INTERNAL
  15          sccsid ARRAY [* BYTE] := '@[$]AddrMath.p%T1.1 11/05/81 11:39:45 - 87wega3.2c.%00'
  16        
  17        GLOBAL
  18        
  19          addptr PROCEDURE (p PB, n WORD) RETURNS (r PB)
  20          ENTRY
  21   1        r := PB (WORD p + n)
  22   2      END addptr
  23        
  24          subptr PROCEDURE (p PB, n WORD) RETURNS (r PB)
  25          ENTRY
  26   1        r := PB (WORD p - n)
  27   2      END subptr
  28        
  29          ! 1: p + n lies behind the end of the address space. !
  30          wraps PROCEDURE (p PB, n WORD) RETURNS (yes BYTE)
  31          ENTRY
  32   1        IF WORD p + n < WORD p THEN
  33   2          yes := 1
  34            ELSE
  35   3          yes := 0
  36            FI
  37   4      END wraps
  38        
  39          maxptr PROCEDURE (p PB) RETURNS (r PB)
  40          ENTRY
  41   1        r := PB %FFFF
  42   2      END maxptr
  43        
  44          ! mask SWORD, SLONG: an even address. !
  45          align PROCEDURE (p WORD, mask BYTE) RETURNS (r PB)
  46          ENTRY
  47   1        IF mask
  48            CASE SNONE SBYTE THEN
  49   2          r := PB p
  50            CASE SWORD SLONG THEN
  51   3          IF LONG p AND 1 = 1 THEN
  52   4            r := PB (p + 1)
  53              ELSE
  54   5            r := PB p
  55              FI
  56            FI
  57   6      END align
  58        
  59        END addrmath
