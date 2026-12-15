plzsys 0.00                              
   1        ! ReadSymCod.p: /usr/lib/plzcg3 0x7898..0x7d7a (PLZ/SYS), its data 0x7330..0x73c6: the instructions from the temporary
   2          file (written by Apply.p) !
   3        
   4        readsymcod MODULE
   5        
   6        CONSTANT
   7          MIMM := 1
   8          SBYTE := 1
   9          MREG := 2
  10          MIR := 3
  11          SWORD := 3
  12          MDA := 4
  13          MX := 5
  14          MBA := 6
  15          MBX := 7
  16          SLONG := 7
  17          IDEC := 8
  18          MLAB := 9
  19          IINC := %0B
  20          MIMMS := %0B
  21          MCC := %0C
  22          MSX := %0D
  23          ILDK := %12
  24          ILDM := %13
  25          ISTM := %22
  26        
  27        TYPE
  28          PAIR RECORD [val WORD adr WORD]
  29          PINST ^INST
  30          POPND ^OPND
  31          OPND RECORD [kind BYTE]
  32          PREGO ^REGO
  33          REGO RECORD [kind BYTE reg BYTE]
  34          PADRO ^ADRO
  35          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  36          PRXO ^RXO
  37          RXO RECORD [kind BYTE base BYTE index BYTE]
  38          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  39          PPAIR ^PAIR
  40          PTRIP ^TRIP
  41          TRIP RECORD [hi WORD lo WORD lab WORD]
  42          PBW ^BW
  43          BW RECORD [val BYTE lab WORD]
  44        
  45        EXTERNAL
  46          gettb PROCEDURE RETURNS (BYTE)
  47          gettw PROCEDURE RETURNS (WORD)
  48          fatal PROCEDURE (BYTE)
  49          newinst PROCEDURE (BYTE BYTE) RETURNS (PINST)
  50          instop PROCEDURE (PINST) RETURNS (BYTE)
  51          instsize PROCEDURE (PINST) RETURNS (BYTE)
  52          setopnd PROCEDURE (PINST BYTE POPND)
  53          regopnd PROCEDURE (BYTE) RETURNS (PREGO)
  54          newopnd PROCEDURE (BYTE) RETURNS (PREGO)
  55          opabsval PROCEDURE (PADRO) RETURNS (WORD)
  56          setkind PROCEDURE (PREGO BYTE)
  57          setopreg PROCEDURE (PREGO BYTE)
  58          setopbas PROCEDURE (PRXO BYTE)
  59          setoprel PROCEDURE (PADRO BYTE WORD)
  60          setopabs PROCEDURE (PADRO BYTE WORD)
  61          newtable PROCEDURE (BYTE WORD) RETURNS (PREGO)
  62          tableof PROCEDURE (PBW) RETURNS (PBW)
  63          linkinst PROCEDURE (PINST PINST)
  64          opnds PROCEDURE (BYTE) RETURNS (BYTE)
  65          setlens PROCEDURE (PINST)
  66          segment BYTE
  67          regsused ARRAY [256 BYTE]
  68          curproc BYTE
  69        
  70        INTERNAL
  71          sccsid ARRAY [* BYTE] := '@[$]ReadSymCod.p%T1.1 11/05/81 12:44:34 - 87wega3.2c.%00'
  72        
  73        INTERNAL
  74        
  75          readopnd PROCEDURE (op BYTE) RETURNS (o PREGO)
  76          LOCAL
  77            u1 WORD
  78            tag BYTE
  79            atag BYTE
  80            n WORD
  81            val WORD
  82            kind BYTE
  83          ENTRY
  84   1        kind := gettb
  85   2        IF kind = MREG THEN
  86   3          o := regopnd(gettb)
  87            ELSE
  88   4          o := newopnd(kind)
  89            FI
  90   5        IF kind
  91            CASE MBA MBX THEN
  92   6          setopbas(PRXO o, gettb)
  93            FI
  94   7        IF kind
  95            CASE MIR MX MBX THEN
  96   8          setopreg(o, gettb)
  97            FI
  98   9        IF kind
  99            CASE MIMM MCC MDA MX MBA MLAB THEN
 100  10          tag := gettb
 101  11          IF tag <> 0 THEN
 102  12            n := gettw
 103              ELSE
 104  13            n := 0
 105              FI
 106  14          atag := gettb
 107  15          IF atag <> 0 THEN
 108  16            val := gettw
 109              ELSE
 110  17            val := 0
 111              FI
 112  18          setoprel(PADRO o, tag, n)
 113  19          setopabs(PADRO o, atag, val)
 114            FI
 115  20        IF kind = MIMM THEN
 116  21          IF op
 117              CASE IINC IDEC ILDM ISTM THEN
 118  22            setkind(o, MIMMS)
 119              CASE ILDK THEN
 120  23            setkind(o, MIMMS)
 121              FI
 122            FI
 123  24        IF kind = MX ANDIF segment = 1 ANDIF (tag = 0 ORIF tag = 4) ANDIF n + val < %0100 THEN setkind(o, MSX) FI
 124  26      END readopnd
 125        
 126          readinst PROCEDURE (i PINST, size BYTE)
 127          LOCAL
 128            o PREGO
 129            u1 BYTE
 130            k BYTE
 131            op BYTE
 132          ENTRY
 133   1        op := instop(i)
 134   2        k := 1
 135            DO
 136   3          IF opnds(op) < k THEN EXIT FI
 137   4          o := readopnd(op)
 138   5          setopnd(i, k, POPND o)
 139   6          k += 1
 140            OD
 141   7        setlens(i)
 142   8      END readinst
 143        
 144          readtabb PROCEDURE (p PBW, n WORD)
 145          ENTRY
 146            DO
 147   1          IF n = 0 THEN EXIT FI
 148   2          p^.val := gettb
 149   3          p^.lab := gettw
 150   4          p := INC p
 151   5          n -= 1
 152            OD
 153   6      END readtabb
 154        
 155          readtabw PROCEDURE (p PPAIR, n WORD)
 156          ENTRY
 157            DO
 158   1          IF n = 0 THEN EXIT FI
 159   2          p^.val := gettw
 160   3          p^.adr := gettw
 161   4          p := INC p
 162   5          n -= 1
 163            OD
 164   6      END readtabw
 165        
 166          readtabl PROCEDURE (p PTRIP, n WORD)
 167          ENTRY
 168            DO
 169   1          IF n = 0 THEN EXIT FI
 170   2          p^.hi := gettw
 171   3          p^.lo := gettw
 172   4          p^.lab := gettw
 173   5          p := INC p
 174   6          n -= 1
 175            OD
 176   7      END readtabl
 177        
 178          readtable PROCEDURE (i PINST)
 179          LOCAL
 180            u1 WORD
 181            n WORD
 182            o PREGO
 183            t PREGO
 184          ENTRY
 185   1        o := readopnd(instop(i))
 186   2        setopnd(i, 1, POPND o)
 187   3        n := opabsval(PADRO o)
 188   4        IF instsize(i)
 189            CASE SBYTE THEN
 190   5          t := newtable(SBYTE, n)
 191   6          readtabb(tableof(PBW t), n)
 192            CASE SWORD THEN
 193   7          t := newtable(SWORD, n)
 194   8          readtabw(PPAIR tableof(PBW t), n)
 195            CASE SLONG THEN
 196   9          t := newtable(SLONG, n)
 197  10          readtabl(PTRIP tableof(PBW t), n)
 198            FI
 199  11        setopnd(i, 2, POPND t)
 200  12      END readtable
 201        
 202        GLOBAL
 203        
 204          ! The save of registers (ISTMS) is left out when no register needs it. !
 205          readproc PROCEDURE RETURNS (first PINST)
 206          LOCAL
 207            op BYTE
 208            u1 BYTE
 209            size BYTE
 210            o PREGO
 211            last PINST
 212            i PINST
 213          ENTRY
 214   1        first := NIL
 215   2        IF gettb
 216            CASE %FD THEN
 217   3          RETURN
 218            CASE %FF THEN
 219            ELSE
 220   4          fatal(141)
 221            FI
 222            DO
 223   5          op := gettb
 224   6          size := gettb
 225   7          IF curproc > %FF THEN fatal(255) FI
 226   9          IF op = %33 ANDIF regsused[curproc] = 0 THEN
 227  10            o := readopnd(op)
 228  11            o := readopnd(op)
 229  12            o := readopnd(op)
 230  13            IF gettb <> %FF THEN fatal(142) FI
 231              ELSE
 232  15            i := newinst(op, size)
 233  16            IF op = %28 THEN
 234  17              readtable(i)
 235                ELSE
 236  18              readinst(i, size)
 237                FI
 238  19            IF first = NIL THEN
 239  20              first := i
 240                ELSE
 241  21              linkinst(last, i)
 242                FI
 243  22            last := i
 244  23            IF gettb
 245                CASE %FD THEN
 246  24              fatal(143)
 247                CASE %FC THEN
 248  25              EXIT
 249                CASE %FF THEN
 250                ELSE
 251  26              fatal(142)
 252                FI
 253              FI
 254            OD
 255  27      END readproc
 256        
 257        END readsymcod
