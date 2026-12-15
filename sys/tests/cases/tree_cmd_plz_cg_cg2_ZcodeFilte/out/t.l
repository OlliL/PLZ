plzsys 0.00                              
   1        ! ZcodeFilte.p: /usr/lib/plzcg2 0xf356..0xf4d2 (PLZ/SYS), its data 0xa23a..0xa2a6: the bytes of the Z code without the
   2          records around them !
   3        
   4        zcodefilte MODULE
   5        
   6        CONSTANT
   7          EINSTR := 0
   8          EEND := 3
   9          RENTER := 3
  10          ESTMT := %0C
  11          RMOD := %0C
  12          EPARMS := %20
  13          RBYTE := %20
  14          RNREP := %41
  15        
  16        EXTERNAL
  17          getzb PROCEDURE RETURNS (BYTE)
  18          fatal PROCEDURE (BYTE)
  19        
  20        INTERNAL
  21          sccsid ARRAY [* BYTE] := '@[$]ZcodeFilte.p%T1.1 11/05/81 12:35:18 - 87wega3.2c.%00'
  22        
  23        GLOBAL
  24          zleft BYTE  ! the bytes left in the record RNREP !
  25        
  26        INTERNAL
  27          ztype BYTE
  28        
  29        GLOBAL
  30          zcount WORD  ! the place in the Z code !
  31        
  32        GLOBAL
  33        
  34          zcbyte PROCEDURE RETURNS (b BYTE)
  35          ENTRY
  36   1        IF zleft > 0 THEN
  37   2          b := getzb
  38   3          zcount += 1
  39   4          zleft -= 1
  40            ELSE
  41              DO
  42   5            IF getzb
  43                CASE 0 THEN
  44                CASE RENTER THEN
  45   6              fatal(195)
  46                CASE RNREP THEN
  47   7              zleft := getzb
  48   8              ztype := getzb
  49   9              IF zleft <> 0 THEN
  50  10                b := getzb
  51  11                zcount += 1
  52  12                zleft -= 1
  53  13                EXIT
  54                  FI
  55                CASE RBYTE THEN
  56  14              b := getzb
  57  15              zcount += 1
  58  16              EXIT
  59                ELSE
  60  17              fatal(196)
  61                FI
  62              OD
  63            FI
  64  18      END zcbyte
  65        
  66          ! kind: a byte of the Z code or another record. !
  67          zcnext PROCEDURE RETURNS (kind BYTE, b BYTE, n BYTE)
  68          ENTRY
  69   1        kind := EINSTR
  70   2        IF zleft > 0 THEN
  71   3          b := getzb
  72   4          zcount += 1
  73   5          zleft -= 1
  74            ELSE
  75              DO
  76   6            IF getzb
  77                CASE 0 THEN
  78                CASE RENTER THEN
  79   7              kind := EEND
  80   8              EXIT
  81                CASE RNREP THEN
  82   9              zleft := getzb
  83  10              ztype := getzb
  84  11              IF zleft <> 0 THEN
  85  12                b := getzb
  86  13                zcount += 1
  87  14                zleft -= 1
  88  15                EXIT
  89                  FI
  90                CASE RBYTE THEN
  91  16              b := getzb
  92  17              zcount += 1
  93  18              EXIT
  94                CASE RMOD THEN
  95  19              IF getzb
  96                  CASE 0 THEN
  97                  CASE 1 RENTER THEN
  98  20                kind := ESTMT
  99  21                b := getzb
 100  22                EXIT
 101                  CASE 2 THEN
 102  23                kind := EPARMS
 103  24                b := getzb
 104  25                n := getzb
 105  26                EXIT
 106                  ELSE
 107  27                fatal(198)
 108                  FI
 109                ELSE
 110  28              fatal(197)
 111                FI
 112              OD
 113            FI
 114  29      END zcnext
 115        
 116        END zcodefilte
