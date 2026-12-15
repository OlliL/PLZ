plzsys 0.00                              
   1        ! Desc.p: /usr/lib/plzcg2 0x5ab0..0x620e (PLZ/SYS), its data 0x67c2..0x69f6: the descriptor of an operand: mode
   2          (M...), size, base and index register, address (tag, off) and constant (atag, val); mem 1: the value is in the
   3          memory there, 0: the address itself is the value !
   4        
   5        desc MODULE
   6        
   7        CONSTANT
   8          TNONE := 0
   9          MIMM := 1
  10          TABS := 1
  11          MREG := 2
  12          MIR := 3
  13          MDA := 4
  14          MX := 5
  15          TLAB := 5
  16          MBA := 6
  17          MBX := 7
  18          MSTK := 8
  19          MLAB := 9
  20          MCC := %0C
  21        
  22        TYPE
  23          PDESC ^DESC
  24          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  25        
  26        EXTERNAL
  27          fatal PROCEDURE (BYTE)
  28        
  29        INTERNAL
  30          sccsid ARRAY [* BYTE] := '@[$]Desc.p%T1.1 11/05/81 12:09:22 - 87wega3.2c.%00'
  31          descs ARRAY [25 DESC]  ! the descriptors; the list of the free ones starts in element 0 !
  32        
  33        INTERNAL
  34        
  35          ! next is %FFFF in a descriptor that is in use. !
  36          dcheck PROCEDURE (o PDESC)
  37          ENTRY
  38   1        IF o^.next <> %FFFF ANDIF o^.next <> 0 THEN fatal(71) FI
  39   3      END dcheck
  40        
  41        GLOBAL
  42        
  43          dmode PROCEDURE (o PDESC) RETURNS (r BYTE)
  44          ENTRY
  45   1        dcheck(o)
  46   2        r := o^.mode
  47   3      END dmode
  48        
  49          dsize PROCEDURE (o PDESC) RETURNS (r BYTE)
  50          ENTRY
  51   1        dcheck(o)
  52   2        r := o^.size
  53   3      END dsize
  54        
  55          dmem PROCEDURE (o PDESC) RETURNS (r BYTE)
  56          ENTRY
  57   1        dcheck(o)
  58   2        r := o^.mem
  59   3      END dmem
  60        
  61          dtag PROCEDURE (o PDESC) RETURNS (r BYTE)
  62          ENTRY
  63   1        dcheck(o)
  64   2        r := o^.tag
  65   3      END dtag
  66        
  67          doff PROCEDURE (o PDESC) RETURNS (r WORD)
  68          ENTRY
  69   1        dcheck(o)
  70   2        IF o^.tag <> TNONE THEN
  71   3          r := o^.off
  72            ELSE
  73   4          r := 0
  74            FI
  75   5      END doff
  76        
  77          dbase PROCEDURE (o PDESC) RETURNS (r WORD)
  78          ENTRY
  79   1        dcheck(o)
  80   2        IF o^.mode
  81            CASE MIR MBA MBX MSTK THEN
  82   3          r := o^.base
  83            ELSE
  84   4          r := 0
  85            FI
  86   5      END dbase
  87        
  88          dreg PROCEDURE (o PDESC) RETURNS (r WORD)
  89          ENTRY
  90   1        dcheck(o)
  91   2        IF o^.mode
  92            CASE MREG THEN
  93   3          r := o^.reg
  94            ELSE
  95   4          r := 0
  96            FI
  97   5      END dreg
  98        
  99          dindex PROCEDURE (o PDESC) RETURNS (r WORD)
 100          ENTRY
 101   1        dcheck(o)
 102   2        IF o^.mode
 103            CASE MX MBX THEN
 104   3          r := o^.reg
 105            ELSE
 106   4          r := 0
 107            FI
 108   5      END dindex
 109        
 110          datag PROCEDURE (o PDESC) RETURNS (r BYTE)
 111          ENTRY
 112   1        dcheck(o)
 113   2        r := o^.atag
 114   3      END datag
 115        
 116          dval PROCEDURE (o PDESC) RETURNS (r WORD)
 117          ENTRY
 118   1        dcheck(o)
 119   2        IF o^.atag
 120            CASE TABS TLAB THEN
 121   3          r := o^.val
 122            ELSE
 123   4          r := 0
 124            FI
 125   5      END dval
 126        
 127          setmode PROCEDURE (o PDESC, mode BYTE)
 128          ENTRY
 129   1        dcheck(o)
 130   2        IF mode
 131            CASE MIMM MDA MCC THEN
 132   3          o^.reg := 0
 133   4          o^.base := 0
 134            CASE MIR THEN
 135   5          o^.reg := 0
 136   6          o^.tag := TNONE
 137   7          o^.atag := TNONE
 138            CASE MX THEN
 139   8          o^.base := 0
 140            CASE MBA THEN
 141   9          o^.reg := 0
 142            CASE MBX THEN
 143            FI
 144  10        o^.mode := mode
 145  11      END setmode
 146        
 147          setsize PROCEDURE (o PDESC, size BYTE)
 148          ENTRY
 149   1        dcheck(o)
 150   2        o^.size := size
 151   3      END setsize
 152        
 153          setmem PROCEDURE (o PDESC, mem BYTE)
 154          ENTRY
 155   1        dcheck(o)
 156   2        o^.mem := mem
 157   3      END setmem
 158        
 159          settag PROCEDURE (o PDESC, tag BYTE, off WORD)
 160          ENTRY
 161   1        dcheck(o)
 162   2        o^.tag := tag
 163   3        o^.off := off
 164   4      END settag
 165        
 166          setreg PROCEDURE (o PDESC, reg WORD)
 167          ENTRY
 168   1        dcheck(o)
 169   2        o^.reg := reg
 170   3      END setreg
 171        
 172          setbase PROCEDURE (o PDESC, reg WORD)
 173          ENTRY
 174   1        dcheck(o)
 175   2        o^.base := reg
 176   3      END setbase
 177        
 178          setindex PROCEDURE (o PDESC, reg WORD)
 179          ENTRY
 180   1        dcheck(o)
 181   2        o^.reg := reg
 182   3      END setindex
 183        
 184          setatag PROCEDURE (o PDESC, tag BYTE)
 185          ENTRY
 186   1        dcheck(o)
 187   2        o^.atag := tag
 188   3      END setatag
 189        
 190          setval PROCEDURE (o PDESC, val WORD)
 191          ENTRY
 192   1        dcheck(o)
 193   2        IF o^.mode
 194            CASE MIMM MBA MDA MX MCC MBX THEN
 195   3          o^.atag := TABS
 196   4          o^.val := val
 197            CASE MIR THEN
 198   5          o^.mode := MBA
 199   6          o^.tag := TNONE
 200   7          o^.atag := TABS
 201   8          o^.val := val
 202            CASE MLAB THEN
 203   9          o^.atag := TLAB
 204  10          o^.val := val
 205            ELSE
 206  11          fatal(72)
 207            FI
 208  12      END setval
 209        
 210          addval PROCEDURE (o PDESC, val WORD)
 211          ENTRY
 212   1        dcheck(o)
 213   2        IF o^.mode
 214            CASE MIMM MBA MDA MX MBX THEN
 215            CASE MIR THEN
 216   3          o^.mode := MBA
 217   4          o^.atag := TNONE
 218   5          o^.tag := TNONE
 219            ELSE
 220   6          fatal(73)
 221            FI
 222   7        IF o^.atag <> TNONE THEN
 223   8          o^.val += val
 224            ELSE
 225   9          IF val <> 0 THEN
 226  10            o^.atag := TABS
 227  11            o^.val := val
 228              FI
 229            FI
 230  12      END addval
 231        
 232          initdesc PROCEDURE
 233          LOCAL
 234            o PDESC
 235          ENTRY
 236   1        o := #descs[0]
 237            DO
 238   2          IF o = #descs[%18] THEN
 239   3            o^.next := 0
 240   4            EXIT
 241              FI
 242   5          o^.next := WORD INC o
 243   6          o := INC o
 244            OD
 245   7      END initdesc
 246        
 247          newdesc PROCEDURE (mode BYTE, size BYTE) RETURNS (r PDESC)
 248          ENTRY
 249   1        r := PDESC descs[0].next
 250   2        IF r = NIL THEN fatal(70) FI
 251   4        descs[0].next := r^.next
 252   5        r^.mem := 0
 253   6        r^.mode := mode
 254   7        r^.size := size
 255   8        r^.base := 0
 256   9        r^.reg := 0
 257  10        r^.tag := TNONE
 258  11        r^.atag := TNONE
 259  12        r^.next := %FFFF
 260  13      END newdesc
 261        
 262          freedesc PROCEDURE (o PDESC)
 263          ENTRY
 264   1        IF o <> NIL ANDIF o^.next = %FFFF THEN
 265   2          o^.next := descs[0].next
 266   3          descs[0].next := WORD o
 267            FI
 268   4      END freedesc
 269        
 270        END desc
