plzsys 0.00                              
   1        ! Pred.p: /usr/lib/plzcg3 0x7518..0x7898 (PLZ/SYS), its data 0x72d0..0x7330: conditions of the peephole !
   2        
   3        pred MODULE
   4        
   5        CONSTANT
   6          TNONE := 0
   7          MIMM := 1
   8          SBYTE := 1
   9          TABS := 1
  10          MREG := 2
  11          MIR := 3
  12          SWORD := 3
  13          TFRAME := 4
  14          MX := 5
  15          MBA := 6
  16          SLONG := 7
  17          MSX := %0D
  18        
  19        TYPE
  20          POPND ^OPND
  21          OPND RECORD [kind BYTE]
  22          PREGO ^REGO
  23          REGO RECORD [kind BYTE reg BYTE]
  24          PADRO ^ADRO
  25          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  26          PRXO ^RXO
  27          RXO RECORD [kind BYTE base BYTE index BYTE]
  28        
  29        EXTERNAL
  30          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  31          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  32          opbase PROCEDURE (PRXO) RETURNS (BYTE)
  33          oprel PROCEDURE (PADRO) RETURNS (BYTE WORD)
  34          opabs PROCEDURE (PADRO) RETURNS (BYTE WORD)
  35        
  36        INTERNAL
  37          sccsid ARRAY [* BYTE] := '@[$]Pred.p%T1.1 11/05/81 12:44:23 - 87wega3.2c.%00'
  38        
  39        GLOBAL
  40        
  41          samereg PROCEDURE (o1 POPND, o2 POPND) RETURNS (yes BYTE)
  42          LOCAL
  43            r1 BYTE
  44            r2 BYTE
  45          ENTRY
  46   1        yes := 0
  47   2        IF opkind(PADRO o1)
  48            CASE MREG MIR MX MSX THEN
  49   3          r1 := opreg(PREGO o1)
  50            CASE MBA THEN
  51   4          r1 := opbase(PRXO o1)
  52            ELSE
  53   5          RETURN
  54            FI
  55   6        IF opkind(PADRO o2)
  56            CASE MREG MIR MX MSX THEN
  57   7          r2 := opreg(PREGO o2)
  58            CASE MBA THEN
  59   8          r2 := opbase(PRXO o2)
  60            ELSE
  61   9          RETURN
  62            FI
  63  10        IF r1 = r2 THEN yes := 1 FI
  64  12      END samereg
  65        
  66          iszero PROCEDURE (o POPND) RETURNS (yes BYTE)
  67          LOCAL
  68            tag BYTE
  69            atag BYTE
  70            n WORD
  71            val WORD
  72          ENTRY
  73   1        yes := 0
  74   2        IF opkind(PADRO o) = MIMM THEN
  75   3          tag, n := oprel(PADRO o)
  76   4          IF tag = TNONE ORIF tag = TFRAME THEN
  77   5            atag, val := opabs(PADRO o)
  78   6            IF atag = TNONE ORIF atag = TABS THEN
  79   7              IF n + val = 0 THEN
  80   8                yes := 1
  81                  ELSE
  82   9                yes := 0
  83                  FI
  84                FI
  85              FI
  86            FI
  87  10      END iszero
  88        
  89          ! 0..15 !
  90          isnibble PROCEDURE (o POPND) RETURNS (yes BYTE)
  91          LOCAL
  92            tag BYTE
  93            atag BYTE
  94            n WORD
  95            val WORD
  96          ENTRY
  97   1        yes := 0
  98   2        IF opkind(PADRO o) = MIMM THEN
  99   3          tag, n := oprel(PADRO o)
 100   4          atag, val := opabs(PADRO o)
 101   5          IF (tag = TNONE ORIF tag = TFRAME) ANDIF atag = TABS ANDIF val + n >= 0 ANDIF val + n < %10 THEN
 102   6            yes := 1
 103              FI
 104            FI
 105   7      END isnibble
 106        
 107          is1to16 PROCEDURE (o POPND) RETURNS (yes BYTE)
 108          LOCAL
 109            tag BYTE
 110            atag BYTE
 111            n WORD
 112            val WORD
 113          ENTRY
 114   1        yes := 0
 115   2        IF opkind(PADRO o) = MIMM THEN
 116   3          tag, n := oprel(PADRO o)
 117   4          atag, val := opabs(PADRO o)
 118   5          IF (tag = TNONE ORIF tag = TFRAME) ANDIF atag = TABS ANDIF val + n > 0 ANDIF val + n <= %10 THEN
 119   6            yes := 1
 120              FI
 121            FI
 122   7      END is1to16
 123        
 124          ! -1..-16 !
 125          isneg16 PROCEDURE (o POPND, size BYTE) RETURNS (yes BYTE)
 126          LOCAL
 127            tag BYTE
 128            atag BYTE
 129            n WORD
 130            val WORD
 131          ENTRY
 132   1        IF opkind(PADRO o) = MIMM THEN
 133   2          tag, n := oprel(PADRO o)
 134   3          atag, val := opabs(PADRO o)
 135   4          IF tag = TNONE ANDIF atag = TABS THEN
 136   5            IF size
 137                CASE SBYTE THEN
 138   6              val := -(val OR %FF00)
 139                CASE SWORD THEN
 140   7              val := -val
 141                CASE SLONG THEN
 142   8              RETURN
 143                FI
 144   9            IF val > 0 ANDIF val <= %10 THEN
 145  10              yes := 1
 146  11              RETURN
 147                FI
 148              FI
 149            FI
 150  12        yes := 0
 151  13      END isneg16
 152        
 153          ! As is1to16, without a look at the kind. !
 154          valis16 PROCEDURE (o POPND) RETURNS (yes BYTE)
 155          LOCAL
 156            tag BYTE
 157            atag BYTE
 158            n WORD
 159            val WORD
 160          ENTRY
 161   1        yes := 0
 162   2        tag, n := oprel(PADRO o)
 163   3        atag, val := opabs(PADRO o)
 164   4        IF (tag = TNONE ORIF tag = TFRAME) ANDIF atag = TABS ANDIF val + n > 0 ANDIF val + n <= %10 THEN
 165   5          yes := 1
 166            FI
 167   6      END valis16
 168        
 169        END pred
