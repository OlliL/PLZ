plzsys 0.00                              
   1        ! Mimic.p: /usr/lib/plzcg2 0x88c0..0x8e68 (PLZ/SYS), its data 0x8572..0x86aa: the stack of the Z code machine, from
   2          which the trees grow !
   3        
   4        mimic MODULE
   5        
   6        CONSTANT
   7          IADD := 0
   8          SNONE := 0
   9          WREG := 0
  10          SBYTE := 1
  11          WSRC := 2
  12          SWORD := 3
  13          WDEST := 3
  14          SLONG := 7
  15          IDEC := 8
  16          IINC := %0B
  17          ILD := %0E
  18          ZIAS := %0E
  19          SMULT := %10
  20          IST := %20
  21          ISUB := %23
  22        
  23        TYPE
  24          PDESC ^DESC
  25          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  26          PSPEC ^SPEC
  27          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  28          PNODE ^NODE
  29          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  30          STK RECORD [p PNODE kind BYTE len WORD]
  31          SB RECORD [nsons BYTE act BYTE]
  32        
  33        EXTERNAL
  34          fatal PROCEDURE (BYTE)
  35          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  36          usedesc PROCEDURE (PDESC)
  37          regdesc PROCEDURE (PSPEC) RETURNS (PDESC)
  38          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  39          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  40          freedesc PROCEDURE (PDESC)
  41          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  42          setorder PROCEDURE (PNODE)
  43          isstep PROCEDURE (PDESC) RETURNS (BYTE)
  44          addmem PROCEDURE (BYTE PDESC PDESC) RETURNS (BYTE)
  45          order4 PROCEDURE (PNODE PDESC PSPEC PDESC PSPEC) RETURNS (PDESC PSPEC PDESC PSPEC)
  46          orderspec PROCEDURE (PNODE PSPEC PSPEC) RETURNS (PSPEC PSPEC)
  47          pushregs PROCEDURE
  48          popregs PROCEDURE
  49          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  50          freespec PROCEDURE (PSPEC)
  51          addson PROCEDURE (PNODE PNODE)
  52          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  53          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  54          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  55          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  56          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  57          adrsize BYTE
  58        
  59        INTERNAL
  60          sccsid ARRAY [* BYTE] := '@[$]Mimic.p%T1.1 11/05/81 12:13:58 - 87wega3.2c.%00'
  61          opstack ARRAY [21 STK]  ! the trees not used yet: 1 value, 2 with len words behind it, 3 start of a call !
  62          nopstack WORD
  63          ! by the operator: the sons it takes (%FF: up to the start of the call), what it puts on the stack !
  64          arity ARRAY [36 SB] := [[0 1] [0 1] [1 ...] [1 ...] [2 1] [1 4] [2 4] [2 4] [3 4] [0 1] [2 1] [0 ...] [0 ...] [0
  65              ...] [2 0] [2 1] [1 ...] [1 ...] [1 ...] [2 0] [0 ...] [1 0] [%FF 2] [0 3] [0 ...] [0 ...] [0 5] [1 ...] [0
  66              ...] [0 ...] [1 ...] [2 0] [2 0] [2 0] [1 ...] [2 4]]
  67        
  68        INTERNAL
  69        
  70          addto PROCEDURE (op BYTE, o1 PDESC, o2 PDESC)
  71          LOCAL
  72            o PDESC
  73            s1 PSPEC
  74            size BYTE
  75            inst BYTE
  76          ENTRY
  77   1        size := dsize(o2)
  78   2        s1 := newspec(WREG, size, SNONE, 0, 0)
  79   3        pushregs
  80   4        usedesc(o2)
  81   5        usedesc(o1)
  82   6        o := regdesc(s1)
  83   7        popregs
  84   8        gen2(ILD, size, o, o1)
  85   9        IF op = ZIAS THEN
  86  10          inst := IADD
  87            ELSE
  88  11          inst := ISUB
  89            FI
  90  12        gen2(inst, size, o, o2)
  91  13        gen2(IST, size, o1, o)
  92  14        freedesc(o)
  93  15        freespec(s1)
  94  16      END addto
  95        
  96        GLOBAL
  97        
  98          addassign PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
  99          LOCAL
 100            s1 PSPEC
 101            s2 PSPEC
 102            o2 PDESC
 103            inst BYTE
 104          ENTRY
 105   1        setorder(p)
 106   2        s1 := newspec(WDEST, adrsize, SNONE, 0, 0)
 107   3        s2 := newspec(WSRC, nodesize(p), SNONE, 0, 0)
 108   4        s1, s2 := orderspec(p, s1, s2)
 109   5        pushregs
 110   6        r := eval(son(p, 0), s1)
 111   7        popregs
 112   8        pushregs
 113   9        usedesc(r)
 114  10        o2 := eval(son(p, 1), s2)
 115  11        popregs
 116  12        r, s1, o2, s2 := order4(p, r, s1, o2, s2)
 117  13        pushregs
 118  14        usedesc(o2)
 119  15        r := coerce(r, s1)
 120  16        popregs
 121  17        pushregs
 122  18        usedesc(r)
 123  19        o2 := coerce(o2, s2)
 124  20        popregs
 125  21        IF isstep(o2) = 1 THEN
 126  22          IF nodesub(p) = ZIAS THEN
 127  23            inst := IINC
 128              ELSE
 129  24            inst := IDEC
 130              FI
 131  25          gen2(inst, dsize(o2), r, o2)
 132            ELSE
 133  26          IF addmem(nodesub(p), r, o2) <> 1 THEN addto(nodesub(p), r, o2) FI
 134            FI
 135  28        freespec(s1)
 136  29        freespec(s2)
 137  30        freedesc(o2)
 138  31        freedesc(r)
 139  32        r := NIL
 140  33      END addassign
 141        
 142        INTERNAL
 143        
 144          popops PROCEDURE (p PNODE, n WORD) RETURNS (len WORD)
 145          ENTRY
 146            DO
 147   1          IF n = 0 THEN EXIT FI
 148   2          IF nopstack = 0 THEN fatal(26) FI
 149   4          addson(p, opstack[nopstack].p)
 150   5          IF opstack[nopstack].kind
 151              CASE 2 THEN
 152   6            len := opstack[nopstack].len
 153              CASE 3 THEN
 154   7            fatal(27)
 155              ELSE
 156   8            len := 0
 157              FI
 158   9          nopstack -= 1
 159  10          n -= 1
 160            OD
 161  11      END popops
 162        
 163          popcall PROCEDURE (p PNODE) RETURNS (len WORD)
 164          LOCAL
 165            k WORD
 166          ENTRY
 167            DO
 168   1          IF nopstack = 0 THEN
 169   2            len := 0
 170   3            EXIT
 171              FI
 172   4          k := nopstack
 173   5          nopstack -= 1
 174   6          addson(p, opstack[k].p)
 175   7          IF opstack[k].kind
 176              CASE 3 THEN
 177   8            len := opstack[k].len
 178   9            EXIT
 179              FI
 180            OD
 181  10      END popcall
 182        
 183          pushop PROCEDURE (p PNODE, kind BYTE, len WORD)
 184          ENTRY
 185   1        nopstack += 1
 186   2        IF nopstack > %14 THEN fatal(25) FI
 187   4        opstack[nopstack].kind := kind
 188   5        opstack[nopstack].p := p
 189   6        IF kind
 190            CASE 2 3 THEN
 191   7          opstack[nopstack].len := len
 192            FI
 193   8      END pushop
 194        
 195        GLOBAL
 196        
 197          isempty PROCEDURE RETURNS (yes BYTE)
 198          ENTRY
 199   1        IF nopstack = 0 THEN
 200   2          yes := 1
 201            ELSE
 202   3          yes := 0
 203            FI
 204   4      END isempty
 205        
 206          clearops PROCEDURE
 207          ENTRY
 208   1        nopstack := 0
 209   2      END clearops
 210        
 211          pushval PROCEDURE (p PNODE)
 212          ENTRY
 213   1        pushop(p, 1, 0)
 214   2      END pushval
 215        
 216          ! The sons of p from the stack, p onto it. !
 217          link PROCEDURE (p PNODE)
 218          LOCAL
 219            len WORD
 220            n WORD
 221            l WORD
 222          ENTRY
 223   1        n := WORD arity[nodeop(p)].nsons
 224   2        IF n = %FF THEN
 225   3          len := popcall(p)
 226            ELSE
 227   4          len := popops(p, n)
 228            FI
 229   5        IF arity[nodeop(p)].act
 230            CASE 1 THEN
 231   6          pushop(p, 1, 0)
 232            CASE 5 THEN
 233            CASE 0 THEN
 234   7          IF isempty = 0 THEN fatal(28) FI
 235            CASE 3 THEN
 236   9          pushop(p, 3, nodeval(p))
 237            CASE 4 THEN
 238  10          IF nodesize(p)
 239              CASE SBYTE THEN
 240  11            l := 2
 241              CASE SWORD THEN
 242  12            l := 2
 243              CASE SLONG THEN
 244  13            l := 4
 245              CASE SMULT THEN
 246  14            l := (nodeval(p) + 1) AND %FFFE
 247              FI
 248  15          IF len > l THEN pushop(p, 2, len - l) FI
 249            CASE 2 THEN
 250  17          IF len > 0 THEN pushop(p, 2, len) FI
 251            FI
 252  19      END link
 253        
 254        END mimic
