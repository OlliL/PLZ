plzsys 0.00                              
   1        ! Parse.p: /usr/lib/plzcg2 0xace2..0xb182 (PLZ/SYS), its data 0x8966..0x8e7c: the operands of a Z code: the node !
   2        
   3        parse MODULE
   4        
   5        CONSTANT
   6          SBYTE := 1
   7        
   8        TYPE
   9          PNODE ^NODE
  10          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  11          TMPL ARRAY [7 BYTE]
  12        
  13        EXTERNAL
  14          getzb PROCEDURE RETURNS (BYTE)
  15          getzw PROCEDURE RETURNS (WORD)
  16          fatal PROCEDURE (BYTE)
  17          initforms PROCEDURE
  18          addinparm PROCEDURE (BYTE WORD WORD)
  19          addresult PROCEDURE (BYTE WORD WORD)
  20          placeforms PROCEDURE
  21          zcbyte PROCEDURE RETURNS (BYTE)
  22          zcpos PROCEDURE RETURNS (WORD)
  23          newnode PROCEDURE (BYTE WORD WORD) RETURNS (PNODE)
  24          setnsize PROCEDURE (PNODE BYTE)
  25          setnval2 PROCEDURE (PNODE WORD)
  26        
  27        INTERNAL
  28          sccsid ARRAY [* BYTE] := '@[$]Parse.p%T1.1 11/05/81 12:16:52 - 87wega3.2c.%00'
  29        
  30        GLOBAL
  31          ! by the Z code: code, how the operands follow, size, tag, sign, operator, suboperator !
  32          templates ARRAY [80 TMPL] := [[%7F 2 %30 1 %FF 0 %1A] [%7E 2 %30 1 %FF 0 %1A] [%3D 8 7 1 %FF 0 %1A] [%7A 2 3 2 %FF
  33              1 %1A] [%7B 2 1 2 %FF 1 %1A] [%48 2 7 2 %FF 1 %1A] [%78 2 3 3 %FF 1 %1A] [%79 2 1 3 %FF 1 %1A] [%47 2 7 3 %FF 1
  34              %1A] [%7C 2 3 4 %FF 1 %1A] [%7D 2 1 4 %FF 1 %1A] [%49 2 7 4 %FF 1 %1A] [%29 1 3 %FF %FF 2 %1A] [%2A 1 1 %FF %FF
  35              2 %1A] [%3F 1 7 %FF %FF 2 %1A] [%6C 2 3 %FF %FF 3 %1A] [%6D 2 1 %FF %FF 3 %1A] [%2D 1 3 %FF %FF 4 %1A] [%2E 1 1
  36              %FF %FF 4 %1A] [%74 2 3 2 %FF 5 %1A] [%75 2 1 2 %FF 5 %1A] [%45 2 7 2 %FF 5 %1A] [%72 2 3 3 %FF 5 %1A] [%73 2 1
  37              3 %FF 5 %1A] [%44 2 7 3 %FF 5 %1A] [%76 2 3 4 %FF 5 %1A] [%77 2 1 4 %FF 5 %1A] [%46 2 7 4 %FF 5 %1A] [%2B 1 3
  38              %FF %FF 6 %1A] [%2C 1 1 %FF %FF 6 %1A] [%40 1 7 %FF %FF 6 %1A] [%6A 2 3 %FF %FF 7 %1A] [%6B 2 1 %FF %FF 7 %1A]
  39              [%2F 1 3 %FF %FF 8 %1A] [%30 1 1 %FF %FF 8 %1A] [%70 2 3 2 %FF 9 %1A] [%6F 2 3 3 %FF 9 %1A] [%71 2 3 4 %FF 9
  40              %1A] [%6E 2 %FF %FF %FF %0A %1A] [%58 2 3 2 %FF %0B %1A] [%59 2 1 2 %FF %0B %1A] [%56 2 3 3 %FF %0B %1A] [%57 2
  41              1 3 %FF %0B %1A] [%5A 2 3 4 %FF %0B %1A] [%5B 2 1 4 %FF %0B %1A] [%64 2 3 2 %FF %0C %1A] [%65 2 1 2 %FF %0C
  42              %1A] [%62 2 3 3 %FF %0C %1A] [%63 2 1 3 %FF %0C %1A] [%66 2 3 4 %FF %0C %1A] [%67 2 1 4 %FF %0C %1A] [%5E 2 3 2
  43              %FF %0D %1A] [%5F 2 1 2 %FF %0D %1A] [%5C 2 3 3 %FF %0D %1A] [%5D 2 1 3 %FF %0D %1A] [%60 2 3 4 %FF %0D %1A]
  44              [%61 2 1 4 %FF %0D %1A] [%94 1 3 %FF %FF %0E ...] [%95 1 1 %FF %FF %0E ...] [%96 1 3 %FF %FF %0E %2F] [%97 1 1
  45              %FF %FF %0E %2F] [%31 1 %31 %FF 1 %0F %30] [%41 1 7 %FF 1 %0F %30] [%32 1 %31 %FF 1 %0F %31] [%42 1 7 %FF 1 %0F
  46              %31] [%69 2 %31 %FF %FF %11 ...] [%68 2 %31 %FF %FF %11 %3B] [%35 1 %32 %FF %FF %12 %3C] [%36 1 %32 %FF %FF %12
  47              %3D] [%A8 3 %31 %FF %FF %13 %24] [%B0 3 %31 %FF %FF %13 %25] [%B8 3 %31 %FF %FF %13 %26] [%C0 3 %31 %FF %FF %13
  48              %27] [%C8 3 %31 %FF %FF %13 %28] [%D0 3 %31 %FF %FF %13 %29] [%D8 3 %31 %FF %FF %13 %2A] [%E0 3 %31 %FF %FF %13
  49              %2B] [%E8 3 %31 %FF %FF %13 %2C] [%F0 3 %31 %FF %FF %13 %2D] [%F8 3 %FF %FF %FF %14 ...]]
  50        
  51        INTERNAL
  52          template2 ARRAY [80 TMPL] := [[%F9 3 %FF %FF %FF %14 ...] [2 5 3 %FF %FF %15 ...] [3 5 1 %FF %FF %15 ...] [%0E 5 7
  53              %FF %FF %15 ...] [%4F 2 3 2 %FF %16 %1A] [%50 2 1 2 %FF %16 %1A] [%51 2 3 3 %FF %16 %1A] [%52 2 1 3 %FF %16
  54              %1A] [%4E 2 %FF %FF %FF %17 %1A] [%53 2 %FF %FF %FF %18 %1A] [%54 2 %FF %FF %FF %19 %1A] [%39 1 %FF %FF %FF %1A
  55              ...] [%55 2 %10 %FF %FF %21 %1A] [%4B 2 %10 %FF %FF %22 %1A] [%4C 2 %10 %FF %FF %23 %1A] [%FF %FF %FF %FF %FF
  56              %1A ...] [0 4 %31 %FF 1 %0F %32] [%16 4 7 %FF 1 %0F %32] [1 4 %31 %FF 0 %0F %32] [%17 4 7 %FF 0 %0F %32] [2 4
  57              %31 %FF 1 %0F %33] [%18 4 7 %FF 1 %0F %33] [3 4 %31 %FF 0 %0F %33] [%19 4 7 %FF 0 %0F %33] [4 4 %31 %FF 1 %0F
  58              %34] [%1A 4 7 %FF 1 %0F %34] [5 4 %31 %FF 0 %0F %34] [%1B 4 7 %FF 0 %0F %34] [6 4 %31 %FF 1 %0F %35] [%1C 4 7
  59              %FF 1 %0F %35] [7 4 %31 %FF 1 %0F %36] [%1D 4 7 %FF 1 %0F %36] [8 4 %31 %FF 1 %0F %37] [%1E 4 7 %FF 1 %0F %37]
  60              [9 4 %31 %FF %FF %10 %38] [%1F 4 7 %FF %FF %10 %38] [%0A 4 %31 %FF %FF %10 %39] [%20 4 7 %FF %FF %10 %39] [%0B
  61              4 %31 %FF %FF %10 %3A] [%21 4 7 %FF %FF %10 %3A] [%24 4 7 %FF %FF %10 %4E] [%0C 4 %32 %FF %FF %12 %3E] [%0D 4
  62              %32 %FF %FF %12 %3F] [%0E 4 %32 %FF %FF %12 %40] [%0F 4 %32 %FF %FF %12 %41] [%10 4 %32 %FF %FF %12 %42] [%11 4
  63              %32 %FF %FF %12 %43] [%15 4 %32 %FF %FF %12 %47] [%22 4 %32 %FF %FF %12 %48] [%23 4 %32 %FF %FF %12 %49] [%12 4
  64              %32 %FF %FF %12 %44] [%13 4 %32 %FF %FF %12 %45] [%14 4 %32 %FF %FF %12 %46] [%FF %FF %FF %FF %FF %1A ...] [%3D
  65              8 7 1 %FF 0 %1A] [%A8 3 7 %FF %FF %13 %24] [%B0 3 7 %FF %FF %13 %25] [%B8 3 7 %FF %FF %13 %26] [%C0 3 7 %FF %FF
  66              %13 %27] [%C8 3 7 %FF %FF %13 %28] [%D0 3 7 %FF %FF %13 %29] [%D8 3 7 %FF %FF %13 %2A] [%E0 3 7 %FF %FF %13
  67              %2B] [%E8 3 7 %FF %FF %13 %2C] [%F0 3 7 %FF %FF %13 %2D] [%70 9 %10 %FF %FF %20 %24] [%78 9 %10 %FF %FF %20
  68              %29] [%98 9 %10 %FF %FF %1F %24] [%A0 9 %10 %FF %FF %1F %29] [%94 1 7 %FF %FF %0E ...] [%96 1 7 %FF %FF %0E
  69              %2F] [%FF %FF %FF %FF %FF %1A ...] [%FF %FF 3 %FF 0 %0F %2E] [%FF %FF 3 %FF %FF %1B %4F] [%FF %FF 3 %FF %FF %1B
  70              %50] [%FF %FF %31 %FF %FF %1B %51] [%FF %FF %31 %FF %FF %1B %52] [%FF %FF 1 %FF %FF %13 %24] [%FF %FF 3 %FF %FF
  71              %13 %24] [%FF %FF 7 %FF %FF %13 %24]]
  72          template3 ARRAY [9 TMPL] := [[%FF %FF 1 %FF %FF %13 %29] [%FF %FF 3 %FF %FF %13 %29] [%FF %FF 7 %FF %FF %13 %29] [0
  73              %0A %FF %FF %FF %1C ...] [0 2 3 %FF %FF %1D ...] [0 2 1 %FF %FF %1D ...] [0 2 7 %FF %FF %1D ...] [0 1 %33 %FF
  74              %FF %1E ...] [%FF %FF %31 %FF 0 %0F %2E]]
  75        
  76        INTERNAL
  77        
  78          findtempl PROCEDURE (pre BYTE, b BYTE) RETURNS (k BYTE)
  79          ENTRY
  80   1        IF pre
  81            CASE %3A THEN
  82   2          k := 0
  83            CASE %3B THEN
  84   3          k := %60
  85            CASE %3E THEN
  86   4          k := %86
  87            ELSE
  88   5          k := 0
  89            FI
  90            DO
  91   6          IF templates[k][0] = b THEN EXIT FI
  92   7          IF templates[k][0] = %FF THEN fatal(10) FI
  93   9          k += 1
  94            OD
  95  10      END findtempl
  96        
  97          readargs PROCEDURE (how BYTE) RETURNS (v1 WORD, v2 WORD)
  98          ENTRY
  99   1        IF how
 100            CASE 1 4 THEN
 101   2          v1 := 0
 102   3          v2 := 0
 103            CASE 2 5 THEN
 104   4          v1 := WORD zcbyte
 105   5          IF v1 > %7F THEN v1 := WORD zcbyte + v1 AND %7F * %0100 FI
 106   7          v2 := 0
 107            CASE 3 6 THEN
 108   8          v1 := WORD zcbyte
 109   9          v2 := 0
 110            CASE 8 THEN
 111  10          v1 := WORD zcbyte
 112  11          v1 := WORD zcbyte
 113  12          v1 := WORD zcbyte * %0100
 114  13          v1 += WORD zcbyte
 115  14          v2 := 0
 116            CASE 9 THEN
 117  15          v1 := WORD zcbyte
 118  16          v2 := WORD zcbyte
 119  17          IF v2 > %7F THEN v2 := WORD zcbyte + v2 AND %7F * %0100 FI
 120            CASE %0A THEN
 121  19          v1 := zcpos
 122  20          v2 := 0
 123            ELSE
 124  21          fatal(11)
 125            FI
 126  22      END readargs
 127        
 128          negvalue PROCEDURE (b BYTE, v WORD) RETURNS (r WORD)
 129          ENTRY
 130   1        IF b
 131            CASE %7E %F9 THEN
 132   2          r := %FFFF - v
 133            ELSE
 134   3          r := v
 135            FI
 136   4      END negvalue
 137        
 138        GLOBAL
 139        
 140          newcode PROCEDURE (how BYTE, pre BYTE, b BYTE, val WORD, val2 WORD) RETURNS (p PNODE)
 141          LOCAL
 142            k BYTE
 143            v1 WORD
 144            v2 WORD
 145          ENTRY
 146   1        k := findtempl(pre, b)
 147   2        IF how = 0 THEN how := templates[k][1] FI
 148   4        v1, v2 := readargs(how)
 149   5        v1 := negvalue(b, v1)
 150   6        IF templates[k][5]
 151            CASE %14 %13 %1F %20 THEN
 152   7          v1 += zcpos + val * %0100
 153            CASE %15 THEN
 154   8          v1 += zcpos
 155            ELSE
 156   9          v1 += val + val2
 157            FI
 158  10        p := newnode(k, v1, v2)
 159  11      END newcode
 160        
 161          stmtcode PROCEDURE (b BYTE, p PNODE) RETURNS (r PNODE)
 162          LOCAL
 163            v1 WORD
 164            v2 WORD
 165            k BYTE
 166            v WORD
 167          ENTRY
 168   1        IF b = 8 THEN
 169   2          setnsize(p, SBYTE)
 170            ELSE
 171   3          IF b = %10 THEN
 172   4            v := getzw
 173   5            setnval2(p, v)
 174              ELSE
 175   6            k := b + %A3
 176   7            v1, v2 := readargs(templates[k][1])
 177   8            r := newnode(k, v1, v2)
 178              FI
 179            FI
 180   9      END stmtcode
 181        
 182          readforms PROCEDURE (nin BYTE, nres BYTE) RETURNS (p PNODE)
 183          LOCAL
 184            k BYTE
 185            j BYTE
 186            b BYTE
 187            num BYTE
 188            size WORD
 189            pos WORD
 190          ENTRY
 191   1        initforms
 192   2        j := 0
 193            DO
 194   3          IF j >= nres THEN EXIT FI
 195   4          b := getzb
 196   5          IF b <> %0C THEN
 197   6            fatal(240)
 198              ELSE
 199   7            b := getzb
 200   8            IF b <> 6 THEN
 201   9              fatal(241)
 202                ELSE
 203  10              b := getzb
 204  11              IF b <> 7 THEN
 205  12                fatal(242)
 206                  ELSE
 207  13                num := getzb
 208  14                size := getzw
 209  15                pos := getzw
 210  16                addresult(num, size, pos)
 211                  FI
 212                FI
 213              FI
 214  17          j += 1
 215            OD
 216  18        k := 0
 217            DO
 218  19          IF k >= nin THEN EXIT FI
 219  20          b := getzb
 220  21          IF b <> %0C THEN
 221  22            fatal(240)
 222              ELSE
 223  23            b := getzb
 224  24            IF b <> 6 THEN
 225  25              fatal(241)
 226                ELSE
 227  26              b := getzb
 228  27              IF b <> 4 THEN
 229  28                fatal(242)
 230                  ELSE
 231  29                num := getzb
 232  30                size := getzw
 233  31                pos := getzw
 234  32                addinparm(num, size, pos)
 235                  FI
 236                FI
 237              FI
 238  33          k += 1
 239            OD
 240  34        placeforms
 241  35      END readforms
 242        
 243        END parse
