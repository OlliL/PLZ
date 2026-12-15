plzsys 0.00                              
   1        ! CaseTables.p: /usr/lib/plzcg3 0x2a3c..0x3462 (PLZ/SYS), its data 0x60f0..0x6194: the tables of CASE: the code that
   2          searches them (CPIR) and their data, behind the data of the module !
   3        
   4        casetables MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          SBYTE := 1
   9          SWORD := 3
  10          ICP := 6
  11          SLONG := 7
  12          IINC := %0B
  13          IJP := %0C
  14          IJR := %0D
  15          ILD := %0E
  16          ILDA := %0F
  17          RSW := %0F
  18          ILDK := %12
  19          ISLA := %1C
  20          RBYTE := %20
  21          RWORD := %21
  22          RLONG := %22
  23          RREL := %25
  24          ICPIR := %26
  25          IDJNZ := %2A
  26          RNREP := %41
  27        
  28        TYPE
  29          PAIR RECORD [val WORD adr WORD]
  30          PINST ^INST
  31          POPND ^OPND
  32          OPND RECORD [kind BYTE]
  33          PREGO ^REGO
  34          REGO RECORD [kind BYTE reg BYTE]
  35          PADRO ^ADRO
  36          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  37          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  38          CTAB RECORD [jump PINST table PINST other WORD]
  39          PPAIR ^PAIR
  40          PTRIP ^TRIP
  41          TRIP RECORD [hi WORD lo WORD lab WORD]
  42          PBW ^BW
  43          BW RECORD [val BYTE lab WORD]
  44        
  45        EXTERNAL
  46          putob PROCEDURE (BYTE)
  47          putow PROCEDURE (WORD)
  48          fatal PROCEDURE (BYTE)
  49          instri PROCEDURE (BYTE BYTE BYTE WORD) RETURNS (PINST)
  50          instrir PROCEDURE (BYTE BYTE BYTE BYTE) RETURNS (PINST)
  51          instrra PROCEDURE (BYTE BYTE BYTE WORD) RETURNS (PINST)
  52          instrda PROCEDURE (BYTE BYTE BYTE WORD) RETURNS (PINST)
  53          instcpir PROCEDURE (BYTE BYTE BYTE BYTE BYTE WORD) RETURNS (PINST)
  54          instrdx PROCEDURE (BYTE BYTE BYTE WORD BYTE) RETURNS (PINST)
  55          instjp PROCEDURE (BYTE BYTE WORD BYTE) RETURNS (PINST)
  56          instjr PROCEDURE (BYTE BYTE WORD WORD) RETURNS (PINST)
  57          labadr PROCEDURE (WORD) RETURNS (WORD)
  58          instsize PROCEDURE (PINST) RETURNS (BYTE)
  59          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  60          setlen PROCEDURE (PINST BYTE)
  61          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  62          opabs PROCEDURE (PADRO) RETURNS (BYTE WORD)
  63          opabsval PROCEDURE (PADRO) RETURNS (WORD)
  64          tableof PROCEDURE (PBW) RETURNS (PBW)
  65          replace PROCEDURE (PINST PINST)
  66          linkinst PROCEDURE (PINST PINST)
  67          setlens PROCEDURE (PINST)
  68          segment BYTE
  69          adrsize BYTE
  70          adrlen BYTE
  71        
  72        INTERNAL
  73          sccsid ARRAY [* BYTE] := '@[$]CaseTables.p%T1.1 11/05/81 12:40:29 - 87wega3.2c.%00'
  74          cases ARRAY [10 CTAB]  ! the open tables: the jump (ISJP), its table (ICASE), the label of ELSE !
  75          ncases BYTE
  76        
  77        GLOBAL
  78        
  79          initcases PROCEDURE
  80          ENTRY
  81   1        ncases := 1
  82   2      END initcases
  83        
  84          ! A jump through a table (ISJP). !
  85          addjump PROCEDURE (i PINST)
  86          LOCAL
  87            o POPND
  88          ENTRY
  89   1        IF ncases > 9 THEN fatal(40) FI
  90   3        cases[ncases].jump := i
  91   4        o := operand(i, 4)
  92   5        cases[ncases].other := opabsval(PADRO o)
  93   6        ncases += 1
  94   7      END addjump
  95        
  96          ! Its table: the length of the search is known now. !
  97          addtable PROCEDURE (i PINST, lab WORD)
  98          LOCAL
  99            k BYTE
 100            len BYTE
 101            o POPND
 102            tag BYTE
 103            n WORD
 104          ENTRY
 105   1        k := 1
 106            DO
 107   2          IF k >= ncases THEN fatal(41) FI
 108   4          IF cases[k].other = lab THEN EXIT FI
 109   5          k += 1
 110            OD
 111   6        cases[k].table := i
 112   7        IF instsize(i)
 113            CASE SBYTE SWORD THEN
 114   8          len := 2 * adrlen + %10
 115            CASE SLONG THEN
 116   9          len := adrlen + %12
 117            FI
 118  10        o := operand(i, 1)
 119  11        tag, n := opabs(PADRO o)
 120  12        IF n > %0E THEN len += 2 FI
 121  14        setlen(cases[k].jump, len)
 122  15      END addtable
 123        
 124        INTERNAL
 125        
 126          ! LDA values; LD count; CPIR; SLA count; LD address; JP @. !
 127          search PROCEDURE (size BYTE, reg BYTE, radr BYTE, rcnt BYTE, n BYTE, vals WORD, adrs WORD) RETURNS (r PINST)
 128          LOCAL
 129            i1 PINST
 130            i2 PINST
 131          ENTRY
 132   1        r := instrda(ILDA, SNONE, radr, vals)
 133   2        i1 := r
 134   3        IF n < %10 THEN
 135   4          i2 := instri(ILDK, SWORD, rcnt, WORD n)
 136            ELSE
 137   5          i2 := instri(ILD, SWORD, rcnt, WORD n)
 138            FI
 139   6        linkinst(i1, i2)
 140   7        i1 := i2
 141   8        i2 := instcpir(ICPIR, size, reg, radr, rcnt, 6)
 142   9        linkinst(i1, i2)
 143  10        i1 := i2
 144  11        IF segment = 1 THEN
 145  12          i2 := instri(ISLA, SWORD, rcnt, 2)
 146            ELSE
 147  13          i2 := instri(ISLA, SWORD, rcnt, 1)
 148            FI
 149  14        linkinst(i1, i2)
 150  15        i1 := i2
 151  16        i2 := instrdx(ILD, adrsize, radr, adrs, rcnt)
 152  17        linkinst(i1, i2)
 153  18        i1 := i2
 154  19        i2 := instjp(IJP, SNONE, 8, radr)
 155  20        linkinst(i1, i2)
 156  21      END search
 157        
 158          ! Long values: a loop with CPL, JR and DJNZ. !
 159          searchl PROCEDURE (size BYTE, reg BYTE, radr BYTE, rcnt BYTE, n BYTE, vals WORD) RETURNS (r PINST)
 160          LOCAL
 161            i1 PINST
 162            i2 PINST
 163            ra2 BYTE
 164            step WORD
 165          ENTRY
 166   1        IF segment = 1 THEN
 167   2          ra2 := radr + 1
 168   3          step := 8
 169            ELSE
 170   4          ra2 := radr
 171   5          step := 6
 172            FI
 173   6        r := instrda(ILDA, SNONE, radr, vals - step)
 174   7        i1 := r
 175   8        IF n < %10 THEN
 176   9          i2 := instri(ILDK, SWORD, rcnt, WORD n)
 177            ELSE
 178  10          i2 := instri(ILD, SWORD, rcnt, WORD n)
 179            FI
 180  11        linkinst(i1, i2)
 181  12        i1 := i2
 182  13        i2 := instri(IINC, SWORD, ra2, step)
 183  14        linkinst(i1, i2)
 184  15        i1 := i2
 185  16        i2 := instrir(ICP, SLONG, reg, radr)
 186  17        linkinst(i1, i2)
 187  18        i1 := i2
 188  19        i2 := instjr(IJR, SNONE, 6, 1)
 189  20        linkinst(i1, i2)
 190  21        i1 := i2
 191  22        i2 := instrra(IDJNZ, SNONE, rcnt, 4)
 192  23        linkinst(i1, i2)
 193  24        i1 := i2
 194  25        i2 := instri(IINC, SWORD, ra2, 4)
 195  26        linkinst(i1, i2)
 196  27        i1 := i2
 197  28        i2 := instrir(ILD, adrsize, radr, radr)
 198  29        linkinst(i1, i2)
 199  30        i1 := i2
 200  31        i2 := instjp(IJP, SNONE, 8, radr)
 201  32        linkinst(i1, i2)
 202  33      END searchl
 203        
 204        GLOBAL
 205        
 206          ! data: the place of the tables; r: behind them. !
 207          gencases PROCEDURE (data WORD) RETURNS (r WORD)
 208          LOCAL
 209            k BYTE
 210            rval BYTE
 211            radr BYTE
 212            rcnt BYTE
 213            vals WORD
 214            adrs WORD
 215            size BYTE
 216            n WORD
 217            i PINST
 218            o POPND
 219            tag BYTE
 220            last WORD
 221          ENTRY
 222   1        r := data
 223   2        k := 1
 224            DO
 225   3          IF k = ncases THEN EXIT FI
 226   4          i := cases[k].table
 227   5          o := operand(i, 1)
 228   6          tag, last := opabs(PADRO o)
 229   7          n := last + 1
 230   8          i := cases[k].jump
 231   9          size := instsize(i)
 232  10          o := operand(i, 1)
 233  11          rval := opreg(PREGO o)
 234  12          o := operand(i, 2)
 235  13          radr := opreg(PREGO o)
 236  14          o := operand(i, 3)
 237  15          rcnt := opreg(PREGO o)
 238  16          vals := r
 239  17          IF size
 240              CASE SBYTE THEN
 241  18            IF n AND 1 = 1 THEN
 242  19              r += n + 1
 243                ELSE
 244  20              r += n
 245                FI
 246              CASE SWORD THEN
 247  21            r += n * 2
 248              CASE SLONG THEN
 249  22            r += n * 4
 250              FI
 251  23          adrs := r
 252  24          r += WORD adrlen * n
 253  25          IF size
 254              CASE SWORD SBYTE THEN
 255  26            i := search(size, rval, radr, rcnt, BYTE n, vals, adrs)
 256              CASE SLONG THEN
 257  27            i := searchl(size, rval, radr, rcnt, BYTE n, vals)
 258              FI
 259  28          setlens(i)
 260  29          replace(cases[k].jump, i)
 261  30          k += 1
 262            OD
 263  31      END gencases
 264        
 265        INTERNAL
 266        
 267          ! The values backwards, then the addresses. !
 268          tableb PROCEDURE (p PBW, n WORD, lab WORD)
 269          LOCAL
 270            k BYTE
 271          ENTRY
 272   1        putob(RNREP)
 273   2        IF n AND 1 = 1 THEN
 274   3          putob(BYTE n + 1)
 275            ELSE
 276   4          putob(BYTE n + 2)
 277            FI
 278   5        putob(RBYTE)
 279   6        k := BYTE n
 280            DO
 281   7          IF k = 0 THEN EXIT FI
 282   8          putob(p^.val)
 283   9          p := INC p
 284  10          k -= 1
 285            OD
 286  11        putob(0)
 287  12        IF n AND 1 <> 1 THEN putob(0) FI
 288  14        putob(RREL)
 289  15        putob(1)
 290  16        putow(labadr(lab))
 291  17        k := BYTE n
 292            DO
 293  18          IF k = 0 THEN EXIT FI
 294  19          p := DEC p
 295  20          putob(RREL)
 296  21          putob(1)
 297  22          putow(labadr(p^.lab))
 298  23          k -= 1
 299            OD
 300  24      END tableb
 301        
 302          tablew PROCEDURE (p PPAIR, n WORD, lab WORD)
 303          LOCAL
 304            k BYTE
 305          ENTRY
 306   1        putob(RNREP)
 307   2        putob(BYTE n + 1)
 308   3        putob(RWORD)
 309   4        k := BYTE n
 310            DO
 311   5          IF k = 0 THEN EXIT FI
 312   6          putow(p^.val)
 313   7          p := INC p
 314   8          k -= 1
 315            OD
 316   9        putow(0)
 317  10        putob(RREL)
 318  11        putob(1)
 319  12        putow(labadr(lab))
 320  13        k := BYTE n
 321            DO
 322  14          IF k = 0 THEN EXIT FI
 323  15          p := DEC p
 324  16          putob(RREL)
 325  17          putob(1)
 326  18          putow(labadr(p^.adr))
 327  19          k -= 1
 328            OD
 329  20      END tablew
 330        
 331          tablel PROCEDURE (p PTRIP, n WORD, lab WORD)
 332          ENTRY
 333            DO
 334   1          IF n = 0 THEN EXIT FI
 335   2          putob(RLONG)
 336   3          putow(p^.hi)
 337   4          putow(p^.lo)
 338   5          putob(RREL)
 339   6          putob(1)
 340   7          putow(labadr(p^.lab))
 341   8          p := INC p
 342   9          n -= 1
 343            OD
 344  10        putob(RLONG)
 345  11        putow(0)
 346  12        putow(0)
 347  13        putob(RREL)
 348  14        putob(1)
 349  15        putow(labadr(lab))
 350  16      END tablel
 351        
 352        GLOBAL
 353        
 354          puttables PROCEDURE
 355          LOCAL
 356            k BYTE
 357            i PINST
 358            o1 POPND
 359            o2 POPND
 360            tag BYTE
 361            n WORD
 362          ENTRY
 363   1        k := 1
 364   2        putob(RSW)
 365   3        putob(0)
 366            DO
 367   4          IF k = ncases THEN EXIT FI
 368   5          i := cases[k].table
 369   6          o1 := operand(i, 1)
 370   7          o2 := operand(i, 2)
 371   8          tag, n := opabs(PADRO o1)
 372   9          IF instsize(i)
 373              CASE SBYTE THEN
 374  10            tableb(tableof(PBW o2), n, cases[k].other)
 375              CASE SWORD THEN
 376  11            tablew(PPAIR tableof(PBW o2), n, cases[k].other)
 377              CASE SLONG THEN
 378  12            tablel(PTRIP tableof(PBW o2), n, cases[k].other)
 379              FI
 380  13          k += 1
 381            OD
 382  14        putob(RSW)
 383  15        putob(1)
 384  16      END puttables
 385        
 386        END casetables
