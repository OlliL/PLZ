plzsys 0.00                              
   1        ! Order.p: /usr/lib/plzcg2 0xd43c..0xd820 (PLZ/SYS), its data 0x9a2a..0x9ae2: the side that comes first !
   2        
   3        order MODULE
   4        
   5        CONSTANT
   6          ZLDC := 0
   7          ZLD := 1
   8          ZLDI := 2
   9          ZSTI := 6
  10          ZLDA := 9
  11          ZIAS := %0E
  12          ZBIN := %0F
  13          ZUOP := %10
  14          ZINC := %11
  15          ZCNV := %12
  16          ZCJP := %13
  17          ZJMP := %14
  18          ZSJP := %15
  19          ZCALL := %16
  20          ZMST := %17
  21          ZENT := %18
  22          ZRET := %19
  23          ZNOP := %1A
  24          ZSHIFT := %1B
  25          ZLABEL := %1C
  26          ZCASE := %1D
  27          ZRTNTYP := %1E
  28          ZJM := %1F
  29          ZJMV := %20
  30          ZMOV := %21
  31          ZLDM := %22
  32          ZSTM := %23
  33          ZDISP := %2E
  34          ZSUB := %31
  35          ZDIV := %33
  36          ZMOD := %34
  37          ZKCUF := %4E
  38        
  39        TYPE
  40          PNODE ^NODE
  41          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  42        
  43        EXTERNAL
  44          revcomp PROCEDURE (PNODE)
  45          swapsons PROCEDURE (PNODE)
  46          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  47          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  48          nodefirst PROCEDURE (PNODE) RETURNS (BYTE)
  49          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  50          setfirst PROCEDURE (PNODE BYTE)
  51        
  52        INTERNAL
  53          sccsid ARRAY [* BYTE] := '@[$]Order.p%T1.1 11/05/81 12:16:01 - 87wega3.2c.%00'
  54        
  55        GLOBAL
  56          revcmp2 ARRAY [* BYTE] := '$&%%(%Q)+*-,'  ! the comparison with its sides exchanged !
  57        
  58        GLOBAL
  59        
  60          ! cost: 0 constant, 1 variable, 2 operator, 3 call; the dearer side first. !
  61          order PROCEDURE (p PNODE) RETURNS (cost BYTE)
  62          LOCAL
  63            k BYTE
  64            q PNODE
  65            c1 BYTE
  66            c2 BYTE
  67            swapped BYTE
  68          ENTRY
  69   1        IF nodeop(p)
  70            CASE ZLDC ZLDA THEN
  71   2          cost := 0
  72            CASE ZLD THEN
  73   3          cost := 1
  74            CASE ZUOP ZINC ZCNV ZSHIFT ZSJP ZKCUF THEN
  75   4          cost := order(son(p, 0))
  76   5          IF cost <> 3 THEN cost := 2 FI
  77            CASE ZBIN THEN
  78   7          c1 := order(son(p, 0))
  79   8          c2 := order(son(p, 1))
  80   9          IF c2 = 3 ORIF c1 < c2 THEN
  81  10            swapped := 1
  82  11            cost := c2
  83  12            c2 := c1
  84  13            c1 := cost
  85  14            swapsons(p)
  86              ELSE
  87  15            swapped := 0
  88  16            cost := c1
  89              FI
  90  17          IF cost <> 3 THEN cost := 2 FI
  91  19          IF nodesub(p)
  92              CASE ZSUB ZDIV ZMOD ZDISP THEN
  93  20            IF swapped = 1 THEN
  94  21              setfirst(p, 0)
  95                ELSE
  96  22              setfirst(p, 1)
  97                FI
  98              ELSE
  99  23            IF c2 = 3 THEN
 100  24              setfirst(p, 0)
 101                ELSE
 102  25              setfirst(p, 1)
 103                FI
 104              FI
 105            CASE ZCJP THEN
 106  26          c1 := order(son(p, 0))
 107  27          c2 := order(son(p, 1))
 108  28          IF c1 < c2 THEN
 109  29            cost := c2
 110  30            c2 := c1
 111  31            c1 := cost
 112  32            swapsons(p)
 113  33            revcomp(p)
 114              ELSE
 115  34            cost := c1
 116              FI
 117  35          IF c2 = 3 THEN
 118  36            setfirst(p, 0)
 119  37            revcomp(p)
 120              ELSE
 121  38            setfirst(p, 1)
 122              FI
 123  39          cost := %FF
 124            CASE ZLDI ZLDM THEN
 125  40          cost := order(son(p, 0))
 126  41          IF cost
 127              CASE 0 THEN
 128  42            cost := 1
 129              CASE 1 THEN
 130  43            cost := 2
 131              FI
 132            CASE ZSTI ZIAS THEN
 133  44          c1 := order(son(p, 0))
 134  45          c2 := order(son(p, 1))
 135  46          IF c1 < c2 THEN
 136  47            swapsons(p)
 137  48            IF nodefirst(p)
 138                CASE 1 THEN
 139  49              setfirst(p, 0)
 140                CASE 0 %FF THEN
 141  50              setfirst(p, 1)
 142                FI
 143              ELSE
 144  51            IF nodefirst(p) = %FF THEN setfirst(p, 0) FI
 145              FI
 146  53          cost := 3
 147            CASE ZCALL ZRTNTYP THEN
 148  54          k := 0
 149              DO
 150  55            q := son(p, k)
 151  56            IF q = NIL THEN EXIT FI
 152  57            cost := order(q)
 153  58            k += 1
 154              OD
 155  59          cost := 3
 156            CASE ZJMP ZMST ZENT ZRET ZNOP ZLABEL ZCASE THEN
 157  60          cost := %FF
 158            CASE ZJMV ZJM THEN
 159  61          c1 := order(son(p, 0))
 160  62          c2 := order(son(p, 1))
 161  63          IF c1 < c2 THEN swapsons(p) FI
 162  65          cost := %FF
 163            CASE ZMOV THEN
 164  66          c1 := order(son(p, 0))
 165  67          c2 := order(son(p, 1))
 166  68          IF c1 < c2 THEN
 167  69            swapsons(p)
 168  70            setfirst(p, 1)
 169              ELSE
 170  71            setfirst(p, 0)
 171              FI
 172  72          cost := %FF
 173            CASE ZSTM THEN
 174  73          c1 := order(son(p, 0))
 175  74          c2 := order(son(p, 1))
 176  75          IF c1 < c2 THEN
 177  76            swapsons(p)
 178  77            setfirst(p, 1)
 179              ELSE
 180  78            setfirst(p, 0)
 181              FI
 182  79          cost := %FF
 183            FI
 184  80      END order
 185        
 186        END order
