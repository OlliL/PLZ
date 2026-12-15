plzsys 0.00                              
   1        ! InParm.p: /usr/lib/plzcg2 0xb182..0xb604 (PLZ/SYS), its data 0x8e7c..0x8ed4: the parameters of a call !
   2        
   3        inparm MODULE
   4        
   5        CONSTANT
   6          SBYTE := 1
   7          SWORD := 3
   8          SLONG := 7
   9          SQUAD := %0F
  10          SLCALL := %33
  11          SVOID := %FF
  12        
  13        TYPE
  14          PNODE ^NODE
  15          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  16          TMPL ARRAY [7 BYTE]
  17        
  18        EXTERNAL
  19          puttb PROCEDURE (BYTE)
  20          puttw PROCEDURE (WORD)
  21          initstkoff PROCEDURE
  22          takeparm PROCEDURE (WORD BYTE) RETURNS (WORD WORD)
  23          initparms PROCEDURE
  24          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  25          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  26          nodeval2 PROCEDURE (PNODE) RETURNS (WORD)
  27          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  28          nodeoff PROCEDURE (PNODE) RETURNS (WORD)
  29          nodelen PROCEDURE (PNODE) RETURNS (WORD)
  30          setnreg PROCEDURE (PNODE WORD)
  31          setnoff PROCEDURE (PNODE WORD)
  32          setndepth PROCEDURE (PNODE BYTE)
  33          setnlen PROCEDURE (PNODE WORD)
  34          segment BYTE
  35          templates ARRAY [80 TMPL]
  36        
  37        INTERNAL
  38          sccsid ARRAY [* BYTE] := '@[$]InParm.p%T1.3 04/22/82 11:30:32 - 87wega3.2c.%00'
  39        
  40        GLOBAL
  41        
  42          ! The size of an address in three templates: Z8001. !
  43          setshort PROCEDURE
  44          ENTRY
  45   1        IF segment = 1 THEN
  46   2          templates[%23][2] := 7
  47   3          templates[%24][2] := 7
  48   4          templates[%25][2] := 7
  49            FI
  50   5      END setshort
  51        
  52          ! ADD or SUB of the stack pointer. !
  53          movesp PROCEDURE (n WORD)
  54          LOCAL
  55            op BYTE
  56          ENTRY
  57   1        IF n <> 0 THEN
  58   2          IF INTEGER n > 0 THEN op := %23 FI
  59   4          IF INTEGER n < 0 THEN
  60   5            op := 0
  61   6            n := -n
  62              FI
  63   7          puttb(%FF)
  64   8          puttb(op)
  65   9          puttb(3)
  66  10          puttb(2)
  67  11          puttb(%0F)
  68  12          puttb(1)
  69  13          puttb(0)
  70  14          puttb(1)
  71  15          puttw(n)
  72            FI
  73  16      END movesp
  74        
  75          resreg PROCEDURE (size WORD) RETURNS (reg WORD, len WORD)
  76          ENTRY
  77   1        IF size
  78            CASE 1 THEN
  79   2          reg := 9
  80   3          len := 0
  81            CASE 2 THEN
  82   4          reg := %0A
  83   5          len := 0
  84            CASE 4 THEN
  85   6          reg := %0C
  86   7          len := 0
  87            CASE 8 THEN
  88   8          reg := %0108
  89   9          len := 0
  90            ELSE
  91  10          reg := %FFFF
  92  11          len := size
  93  12          len += len AND 1
  94            FI
  95  13      END resreg
  96        
  97          height PROCEDURE (p PNODE) RETURNS (r BYTE)
  98          LOCAL
  99            h BYTE
 100            h2 BYTE
 101            k BYTE
 102            q PNODE
 103          ENTRY
 104   1        h := 0
 105   2        k := 0
 106            DO
 107   3          q := son(p, k)
 108   4          IF q = NIL THEN EXIT FI
 109   5          h2 := height(q)
 110   6          IF h2 > h THEN h := h2 FI
 111   8          k += 1
 112            OD
 113   9        r := h + 1
 114  10      END height
 115        
 116        INTERNAL
 117        
 118          placeparm PROCEDURE (p PNODE, k BYTE)
 119          LOCAL
 120            reg WORD
 121            off WORD
 122            d BYTE
 123            size WORD
 124            q PNODE
 125          ENTRY
 126   1        IF k = 0 THEN
 127   2          initparms
 128   3          initstkoff
 129            FI
 130   4        IF nodesize(p) = SVOID THEN
 131   5          setnreg(p, %FFFF)
 132   6          setnoff(p, %FFFF)
 133   7          setndepth(p, 0)
 134   8          setnlen(p, 0)
 135            ELSE
 136   9          IF nodesize(p)
 137              CASE SBYTE THEN
 138  10            size := 1
 139              CASE SWORD THEN
 140  11            size := 2
 141              CASE SLONG THEN
 142  12            size := 4
 143              CASE SLCALL THEN
 144  13            size := 4
 145              CASE SQUAD THEN
 146  14            size := 8
 147              ELSE
 148  15            size := nodeval(p)
 149              FI
 150  16          q := son(p, 0)
 151  17          IF q <> NIL ANDIF nodesize(q) = SVOID THEN size := nodeval2(q) FI
 152  19          reg, off := takeparm(size, 0)
 153  20          setnreg(p, reg)
 154  21          setnoff(p, off)
 155  22          setnlen(p, size)
 156  23          d := height(p)
 157  24          setndepth(p, d)
 158            FI
 159  25      END placeparm
 160        
 161          ! By the height of their trees: the deepest first. !
 162          sortparms PROCEDURE (p PNODE)
 163          LOCAL
 164            k BYTE
 165            j BYTE
 166            n BYTE
 167            q PNODE
 168            q1 PNODE
 169          ENTRY
 170   1        q1 := son(p, 0)
 171   2        IF nodesize(q1) = SVOID THEN
 172   3          n := p^.nsons - 1
 173            ELSE
 174   4          n := p^.nsons
 175            FI
 176   5        k := 1
 177            DO
 178   6          IF k >= n THEN EXIT FI
 179   7          j := k
 180              DO
 181   8            IF j = 0 ORIF p^.sons[j]^.depth >= p^.sons[j - 1]^.depth THEN EXIT FI
 182   9            q := p^.sons[j]
 183  10            p^.sons[j] := p^.sons[j - 1]
 184  11            p^.sons[j - 1] := q
 185  12            j -= 1
 186              OD
 187  13          k += 1
 188            OD
 189  14      END sortparms
 190        
 191        GLOBAL
 192        
 193          placeparms PROCEDURE (p PNODE) RETURNS (len WORD)
 194          LOCAL
 195            k BYTE
 196            q PNODE
 197            off WORD
 198            size WORD
 199          ENTRY
 200   1        k := 0
 201   2        off := %FFFF
 202            DO
 203   3          q := son(p, k)
 204   4          IF q = NIL THEN EXIT FI
 205   5          placeparm(q, k)
 206   6          off := nodeoff(q)
 207   7          size := nodelen(q)
 208   8          k += 1
 209            OD
 210   9        sortparms(p)
 211  10        IF off = %FFFF THEN
 212  11          len := 0
 213            ELSE
 214  12          len := off + size
 215  13          len += len AND 1
 216            FI
 217  14      END placeparms
 218        
 219        END inparm
