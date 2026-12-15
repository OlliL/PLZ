plzsys 0.00                              
   1        ! RegMap.p: /usr/lib/plzcg2 0xdfac..0xe6c2 (PLZ/SYS), its data 0x9c50..0x9d8a: the registers in use; a register code
   2          has the group (0: R0 .. R3) in its upper and the place in the group in its lower byte !
   3        
   4        regmap MODULE
   5        
   6        CONSTANT
   7          SBYTE := 1
   8          SWORD := 3
   9          SLONG := 7
  10          SQUAD := %0F
  11        
  12        TYPE
  13          RMAP ARRAY [4 BYTE]
  14        
  15        EXTERNAL
  16          fatal PROCEDURE (BYTE)
  17          segment BYTE
  18          regsused ARRAY [256 BYTE]
  19          procno BYTE
  20        
  21        INTERNAL
  22          sccsid ARRAY [* BYTE] := '@[$]RegMap.p%T1.1 11/05/81 12:17:56 - 87wega3.2c.%00'
  23          taken ARRAY [21 RMAP]  ! the registers in use: a byte for each group of four, a stack of 21 levels !
  24          level BYTE
  25          noted RMAP  ! the registers with a note (RegNote.p) !
  26          ! the bits by the register code (the lower byte): 1, 3 ... RLn, RHn, 2 Rn, 4 RRn, 8 RQn !
  27          regbits ARRAY [16 BYTE] := [0 2 3 1 %0F 8 %0C 4 %FF %20 %30 %10 %F0 %80 %C0 %40]
  28          ! other registers of a code: by RHIGH .. RLOHALF !
  29          regrel ARRAY [80 BYTE] := [0 3 0 0 0 7 2 0 0 %0B 0 0 4 %0F %0A 0 0 0 6 1 %0C 0 0 5 0 0 %0E 9 0 0 0 %0D 0 2 4 2 8 6
  30              4 6 0 %0A %0C %0A 8 %0E %0C %0E 0 0 3 0 2 0 7 0 4 0 %0B 0 %0A 0 %0F 0 0 0 1 0 6 0 5 0 %0C 0 9 0 %0E 0 %0D 0]
  31          regsizes ARRAY [16 BYTE] := [0 1 3 1 7 1 3 1 %0F 1 3 1 7 1 3 1]
  32          regnums ARRAY [16 BYTE] := [0 8 0 0 0 9 1 1 0 %0A 2 2 2 %0B 3 ...]
  33          bytetab ARRAY [16 WORD] := [0 %0202 0 2 0 %0206 0 6 0 %020A 0 %0A 0 %020E 0 %0E]
  34        
  35        GLOBAL
  36        
  37          pushregs PROCEDURE
  38          ENTRY
  39   1        IF level >= %14 THEN fatal(151) FI
  40   3        level += 1
  41   4        taken[level][0] := taken[level - 1][0]
  42   5        taken[level][1] := taken[level - 1][1]
  43   6        taken[level][2] := taken[level - 1][2]
  44   7        taken[level][3] := taken[level - 1][3]
  45   8      END pushregs
  46        
  47          popregs PROCEDURE
  48          ENTRY
  49   1        IF level > 0 THEN
  50   2          level -= 1
  51            ELSE
  52   3          fatal(152)
  53            FI
  54   4      END popregs
  55        
  56          newregs PROCEDURE
  57          ENTRY
  58   1        IF level >= %14 THEN fatal(151) FI
  59   3        level += 1
  60   4        taken[level][0] := taken[0][0]
  61   5        taken[level][1] := taken[0][1]
  62   6        taken[level][2] := taken[0][2]
  63   7        taken[level][3] := taken[0][3]
  64   8      END newregs
  65        
  66          noregs PROCEDURE RETURNS (yes BYTE)
  67          ENTRY
  68   1        IF taken[level][0] = taken[0][0] ANDIF taken[level][1] = taken[0][1] ANDIF
  69                taken[level][2] = taken[0][2] ANDIF taken[level][3] = taken[0][3] THEN
  70   2          yes := 1
  71            ELSE
  72   3          yes := 0
  73            FI
  74   4      END noregs
  75        
  76          initregs PROCEDURE
  77          ENTRY
  78   1        level := 0
  79   2        taken[0][0] := 0
  80   3        taken[0][1] := 0
  81   4        taken[0][2] := 0
  82   5        IF segment = 1 THEN
  83   6          taken[0][3] := %0F - %10
  84            ELSE
  85   7          taken[0][3] := %30 + %C0
  86            FI
  87   8        noted[0] := 0
  88   9        noted[1] := 0
  89  10        noted[2] := 0
  90  11        noted[3] := 0
  91  12      END initregs
  92        
  93          clearnote PROCEDURE
  94          ENTRY
  95   1        noted[0] := 0
  96   2        noted[1] := 0
  97   3        noted[2] := 0
  98   4        noted[3] := 0
  99   5      END clearnote
 100        
 101        INTERNAL
 102        
 103          regloop PROCEDURE (size BYTE, byter BYTE, not0 BYTE) RETURNS (first WORD, step WORD, grp WORD, mask BYTE)
 104          ENTRY
 105   1        IF size
 106            CASE SBYTE THEN
 107   2          first := %0F
 108   3          step := 2
 109            CASE SWORD THEN
 110   4          first := %0E
 111   5          step := 4
 112            CASE SLONG THEN
 113   6          first := %0C
 114   7          step := 8
 115            CASE SQUAD THEN
 116   8          first := 8
 117   9          step := 8
 118            FI
 119  10        IF byter = 1 THEN
 120  11          grp := 1
 121            ELSE
 122  12          grp := 3
 123            FI
 124  13        IF not0 = 1 THEN
 125  14          mask := 3
 126            ELSE
 127  15          mask := 0
 128            FI
 129  16      END regloop
 130        
 131        GLOBAL
 132        
 133          ! A free register; the first time one without a note. !
 134          findreg PROCEDURE (size BYTE, byter BYTE, not0 BYTE) RETURNS (reg WORD)
 135          LOCAL
 136            first WORD
 137            step WORD
 138            grp WORD
 139            mask BYTE
 140            m BYTE
 141            pass BYTE
 142          ENTRY
 143   1        pass := 1
 144            DO
 145   2          first, step, grp, mask := regloop(size, byter, not0)
 146              DO
 147   3            reg := first
 148   4            m := taken[level][grp]
 149   5            IF grp = 0 THEN m := m OR mask FI
 150   7            IF pass = 1 THEN m := noted[grp] OR m FI
 151                DO
 152   9              IF INTEGER reg <= 0 THEN EXIT FI
 153  10              IF regbits[reg] AND m = 0 THEN
 154  11                reg += grp * %0100
 155  12                RETURN
 156                  FI
 157  13              reg -= step
 158                OD
 159  14            IF grp <= 0 THEN EXIT FI
 160  15            grp -= 1
 161              OD
 162  16          IF pass <> 1 THEN EXIT FI
 163  17          pass := 0
 164            OD
 165  18        reg := 0
 166  19      END findreg
 167        
 168          isfreereg PROCEDURE (reg WORD) RETURNS (yes BYTE)
 169          LOCAL
 170            grp BYTE
 171            k BYTE
 172          ENTRY
 173   1        grp := BYTE (reg / %0100)
 174   2        k := BYTE reg
 175   3        IF taken[level][grp] AND regbits[k] = 0 THEN
 176   4          yes := 1
 177            ELSE
 178   5          yes := 0
 179            FI
 180   6      END isfreereg
 181        
 182          usereg PROCEDURE (reg WORD, outer BYTE)
 183          LOCAL
 184            grp BYTE
 185            k BYTE
 186            n BYTE
 187          ENTRY
 188   1        grp := BYTE (reg / %0100)
 189   2        k := BYTE reg
 190   3        n := level
 191   4        IF outer = 1 THEN n := n - 1 FI
 192   6        taken[n][grp] := taken[n][grp] OR regbits[k]
 193   7      END usereg
 194        
 195          markproc PROCEDURE (reg WORD)
 196          LOCAL
 197            grp BYTE
 198          ENTRY
 199   1        grp := BYTE (reg / %0100)
 200   2        IF grp = 2 ORIF grp = 3 THEN regsused[procno] := 1 FI
 201   4      END markproc
 202        
 203          freereg PROCEDURE (reg WORD)
 204          LOCAL
 205            grp BYTE
 206            k BYTE
 207          ENTRY
 208   1        grp := BYTE (reg / %0100)
 209   2        k := BYTE reg
 210   3        taken[level][grp] := taken[level][grp] AND (NOT regbits[k])
 211   4      END freereg
 212        
 213          notereg PROCEDURE (reg WORD)
 214          LOCAL
 215            grp BYTE
 216            k BYTE
 217          ENTRY
 218   1        grp := BYTE (reg / %0100)
 219   2        k := BYTE reg
 220   3        noted[grp] := noted[grp] OR regbits[k]
 221   4      END notereg
 222        
 223          unnote PROCEDURE (reg WORD)
 224          LOCAL
 225            grp BYTE
 226            k BYTE
 227          ENTRY
 228   1        grp := BYTE (reg / %0100)
 229   2        k := BYTE reg
 230   3        noted[grp] := noted[grp] AND (NOT regbits[k])
 231   4      END unnote
 232        
 233          related PROCEDURE (reg WORD, rel BYTE) RETURNS (r WORD)
 234          LOCAL
 235            grp WORD
 236            k BYTE
 237          ENTRY
 238   1        grp := reg AND %FF00
 239   2        k := BYTE reg
 240   3        r := WORD regrel[k + rel]
 241   4        IF r <> 0 THEN r += grp FI
 242   6      END related
 243        
 244          regsize PROCEDURE (reg WORD) RETURNS (size BYTE)
 245          LOCAL
 246            grp BYTE
 247            k BYTE
 248          ENTRY
 249   1        grp := BYTE (reg / %0100)
 250   2        k := BYTE reg
 251   3        size := regsizes[k]
 252   4      END regsize
 253        
 254          regnum PROCEDURE (reg WORD) RETURNS (r BYTE)
 255          LOCAL
 256            grp BYTE
 257            k BYTE
 258          ENTRY
 259   1        grp := BYTE (reg / %0100)
 260   2        k := BYTE reg
 261   3        r := regnums[k] + 4 * grp
 262   4      END regnum
 263        
 264          sharebits PROCEDURE (r1 WORD, r2 WORD) RETURNS (yes BYTE)
 265          LOCAL
 266            g1 BYTE
 267            g2 BYTE
 268            k1 BYTE
 269            k2 BYTE
 270          ENTRY
 271   1        yes := 0
 272   2        g1 := BYTE (r1 / %0100)
 273   3        g2 := BYTE (r2 / %0100)
 274   4        IF g1 = g2 THEN
 275   5          k1 := BYTE r1
 276   6          k2 := BYTE r2
 277   7          IF regbits[k1] AND regbits[k2] <> 0 THEN yes := 1 FI
 278            FI
 279   9      END sharebits
 280        
 281          bytereg PROCEDURE (n WORD) RETURNS (reg WORD)
 282          LOCAL
 283            k BYTE
 284            grp BYTE
 285          ENTRY
 286   1        k := BYTE n
 287   2        grp := BYTE (n / %0100)
 288   3        reg := bytetab[k]
 289   4        reg += WORD grp * %0100
 290   5      END bytereg
 291        
 292          ishigh PROCEDURE (reg WORD) RETURNS (yes BYTE)
 293          LOCAL
 294            k BYTE
 295          ENTRY
 296   1        yes := 0
 297   2        k := BYTE reg
 298   3        k -= k / 4 * 4
 299   4        IF k = 3 THEN yes := 1 FI
 300   6      END ishigh
 301        
 302        END regmap
