plzsys 0.00                              
   1        ! P.GENP4.p: /usr/bin/plzsys 0x313c..0x37e0 (PLZ/SYS), its data 0x043c..0x0494: changes of finished code: a label
   2          right behind the jump to it, additions to a variable, the store of 0 !
   3        
   4        genp4 MODULE
   5        
   6        CONSTANT
   7          ADDTO := %22
   8          SUBFROM := %23
   9          QINC := %69
  10          QLDAWE := %6F
  11          QLDAWL := %71
  12          QLDC := %7F
  13          QADDMW := %94
  14          QSUBMW := %96
  15        
  16        TYPE
  17          PB ^BYTE
  18          PW ^WORD
  19          POBJ ^OBJ
  20          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  21        
  22        EXTERNAL
  23          putzn PROCEDURE (WORD)
  24          store_opc PROCEDURE (BYTE WORD)
  25          store_ext PROCEDURE (BYTE BYTE BYTE WORD)
  26          backup PROCEDURE
  27          store PROCEDURE (BYTE)
  28          storestruct PROCEDURE (WORD)
  29          chainnext PROCEDURE (WORD) RETURNS (WORD WORD)
  30          codeoff PROCEDURE (PB) RETURNS (WORD)
  31          jumpback PROCEDURE (BYTE BYTE WORD WORD)
  32          joinchain PROCEDURE (WORD WORD) RETURNS (WORD)
  33          jumpfwd PROCEDURE (BYTE BYTE PW WORD)
  34          negjump PROCEDURE (WORD)
  35          label PROCEDURE (WORD)
  36          putconst PROCEDURE (WORD WORD POBJ)
  37          addr PROCEDURE (BYTE WORD)
  38          errorp PROCEDURE (BYTE)
  39          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  40          subptr PROCEDURE (PB PB) RETURNS (WORD)
  41          trace PROCEDURE (BYTE)
  42          opc1 BYTE
  43          opc2 BYTE
  44          opc3 BYTE
  45          rand1 WORD
  46          rand2 WORD
  47          rand3 WORD
  48          ptr1 PB
  49          ptr2 PB
  50          pc WORD
  51          prev_jp BYTE
  52          pjqp PW
  53          codebuf ARRAY [1000 BYTE]
  54          tbyte POBJ
  55          tword POBJ
  56          tlong POBJ
  57        
  58        INTERNAL
  59          sccsid ARRAY [* BYTE] := '@[$]P.GENP4.p%T1.1 11/05/81 10:25:19 - 87wega3.2c.%00'
  60        
  61        GLOBAL
  62        
  63          ! The place of the jumps of a chain is here; a jump that leads only to the next code is taken out, a conditional
  64            jump over a jump is turned around. !
  65          setlabel PROCEDURE (chain WORD)
  66          LOCAL
  67            size BYTE
  68            off WORD
  69            op BYTE
  70            adr WORD
  71            pos WORD
  72            atpjqp BYTE
  73            n WORD
  74            u1 WORD
  75          ENTRY
  76   1        trace(%DD)
  77   2        IF pjqp^ = chain THEN
  78   3          atpjqp := 1
  79            ELSE
  80   4          atpjqp := 0
  81            FI
  82   5        IF opc1 = %37 ANDIF rand1 <> 0 ANDIF prev_jp = 0 THEN
  83   6          chain := joinchain(chain, rand1)
  84   7          backup
  85            FI
  86   8        off := codeoff(ptr1)
  87   9        IF off = chain ANDIF codebuf[off] AND %F8 = %F8 THEN
  88  10          chain, pos := chainnext(off)
  89  11          prev_jp := 0
  90  12          opc1 := %B5
  91  13          backup
  92  14          pjqp := NIL
  93            ELSE
  94  15          off := codeoff(ptr2)
  95  16          IF ptr2^ = %3E THEN
  96  17            IF codebuf[off] < %A8 THEN
  97  18              size := 0
  98  19              n := WORD codebuf[off + 2]
  99  20              IF n > %80 THEN n := (n - %80) * %0100 + WORD codebuf[off + 3] FI
 100                ELSE
 101  22              size := 4
 102                FI
 103              ELSE
 104  23            size := 2
 105              FI
 106  24          IF prev_jp = 1 ANDIF off = chain THEN
 107  25            chain, pos := chainnext(chain)
 108  26            op := codebuf[off] AND %F8
 109  27            prev_jp := 0
 110  28            opc1 := %B5
 111  29            IF rand1 = 0 THEN
 112  30              off := codeoff(ptr1)
 113  31              IF pjqp^ = off THEN
 114  32                pjqp^, pos := chainnext(off)
 115  33                backup
 116  34                backup
 117  35                jumpfwd(op, size, pjqp, n)
 118                  ELSE
 119  36                errorp(248)
 120                  FI
 121                ELSE
 122  37              adr := rand1 + pc
 123  38              backup
 124  39              backup
 125  40              jumpback(op, size, adr, n)
 126                FI
 127  41            IF op = %F8 THEN
 128  42              IF pjqp <> NIL THEN
 129  43                pjqp^, pos := chainnext(subptr(ptr1, #codebuf[0]))
 130                  FI
 131  44              backup
 132                ELSE
 133  45              negjump(codeoff(ptr1))
 134                FI
 135              FI
 136            FI
 137  46        IF atpjqp = 1 THEN pjqp := NIL FI
 138  48        IF chain <> 0 THEN label(chain) FI
 139  50      END setlabel
 140        
 141        INTERNAL
 142        
 143          ! The code of +1, -1 or 0 to a variable. !
 144          incvar PROCEDURE (dir BYTE, kind BYTE, size BYTE, adr WORD)
 145          ENTRY
 146   1        IF dir
 147            CASE 0 THEN
 148   2          RETURN
 149            CASE %FF THEN
 150   3          store_opc(kind + %5C + kind + size, adr)
 151            CASE 1 THEN
 152   4          store_opc(kind + %62 + kind + size, adr)
 153            FI
 154   5        putzn(adr)
 155   6      END incvar
 156        
 157          ! v += 1, v -= 1 as one code. !
 158          isincdec PROCEDURE (dir BYTE, size BYTE) RETURNS (r BYTE)
 159          LOCAL
 160            kind BYTE
 161            adr WORD
 162          ENTRY
 163   1        IF size = 4 THEN
 164   2          r := 0
 165            ELSE
 166   3          IF opc2 = QLDC ANDIF (INTEGER (WORD (-1)) <= INTEGER rand2 ANDIF INTEGER rand2 <= 1 ORIF size = 1 ANDIF
 167                  ABS (SHORT_INTEGER rand2) <= 1) ANDIF opc1 >= QLDAWE ANDIF opc1 <= QLDAWL ANDIF rand1 <= %7FFF THEN
 168   4            r := 1
 169   5            adr := rand1
 170   6            kind := opc1 - %6F
 171   7            IF rand2 = 0 THEN
 172   8              dir := 0
 173                ELSE
 174   9              IF SHORT_INTEGER rand2 < 0 THEN dir := -dir FI
 175                FI
 176  11            backup
 177  12            backup
 178  13            incvar(dir, kind, size, adr)
 179              ELSE
 180  14            r := 0
 181              FI
 182            FI
 183  15      END isincdec
 184        
 185          ! v := 0 as one code. !
 186          isclear PROCEDURE (size BYTE) RETURNS (r BYTE)
 187          LOCAL
 188            adr WORD
 189            kind BYTE
 190          ENTRY
 191   1        IF size = 4 THEN
 192   2          r := 0
 193            ELSE
 194   3          IF rand2 = 0 ANDIF opc2 = QLDC ANDIF opc1 >= QLDAWE ANDIF opc1 <= QLDAWL ANDIF rand1 <= %7FFF THEN
 195   4            r := 1
 196   5            adr := rand1
 197   6            kind := opc1 - %6F
 198   7            backup
 199   8            backup
 200   9            store_opc(kind + %56 + kind + size, adr)
 201  10            putzn(adr)
 202              ELSE
 203  11            r := 0
 204              FI
 205            FI
 206  12      END isclear
 207        
 208          ! v := v + constant as an addition to the variable. !
 209          isinplace PROCEDURE (size BYTE) RETURNS (r BYTE)
 210          LOCAL
 211            adr WORD
 212            n INTEGER
 213            t POBJ
 214            kind BYTE
 215          ENTRY
 216   1        IF rand1 = rand3 ANDIF opc2 = QINC ANDIF opc1 >= QLDAWE ANDIF opc1 <= QLDAWL ANDIF size <> 4 ANDIF
 217                (opc1 - %6F = (opc3 - %78) / 2 ORIF opc1 - %6F = opc3 - %47) THEN
 218   2          r := 1
 219   3          n := INTEGER rand2
 220   4          adr := rand1
 221   5          kind := opc1 - %6F
 222   6          backup
 223   7          backup
 224   8          backup
 225   9          IF size = 4 THEN
 226  10            t := tlong
 227              ELSE
 228  11            IF size = 2 THEN
 229  12              t := tword
 230                ELSE
 231  13              t := tbyte
 232                FI
 233              FI
 234  14          IF n < 0 THEN
 235  15            putconst(%FFFF, WORD n, t)
 236              ELSE
 237  16            putconst(0, WORD n, t)
 238              FI
 239  17          addr(kind, adr)
 240  18          IF isincdec(1, size) = 0 THEN
 241  19            IF size <> 4 THEN
 242  20              store_opc(size + %94, 0)
 243                ELSE
 244  21              store_ext(%3E, QADDMW, QADDMW, 0)
 245                FI
 246              FI
 247            ELSE
 248  22          r := 0
 249            FI
 250  23      END isinplace
 251        
 252        GLOBAL
 253        
 254          ! The code of := += -= for a variable of the type t, whose address the last code gives. !
 255          assign PROCEDURE (op BYTE, t POBJ)
 256          LOCAL
 257            size BYTE
 258          ENTRY
 259   1        IF typesize(t)
 260            CASE 0 THEN
 261   2          storestruct(t^.val)
 262   3          RETURN
 263            CASE 1 THEN
 264   4          size := 1
 265            CASE 2 THEN
 266   5          size := 0
 267            CASE 4 THEN
 268   6          size := 4
 269            ELSE
 270   7          errorp(153)
 271            FI
 272   8        IF op
 273            CASE ADDTO THEN
 274   9          IF isincdec(1, size) = 0 THEN
 275  10            IF size <> 4 THEN
 276  11              store_opc(size + %94, 0)
 277                ELSE
 278  12              store_ext(%3E, QADDMW, QADDMW, 0)
 279                FI
 280              FI
 281            CASE SUBFROM THEN
 282  13          IF isincdec(%FF, size) = 0 THEN
 283  14            IF size <> 4 THEN
 284  15              store_opc(size + %96, 0)
 285                ELSE
 286  16              store_ext(%3E, QSUBMW, QSUBMW, 0)
 287                FI
 288              FI
 289            ELSE
 290  17          IF isinplace(size) = 0 ANDIF isclear(size) = 0 THEN store(typesize(t)) FI
 291            FI
 292  19      END assign
 293        
 294        END genp4
