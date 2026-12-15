plzsys 0.00                              
   1        ! Optim.p: /usr/lib/plzcg2 0xcf7a..0xd43c (PLZ/SYS), its data 0x99de..0x9a2a: multiplication and division by powers of
   2          2 !
   3        
   4        optim MODULE
   5        
   6        CONSTANT
   7          ZBIN := %0F
   8          ZMUL := %32
   9          ZDIV := %33
  10          ZMOD := %34
  11        
  12        TYPE
  13          PNODE ^NODE
  14          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  15        
  16        EXTERNAL
  17          clearops PROCEDURE
  18          pushval PROCEDURE (PNODE)
  19          isconst PROCEDURE (PNODE) RETURNS (BYTE)
  20          iszero PROCEDURE (PNODE) RETURNS (BYTE)
  21          isone PROCEDURE (PNODE) RETURNS (BYTE)
  22          newnode PROCEDURE (BYTE WORD WORD) RETURNS (PNODE)
  23          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  24          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  25          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  26          nodesign PROCEDURE (PNODE) RETURNS (BYTE)
  27          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  28          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  29          setsub PROCEDURE (PNODE BYTE)
  30          setnsize PROCEDURE (PNODE BYTE)
  31          setnval PROCEDURE (PNODE WORD)
  32          setson PROCEDURE (PNODE BYTE PNODE)
  33          revcmp2 ARRAY [10 BYTE]
  34        
  35        INTERNAL
  36          sccsid ARRAY [* BYTE] := '@[$]Optim.p%T1.1 11/05/81 12:15:46 - 87wega3.2c.%00'
  37        
  38        GLOBAL
  39          revcmp1 ARRAY [* BYTE] := '$&%%(%Q)+*-,'
  40        
  41        INTERNAL
  42        
  43          istwo PROCEDURE (p PNODE) RETURNS (yes BYTE)
  44          ENTRY
  45   1        IF isconst(p) = 1 ANDIF nodeval(p) = 2 THEN
  46   2          yes := 1
  47            ELSE
  48   3          yes := 0
  49            FI
  50   4      END istwo
  51        
  52          ispower PROCEDURE (p PNODE) RETURNS (yes BYTE, n BYTE)
  53          LOCAL
  54            v WORD
  55          ENTRY
  56   1        yes := 0
  57   2        IF isconst(p) <> 0 ANDIF nodeval(p) >= 2 THEN
  58   3          v := nodeval(p)
  59   4          n := 0
  60              DO
  61   5            IF v AND 1 <> 0 THEN
  62   6              IF v / 2 <> 0 THEN EXIT FI
  63   7              yes := 1
  64   8              EXIT
  65                FI
  66   9            n += 1
  67  10            v := v / 2
  68              OD
  69            FI
  70  11      END ispower
  71        
  72          power PROCEDURE (n BYTE) RETURNS (r WORD)
  73          ENTRY
  74   1        r := 1
  75            DO
  76   2          IF n = 0 THEN EXIT FI
  77   3          r += r
  78   4          n -= 1
  79            OD
  80   5      END power
  81        
  82          optmul PROCEDURE (p PNODE) RETURNS (r PNODE)
  83          LOCAL
  84            q PNODE
  85            yes BYTE
  86            n BYTE
  87            k BYTE
  88          ENTRY
  89   1        q := son(p, 1)
  90   2        IF iszero(q) = 1 THEN
  91   3          r := q
  92            ELSE
  93   4          IF isone(q) = 1 THEN
  94   5            r := son(p, 0)
  95              ELSE
  96   6            yes, n := ispower(q)
  97   7            IF yes = 1 THEN
  98   8              pushval(son(p, 0))
  99   9              IF nodesign(p) = 1 THEN
 100  10                k := %99
 101                  ELSE
 102  11                k := %9B
 103                  FI
 104  12              r := newnode(k, WORD n, 0)
 105  13              clearops
 106  14              setnsize(r, nodesize(p))
 107                ELSE
 108  15              r := p
 109                FI
 110              FI
 111            FI
 112  16      END optmul
 113        
 114          optdiv PROCEDURE (p PNODE) RETURNS (r PNODE)
 115          LOCAL
 116            q PNODE
 117            yes BYTE
 118            n BYTE
 119            k BYTE
 120          ENTRY
 121   1        q := son(p, 1)
 122   2        IF isone(q) = 1 THEN
 123   3          r := son(p, 0)
 124            ELSE
 125   4          yes, n := ispower(q)
 126   5          IF yes = 1 THEN
 127   6            pushval(son(p, 0))
 128   7            IF nodesign(p) = 1 THEN
 129   8              k := %9A
 130                ELSE
 131   9              k := %9C
 132                FI
 133  10            r := newnode(k, WORD n, 0)
 134  11            clearops
 135  12            setnsize(r, nodesize(p))
 136              ELSE
 137  13            r := p
 138              FI
 139            FI
 140  14      END optdiv
 141        
 142          optmod PROCEDURE (p PNODE) RETURNS (r PNODE)
 143          LOCAL
 144            q PNODE
 145            yes BYTE
 146            n BYTE
 147          ENTRY
 148   1        q := son(p, 1)
 149   2        yes, n := ispower(q)
 150   3        IF yes = 1 THEN
 151   4          pushval(son(p, 0))
 152   5          pushval(son(p, 1))
 153   6          setnval(son(p, 1), power(n) - 1)
 154   7          r := newnode(%6C, 0, 0)
 155   8          clearops
 156   9          setnsize(r, nodesize(p))
 157            ELSE
 158  10          r := p
 159            FI
 160  11      END optmod
 161        
 162        GLOBAL
 163        
 164          optimize PROCEDURE (p PNODE) RETURNS (r PNODE)
 165          LOCAL
 166            k BYTE
 167          ENTRY
 168   1        k := 0
 169            DO
 170   2          IF son(p, k) = NIL THEN EXIT FI
 171   3          setson(p, k, optimize(son(p, k)))
 172   4          k += 1
 173            OD
 174   5        r := p
 175   6        IF nodeop(p)
 176            CASE ZBIN THEN
 177   7          IF nodesub(p)
 178              CASE ZMUL THEN
 179   8            r := optmul(p)
 180              CASE ZDIV THEN
 181   9            r := optdiv(p)
 182              CASE ZMOD THEN
 183  10            IF nodesign(p) = 0 THEN r := optmod(p) FI
 184              ELSE
 185              FI
 186            FI
 187  12      END optimize
 188        
 189          revcomp PROCEDURE (p PNODE)
 190          LOCAL
 191            op BYTE
 192          ENTRY
 193   1        op := nodesub(p)
 194   2        op := revcmp2[op - %24]
 195   3        setsub(p, op)
 196   4      END revcomp
 197        
 198          swapsons PROCEDURE (p PNODE)
 199          LOCAL
 200            q PNODE
 201          ENTRY
 202   1        q := son(p, 0)
 203   2        setson(p, 0, son(p, 1))
 204   3        setson(p, 1, q)
 205   4      END swapsons
 206        
 207        END optim
