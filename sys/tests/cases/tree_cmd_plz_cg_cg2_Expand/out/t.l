plzsys 0.00                              
   1        ! Expand.p: /usr/lib/plzcg2 0xc22a..0xcece (PLZ/SYS), its data 0x97bc..0x99a8: operators without code of their own as
   2          others !
   3        
   4        expand MODULE
   5        
   6        CONSTANT
   7          SBYTE := 1
   8          TDATA := 2
   9          SWORD := 3
  10          TEXT := 3
  11          ZLDFLD := 3
  12          TFRAME := 4
  13          ZLDX := 4
  14          ZST := 5
  15          SLONG := 7
  16          ZSTFLD := 7
  17          ZSTX := 8
  18          ZIXA := %0A
  19          ZCLRM := %0B
  20          ZINCM := %0C
  21          ZDECM := %0D
  22          ZINC := %11
  23          ZJM := %1F
  24          ZJMV := %20
  25          ZMOV := %21
  26          ZLDM := %22
  27          ZSTM := %23
  28          ZEQ := %24
  29          ZNE := %29
  30          ZDEC := %3B
  31        
  32        TYPE
  33          PDESC ^DESC
  34          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  35          PSPEC ^SPEC
  36          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  37          PNODE ^NODE
  38          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  39        
  40        EXTERNAL
  41          clearops PROCEDURE
  42          pushval PROCEDURE (PNODE)
  43          newnode PROCEDURE (BYTE WORD WORD) RETURNS (PNODE)
  44          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  45          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  46          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  47          nodetag PROCEDURE (PNODE) RETURNS (BYTE)
  48          nodefirst PROCEDURE (PNODE) RETURNS (BYTE)
  49          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  50          nodeval2 PROCEDURE (PNODE) RETURNS (WORD)
  51          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  52          setsub PROCEDURE (PNODE BYTE)
  53          setson PROCEDURE (PNODE BYTE PNODE)
  54          revcmp1 ARRAY [10 BYTE]
  55        
  56        INTERNAL
  57          sccsid ARRAY [* BYTE] := '@[$]Expand.p%T1.1 11/05/81 12:10:56 - 87wega3.2c.%00'
  58        
  59        INTERNAL
  60        
  61          expand1 PROCEDURE (p PNODE) RETURNS (r PNODE)
  62          LOCAL
  63            k BYTE
  64            q PNODE
  65          ENTRY
  66   1        IF nodeop(p)
  67            CASE ZIXA THEN
  68   2          pushval(son(p, 0))
  69   3          pushval(son(p, 1))
  70   4          q := newnode(0, nodeval(p), 0)
  71   5          q := newnode(%60, 0, 0)
  72   6          r := newnode(%98, 0, 0)
  73            CASE ZLDFLD THEN
  74   7          pushval(son(p, 0))
  75   8          q := newnode(0, nodeval(p), 0)
  76   9          q := newnode(%98, 0, 0)
  77  10          IF nodesize(p)
  78              CASE SWORD THEN
  79  11            k := %0C
  80              CASE SBYTE THEN
  81  12            k := %0D
  82              FI
  83  13          r := newnode(k, 0, 0)
  84            CASE ZSTFLD THEN
  85  14          pushval(son(p, 0))
  86  15          pushval(son(p, 1))
  87  16          q := newnode(0, nodeval(p), 0)
  88  17          q := newnode(%98, 0, 0)
  89  18          IF nodesize(p)
  90              CASE SWORD THEN
  91  19            k := %1C
  92              CASE SBYTE THEN
  93  20            k := %1D
  94              FI
  95  21          r := newnode(k, 0, 0)
  96            CASE ZLDX THEN
  97  22          pushval(son(p, 0))
  98  23          pushval(son(p, 1))
  99  24          IF nodesize(p) = SWORD THEN q := newnode(%99, 1, 0) FI
 100  26          q := newnode(%98, 0, 0)
 101  27          IF nodesize(p)
 102              CASE SWORD THEN
 103  28            k := %0C
 104              CASE SBYTE THEN
 105  29            k := %0D
 106              FI
 107  30          r := newnode(k, 0, 0)
 108            CASE ZSTX THEN
 109  31          pushval(son(p, 0))
 110  32          pushval(son(p, 1))
 111  33          pushval(son(p, 2))
 112  34          IF nodesize(p) = SWORD THEN q := newnode(%99, 1, 0) FI
 113  36          q := newnode(%98, 0, 0)
 114  37          IF nodesize(p)
 115              CASE SWORD THEN
 116  38            k := %1C
 117              CASE SBYTE THEN
 118  39            k := %1D
 119              FI
 120  40          r := newnode(k, 0, 0)
 121            CASE ZST THEN
 122  41          pushval(son(p, 0))
 123  42          IF nodetag(p)
 124              CASE TDATA THEN
 125  43            k := %23
 126              CASE TEXT THEN
 127  44            k := %24
 128              CASE TFRAME THEN
 129  45            k := %25
 130              FI
 131  46          q := newnode(k, nodeval(p), 0)
 132  47          IF nodesize(p)
 133              CASE SWORD THEN
 134  48            k := %1C
 135              CASE SBYTE THEN
 136  49            k := %1D
 137              CASE SLONG THEN
 138  50            k := %1E
 139              FI
 140  51          r := newnode(k, 0, 0)
 141            CASE ZINC THEN
 142  52          pushval(son(p, 0))
 143  53          IF nodesub(p)
 144              CASE ZINC THEN
 145  54            q := newnode(0, nodeval(p) + 0, 0)
 146              CASE ZDEC THEN
 147  55            q := newnode(0, 0 - nodeval(p), 0)
 148              FI
 149  56          r := newnode(%A8, 0, 0)
 150            FI
 151  57        clearops
 152  58      END expand1
 153        
 154          expand2 PROCEDURE (p PNODE) RETURNS (r PNODE)
 155          LOCAL
 156            k BYTE
 157            q PNODE
 158          ENTRY
 159   1        IF nodeop(p)
 160            CASE ZINCM THEN
 161   2          q := newnode(0, 1, 0)
 162   3          IF nodetag(p)
 163              CASE TDATA THEN
 164   4            k := %23
 165              CASE TEXT THEN
 166   5            k := %24
 167              CASE TFRAME THEN
 168   6            k := %25
 169              FI
 170   7          q := newnode(k, nodeval(p), 0)
 171   8          IF nodesize(p)
 172              CASE SWORD THEN
 173   9            k := %39
 174              CASE SBYTE THEN
 175  10            k := %3A
 176              FI
 177  11          r := newnode(k, 0, 0)
 178            CASE ZDECM THEN
 179  12          q := newnode(0, 1, 0)
 180  13          IF nodetag(p)
 181              CASE TDATA THEN
 182  14            k := %23
 183              CASE TEXT THEN
 184  15            k := %24
 185              CASE TFRAME THEN
 186  16            k := %25
 187              FI
 188  17          q := newnode(k, nodeval(p), 0)
 189  18          IF nodesize(p)
 190              CASE SWORD THEN
 191  19            k := %3B
 192              CASE SBYTE THEN
 193  20            k := %3C
 194              FI
 195  21          r := newnode(k, 0, 0)
 196            CASE ZCLRM THEN
 197  22          q := newnode(0, 0, 0)
 198  23          IF nodetag(p)
 199              CASE TDATA THEN
 200  24            k := %23
 201              CASE TEXT THEN
 202  25            k := %24
 203              CASE TFRAME THEN
 204  26            k := %25
 205              FI
 206  27          q := newnode(k, nodeval(p), 0)
 207  28          IF nodesize(p)
 208              CASE SWORD THEN
 209  29            k := %1C
 210              CASE SBYTE THEN
 211  30            k := %1D
 212              FI
 213  31          r := newnode(k, 0, 0)
 214            FI
 215  32        clearops
 216  33      END expand2
 217        
 218          ! ZLDM, ZSTM, ZMOV of 1, 2 or 4 bytes: simple loads and stores. !
 219          expand3 PROCEDURE (p PNODE) RETURNS (r PNODE)
 220          LOCAL
 221            k BYTE
 222            q PNODE
 223          ENTRY
 224   1        IF nodeop(p)
 225            CASE ZLDM THEN
 226   2          pushval(son(p, 0))
 227   3          IF nodeval(p)
 228              CASE 1 THEN
 229   4            k := %0D
 230              CASE 2 THEN
 231   5            k := %0C
 232              CASE 4 THEN
 233   6            k := %0E
 234              FI
 235   7          r := newnode(k, 0, 0)
 236            CASE ZSTM THEN
 237   8          pushval(son(p, 0))
 238   9          pushval(son(p, 1))
 239  10          IF nodeval(p)
 240              CASE 1 THEN
 241  11            k := %1D
 242              CASE 2 THEN
 243  12            k := %1C
 244              CASE 4 THEN
 245  13            k := %1E
 246              FI
 247  14          r := newnode(k, 0, 0)
 248            CASE ZMOV THEN
 249  15          pushval(son(p, 0))
 250  16          IF nodeval(p)
 251              CASE 1 THEN
 252  17            k := %0D
 253              CASE 2 THEN
 254  18            k := %0C
 255              CASE 4 THEN
 256  19            k := %0E
 257              FI
 258  20          q := newnode(k, 0, 0)
 259  21          pushval(son(p, 1))
 260  22          IF nodeval(p)
 261              CASE 1 THEN
 262  23            k := %1D
 263              CASE 2 THEN
 264  24            k := %1C
 265              CASE 4 THEN
 266  25            k := %1E
 267              FI
 268  26          r := newnode(k, 0, 0)
 269            FI
 270  27        clearops
 271  28      END expand3
 272        
 273          expand4 PROCEDURE (p PNODE) RETURNS (r PNODE)
 274          LOCAL
 275            k BYTE
 276            q PNODE
 277          ENTRY
 278   1        IF nodeop(p)
 279            CASE ZJMV THEN
 280   2          pushval(son(p, 0))
 281   3          pushval(son(p, 1))
 282   4          IF nodesub(p)
 283              CASE ZEQ THEN
 284   5            IF nodeval2(p)
 285                CASE 1 THEN
 286   6              k := %9D
 287                CASE 2 THEN
 288   7              k := %9E
 289                CASE 4 THEN
 290   8              k := %9F
 291                FI
 292              CASE ZNE THEN
 293   9            IF nodeval2(p)
 294                CASE 1 THEN
 295  10              k := %A0
 296                CASE 2 THEN
 297  11              k := %A1
 298                CASE 4 THEN
 299  12              k := %A2
 300                ELSE
 301                FI
 302              FI
 303  13          r := newnode(k, nodeval(p), 0)
 304            CASE ZJM THEN
 305  14          pushval(son(p, 0))
 306  15          IF nodeval2(p)
 307              CASE 1 THEN
 308  16            k := %0D
 309              CASE 2 THEN
 310  17            k := %0C
 311              CASE 4 THEN
 312  18            k := %0E
 313              FI
 314  19          q := newnode(k, 0, 0)
 315  20          pushval(son(p, 1))
 316  21          q := newnode(k, 0, 0)
 317  22          IF nodesub(p)
 318              CASE ZEQ THEN
 319  23            IF nodeval2(p)
 320                CASE 1 THEN
 321  24              k := %9D
 322                CASE 2 THEN
 323  25              k := %9E
 324                CASE 4 THEN
 325  26              k := %9F
 326                FI
 327              CASE ZNE THEN
 328  27            IF nodeval2(p)
 329                CASE 1 THEN
 330  28              k := %A0
 331                CASE 2 THEN
 332  29              k := %A1
 333                CASE 4 THEN
 334  30              k := %A2
 335                ELSE
 336                FI
 337              FI
 338  31          r := newnode(k, nodeval(p), 0)
 339            FI
 340  32        clearops
 341  33      END expand4
 342        
 343        GLOBAL
 344        
 345          expand PROCEDURE (p PNODE) RETURNS (r PNODE)
 346          LOCAL
 347            k BYTE
 348            u1 WORD
 349          ENTRY
 350   1        k := 0
 351            DO
 352   2          IF son(p, k) = NIL THEN EXIT FI
 353   3          setson(p, k, expand(son(p, k)))
 354   4          k += 1
 355            OD
 356   5        IF nodeop(p)
 357            CASE ZLDFLD ZLDX ZST ZSTFLD ZSTX ZIXA ZINC THEN
 358   6          r := expand1(p)
 359            CASE ZCLRM ZINCM ZDECM THEN
 360   7          r := expand2(p)
 361            CASE ZLDM ZSTM ZMOV THEN
 362   8          IF nodeval(p)
 363              CASE 1 2 4 THEN
 364   9            r := expand3(p)
 365              ELSE
 366  10            r := p
 367              FI
 368            CASE ZJM ZJMV THEN
 369  11          IF nodeval2(p)
 370              CASE 1 2 4 THEN
 371  12            r := expand4(p)
 372              ELSE
 373  13            r := p
 374              FI
 375            ELSE
 376  14          r := p
 377            FI
 378  15      END expand
 379        
 380          order4 PROCEDURE (p PNODE, o1 PDESC, s1 PSPEC, o2 PDESC, s2 PSPEC) RETURNS (r1 PDESC, t1 PSPEC, r2 PDESC, t2 PSPEC)
 381          ENTRY
 382   1        IF nodefirst(p) = 1 THEN
 383   2          r1 := o1
 384   3          r2 := o2
 385   4          t1 := s1
 386   5          t2 := s2
 387            ELSE
 388   6          r1 := o2
 389   7          r2 := o1
 390   8          t1 := s2
 391   9          t2 := s1
 392            FI
 393  10      END order4
 394        
 395          orderspec PROCEDURE (p PNODE, s1 PSPEC, s2 PSPEC) RETURNS (t1 PSPEC, t2 PSPEC)
 396          ENTRY
 397   1        IF nodefirst(p) = 1 THEN
 398   2          t1 := s1
 399   3          t2 := s2
 400            ELSE
 401   4          t1 := s2
 402   5          t2 := s1
 403            FI
 404   6      END orderspec
 405        
 406          orderdesc PROCEDURE (p PNODE, o1 PDESC, o2 PDESC) RETURNS (r1 PDESC, r2 PDESC)
 407          ENTRY
 408   1        IF nodefirst(p) = 1 THEN
 409   2          r1 := o1
 410   3          r2 := o2
 411            ELSE
 412   4          r1 := o2
 413   5          r2 := o1
 414            FI
 415   6      END orderdesc
 416        
 417          orderspc2 PROCEDURE (p PNODE, s1 PSPEC, s2 PSPEC) RETURNS (t1 PSPEC, t2 PSPEC)
 418          ENTRY
 419   1        IF nodefirst(p) = 1 THEN
 420   2          t1 := s1
 421   3          t2 := s2
 422            ELSE
 423   4          t1 := s2
 424   5          t2 := s1
 425            FI
 426   6      END orderspc2
 427        
 428        INTERNAL
 429        
 430          revcomp1 PROCEDURE (p PNODE)
 431          LOCAL
 432            op BYTE
 433          ENTRY
 434   1        op := nodesub(p)
 435   2        op := revcmp1[op - %24]
 436   3        setsub(p, op)
 437   4      END revcomp1
 438        
 439          swapson1 PROCEDURE (p PNODE)
 440          LOCAL
 441            q PNODE
 442          ENTRY
 443   1        q := son(p, 0)
 444   2        setson(p, 0, son(p, 1))
 445   3        setson(p, 1, q)
 446   4      END swapson1
 447        
 448        END expand
