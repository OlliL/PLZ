plzsys 0.00                              
   1        ! fio.p: /bin/as 0x16f4..0x1960 (PLZ/SYS): put a byte, a string, a field of width characters (stars when it
   2          does not fit), a number in decimal or hex; the result code of the last output. !
   3        
   4        fio MODULE
   5        
   6        EXTERNAL
   7          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
   8        
   9        GLOBAL
  10          prc BYTE := %80
  11          pcnt WORD := 0
  12          width BYTE := 7
  13          stars ARRAY [* BYTE] := '******************'
  14          blank BYTE := ' '
  15          numbuf ARRAY [19 BYTE]
  16        
  17          ! The return code of the last output of this module. !
  18          getrc PROCEDURE RETURNS (r BYTE)
  19          ENTRY
  20   1        r := prc
  21   2      END getrc
  22        
  23          ! Writes the character c to the unit lu. !
  24          putch PROCEDURE (lu BYTE, c BYTE)
  25          ENTRY
  26   1        pcnt, prc := put(lu, #c, 1)
  27   2      END putch
  28        
  29          ! Writes n bytes to the unit lu. !
  30          putstr PROCEDURE (lu BYTE, p ^BYTE, n WORD)
  31          ENTRY
  32   1        pcnt, prc := put(lu, p, n)
  33   2      END putstr
  34        
  35          ! Writes the n characters at p right-aligned in width (stars when they do not fit; no padding for width 0). !
  36          putf PROCEDURE (lu BYTE, p ^BYTE, n BYTE)
  37          LOCAL
  38            i BYTE
  39          ENTRY
  40   1        IF width = 0 THEN
  41   2          pcnt, prc := put(lu, p, WORD n)
  42            ELSE
  43   3          IF n > width THEN
  44   4            pcnt, prc := put(lu, #stars[0], WORD width)
  45              ELSE
  46   5            i := width
  47                DO
  48   6              IF i <= n THEN EXIT FI
  49   7              pcnt, prc := put(lu, #blank, 1)
  50   8              i -= 1
  51                OD
  52   9            pcnt, prc := put(lu, p, WORD n)
  53              FI
  54            FI
  55  10      END putf
  56        
  57          ! The digits of n in the radix base (unsigned): returns their start in numbuf and their number. !
  58          convert PROCEDURE (n WORD, base BYTE) RETURNS (p ^BYTE, len BYTE)
  59          LOCAL
  60            d BYTE
  61            b WORD
  62          ENTRY
  63   1        len := 0
  64   2        p := #numbuf[18]
  65   3        b := WORD base
  66   4        IF b > 1 THEN
  67              DO
  68   5            d := BYTE (n MOD b)
  69   6            IF d >= 10 THEN d += %37 ELSE d += %30 FI
  70   9            p^ := d
  71  10            len += 1
  72  11            n := n / b
  73  12            IF n = 0 THEN EXIT FI
  74  13            p := DEC p
  75              OD
  76            FI
  77  14      END convert
  78        
  79          ! Writes v in decimal, with - when negative. !
  80          putdec PROCEDURE (lu BYTE, v INTEGER)
  81          LOCAL
  82            p ^BYTE
  83            a WORD
  84            len BYTE
  85          ENTRY
  86   1        a := WORD ABS v
  87   2        p, len := convert(a, 10)
  88   3        IF v < 0 THEN
  89   4          p := DEC p
  90   5          p^ := '-'
  91   6          len += 1
  92            FI
  93   7        putf(lu, p, len)
  94   8      END putdec
  95        
  96          ! Writes v in hexadecimal. !
  97          puthex PROCEDURE (lu BYTE, v WORD)
  98          LOCAL
  99            p ^BYTE
 100            len BYTE
 101          ENTRY
 102   1        p, len := convert(v, 16)
 103   2        putf(lu, p, len)
 104   3      END puthex
 105        END fio
