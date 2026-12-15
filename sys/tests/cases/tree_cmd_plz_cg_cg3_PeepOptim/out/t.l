plzsys 0.00                              
   1        ! PeepOptim.p: /usr/lib/plzcg3 0x6dd2..0x731e (PLZ/SYS), its data 0x7224..0x727e: small improvements !
   2        
   3        peepoptim MODULE
   4        
   5        CONSTANT
   6          IADD := 0
   7          MIMM := 1
   8          SBYTE := 1
   9          TABS := 1
  10          MREG := 2
  11          SWORD := 3
  12          SLONG := 7
  13          IDEC := 8
  14          IINC := %0B
  15          ILD := %0E
  16          ILDA := %0F
  17          ILDK := %12
  18          ISUB := %23
  19          IXOR := %25
  20        
  21        TYPE
  22          PINST ^INST
  23          POPND ^OPND
  24          OPND RECORD [kind BYTE]
  25          PREGO ^REGO
  26          REGO RECORD [kind BYTE reg BYTE]
  27          PADRO ^ADRO
  28          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  29          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  30        
  31        EXTERNAL
  32          newinst PROCEDURE (BYTE BYTE) RETURNS (PINST)
  33          instop PROCEDURE (PINST) RETURNS (BYTE)
  34          instsize PROCEDURE (PINST) RETURNS (BYTE)
  35          nextinst PROCEDURE (PINST) RETURNS (PINST)
  36          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  37          setlen PROCEDURE (PINST BYTE)
  38          setopnd PROCEDURE (PINST BYTE POPND)
  39          regopnd PROCEDURE (BYTE) RETURNS (PREGO)
  40          newopnd PROCEDURE (BYTE) RETURNS (PREGO)
  41          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  42          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  43          opabsval PROCEDURE (PADRO) RETURNS (WORD)
  44          setopabs PROCEDURE (PADRO BYTE WORD)
  45          replace PROCEDURE (PINST PINST)
  46          remove PROCEDURE (PINST) RETURNS (PINST)
  47          linkinst PROCEDURE (PINST PINST)
  48          samereg PROCEDURE (POPND POPND) RETURNS (BYTE)
  49          iszero PROCEDURE (POPND) RETURNS (BYTE)
  50          isnibble PROCEDURE (POPND) RETURNS (BYTE)
  51          is1to16 PROCEDURE (POPND) RETURNS (BYTE)
  52          isneg16 PROCEDURE (POPND BYTE) RETURNS (BYTE)
  53          valis16 PROCEDURE (POPND) RETURNS (BYTE)
  54          segment BYTE
  55        
  56        INTERNAL
  57          sccsid ARRAY [* BYTE] := '@[$]PeepOptim.p%T1.1 11/05/81 12:44:02 - 87wega3.2c.%00'
  58        
  59        INTERNAL
  60        
  61          ! LD r,#0: XOR r,r !
  62          mkclear PROCEDURE (o POPND, size BYTE) RETURNS (r PINST)
  63          LOCAL
  64            i PINST
  65            o2 PREGO
  66          ENTRY
  67   1        IF size
  68            CASE SBYTE SWORD THEN
  69   2          r := newinst(IXOR, size)
  70            CASE SLONG THEN
  71   3          r := newinst(IXOR, SWORD)
  72            FI
  73   4        setlen(r, 2)
  74   5        setopnd(r, 1, o)
  75   6        setopnd(r, 2, o)
  76   7        IF size = SLONG THEN
  77   8          i := newinst(IXOR, SWORD)
  78   9          setlen(i, 2)
  79  10          o2 := regopnd(opreg(PREGO o) + 1)
  80  11          setopnd(i, 1, POPND o2)
  81  12          setopnd(i, 2, POPND o2)
  82  13          linkinst(r, i)
  83            FI
  84  14      END mkclear
  85        
  86          mkldk PROCEDURE (o1 POPND, o2 POPND) RETURNS (r PINST)
  87          ENTRY
  88   1        r := newinst(ILDK, SWORD)
  89   2        setlen(r, 2)
  90   3        setopnd(r, 1, o1)
  91   4        setopnd(r, 2, o2)
  92   5      END mkldk
  93        
  94          mkinc PROCEDURE (o1 POPND, o2 POPND, size BYTE) RETURNS (r PINST)
  95          ENTRY
  96   1        r := newinst(IINC, size)
  97   2        setlen(r, 2)
  98   3        setopnd(r, 1, o1)
  99   4        setopnd(r, 2, o2)
 100   5      END mkinc
 101        
 102          mkdec PROCEDURE (o1 POPND, o2 POPND, size BYTE) RETURNS (r PINST)
 103          ENTRY
 104   1        r := newinst(IDEC, size)
 105   2        setlen(r, 2)
 106   3        setopnd(r, 1, o1)
 107   4        setopnd(r, 2, o2)
 108   5      END mkdec
 109        
 110          negate PROCEDURE (o PADRO, size BYTE)
 111          LOCAL
 112            n WORD
 113          ENTRY
 114   1        n := opabsval(o)
 115   2        IF size
 116            CASE SBYTE THEN
 117   3          n := -(n OR %FF00)
 118            CASE SWORD THEN
 119   4          n := -n
 120            FI
 121   5        setopabs(o, TABS, n)
 122   6      END negate
 123        
 124        GLOBAL
 125        
 126          ! LD #0: XOR; LD #0..15: LDK; ADD and SUB of 0: gone, of 1..16: INC, DEC; LDA r,n(r): INC. !
 127          peephole PROCEDURE (i PINST)
 128          LOCAL
 129            r PINST
 130            o1 POPND
 131            o2 POPND
 132            o3 PREGO
 133            o4 PREGO
 134            size BYTE
 135          ENTRY
 136            DO
 137   1          IF i = NIL THEN EXIT FI
 138   2          r := NIL
 139   3          IF instop(i)
 140              CASE ILD THEN
 141   4            o1 := operand(i, 1)
 142   5            o2 := operand(i, 2)
 143   6            IF opkind(PADRO o1) = MREG THEN
 144   7              IF iszero(o2) = 1 THEN
 145   8                r := mkclear(o1, instsize(i))
 146                  ELSE
 147   9                IF isnibble(o2) = 1 ANDIF instsize(i) = SWORD THEN r := mkldk(o1, o2) FI
 148                  FI
 149                FI
 150              CASE IADD THEN
 151  11            o1 := operand(i, 1)
 152  12            o2 := operand(i, 2)
 153  13            IF iszero(o2) = 1 THEN
 154  14              i := remove(i)
 155                ELSE
 156  15              size := instsize(i)
 157  16              IF size = SBYTE ORIF size = SWORD THEN
 158  17                IF is1to16(o2) = 1 THEN
 159  18                  r := mkinc(o1, o2, size)
 160                    ELSE
 161  19                  IF isneg16(o2, size) = 1 THEN
 162  20                    negate(PADRO o2, size)
 163  21                    r := mkdec(o1, o2, size)
 164                      FI
 165                    FI
 166                  FI
 167                FI
 168              CASE ISUB THEN
 169  22            o1 := operand(i, 1)
 170  23            o2 := operand(i, 2)
 171  24            IF iszero(o2) = 1 THEN
 172  25              i := remove(i)
 173                ELSE
 174  26              size := instsize(i)
 175  27              IF size = SBYTE ORIF size = SWORD THEN
 176  28                IF is1to16(o2) = 1 THEN
 177  29                  r := mkdec(o1, o2, size)
 178                    ELSE
 179  30                  IF isneg16(o2, size) = 1 THEN
 180  31                    negate(PADRO o2, size)
 181  32                    r := mkinc(o1, o2, size)
 182                      FI
 183                    FI
 184                  FI
 185                FI
 186              CASE ILDA THEN
 187  33            o1 := operand(i, 1)
 188  34            o2 := operand(i, 2)
 189  35            IF samereg(o1, o2) = 1 ANDIF valis16(o2) = 1 THEN
 190  36              o4 := newopnd(MIMM)
 191  37              setopabs(PADRO o4, TABS, opabsval(PADRO o2))
 192  38              IF segment = 1 THEN
 193  39                o3 := regopnd(opreg(PREGO o1) + 1)
 194                  ELSE
 195  40                o3 := PREGO o1
 196                  FI
 197  41              r := mkinc(POPND o3, POPND o4, SWORD)
 198                FI
 199              FI
 200  42          IF r <> NIL THEN replace(i, r) FI
 201  44          i := nextinst(i)
 202            OD
 203  45      END peephole
 204        
 205        END peepoptim
