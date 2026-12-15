plzsys 0.00                              
   1        ! Inst.p: /usr/lib/plzcg3 0x4302..0x4dc6 (PLZ/SYS), its data 0x6586..0x6710: the records of the instructions and their
   2          operands; the kind (M...) says which record an operand is !
   3        
   4        inst MODULE
   5        
   6        CONSTANT
   7          TNONE := 0
   8          MIMM := 1
   9          SBYTE := 1
  10          MREG := 2
  11          MIR := 3
  12          SWORD := 3
  13          MDA := 4
  14          MX := 5
  15          MBA := 6
  16          MBX := 7
  17          SLONG := 7
  18          MLAB := 9
  19          MRA := %0A
  20          MIMMS := %0B
  21          MCC := %0C
  22          MSX := %0D
  23        
  24        TYPE
  25          PB ^BYTE
  26          PINST ^INST
  27          POPND ^OPND
  28          OPND RECORD [kind BYTE]
  29          PREGO ^REGO
  30          REGO RECORD [kind BYTE reg BYTE]
  31          PADRO ^ADRO
  32          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  33          PIDXO ^IDXO
  34          IDXO RECORD [kind BYTE reg BYTE tag BYTE off WORD atag BYTE val WORD]
  35          PRXO ^RXO
  36          RXO RECORD [kind BYTE base BYTE index BYTE]
  37          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  38          PBW ^BW
  39          BW RECORD [val BYTE lab WORD]
  40        
  41        EXTERNAL
  42          alloc PROCEDURE (WORD BYTE) RETURNS (PREGO)
  43          opnds PROCEDURE (BYTE) RETURNS (BYTE)
  44        
  45        INTERNAL
  46          sccsid ARRAY [* BYTE] := '@[$]Inst.p%T1.1 11/05/81 12:41:56 - 87wega3.2c.%00'
  47          y65B5 ARRAY [51 BYTE]
  48          regs ARRAY [16 REGO] := [[2 0] [2 1] [2 ...] [2 3] [2 4] [2 5] [2 6] [2 7] [2 8] [2 9] [2 %0A] [2 %0B] [2 %0C] [2
  49              %0D] [2 %0E] [2 %0F]]  ! the operands of the 16 registers !
  50        
  51        GLOBAL
  52        
  53          instop PROCEDURE (i PINST) RETURNS (op BYTE)
  54          ENTRY
  55   1        op := i^.op
  56   2      END instop
  57        
  58          instsize PROCEDURE (i PINST) RETURNS (size BYTE)
  59          ENTRY
  60   1        size := i^.size
  61   2      END instsize
  62        
  63          instlen PROCEDURE (i PINST) RETURNS (len BYTE)
  64          ENTRY
  65   1        len := i^.len
  66   2      END instlen
  67        
  68          nextinst PROCEDURE (i PINST) RETURNS (next PINST)
  69          ENTRY
  70   1        next := i^.next
  71   2      END nextinst
  72        
  73        INTERNAL
  74        
  75          previnst PROCEDURE (i PINST) RETURNS (prev PINST)
  76          ENTRY
  77   1        prev := i^.prev
  78   2      END previnst
  79        
  80        GLOBAL
  81        
  82          ! From 1. !
  83          operand PROCEDURE (i PINST, k BYTE) RETURNS (o POPND)
  84          ENTRY
  85   1        IF opnds(i^.op) >= k THEN
  86   2          o := i^.opnds[k - 1]
  87            ELSE
  88   3          o := NIL
  89            FI
  90   4      END operand
  91        
  92        INTERNAL
  93        
  94          setinstop PROCEDURE (i PB, op BYTE)
  95          ENTRY
  96   1        i^ := op
  97   2      END setinstop
  98        
  99          setisize PROCEDURE (i PINST, size BYTE)
 100          ENTRY
 101   1        i^.size := size
 102   2      END setisize
 103        
 104        GLOBAL
 105        
 106          setlen PROCEDURE (i PINST, len BYTE)
 107          ENTRY
 108   1        i^.len := len
 109   2      END setlen
 110        
 111        INTERNAL
 112        
 113          setnext PROCEDURE (i PINST, next PINST)
 114          ENTRY
 115   1        i^.next := next
 116   2      END setnext
 117        
 118          setprev PROCEDURE (i PINST, prev PINST)
 119          ENTRY
 120   1        i^.prev := prev
 121   2      END setprev
 122        
 123        GLOBAL
 124        
 125          setopnd PROCEDURE (i PINST, k BYTE, o POPND)
 126          ENTRY
 127   1        IF opnds(i^.op) >= k THEN i^.opnds[k - 1] := o FI
 128   3      END setopnd
 129        
 130          regopnd PROCEDURE (reg BYTE) RETURNS (o PREGO)
 131          ENTRY
 132   1        o := #regs[reg]
 133   2      END regopnd
 134        
 135          newopnd PROCEDURE (kind BYTE) RETURNS (o PREGO)
 136          LOCAL
 137            pr PREGO
 138            pi PIDXO
 139            pa PADRO
 140            px PRXO
 141          ENTRY
 142   1        IF kind
 143            CASE MIR THEN
 144   2          pr := alloc(2, 3)
 145   3          pr^.reg := 0
 146   4          o := pr
 147            CASE MIMM MDA MRA MLAB MCC MIMMS THEN
 148   5          pa := PADRO alloc(8, 3)
 149   6          pa^.tag := TNONE
 150   7          pa^.atag := TNONE
 151   8          o := PREGO pa
 152            CASE MX MSX MBA THEN
 153   9          pi := PIDXO alloc(%0A, 3)
 154  10          pi^.reg := 0
 155  11          pi^.tag := TNONE
 156  12          pi^.atag := TNONE
 157  13          o := PREGO pi
 158            CASE MBX THEN
 159  14          px := PRXO alloc(3, 3)
 160  15          px^.index := 0
 161  16          px^.base := 0
 162  17          o := PREGO px
 163            ELSE
 164  18          o := NIL
 165            FI
 166  19        o^.kind := kind
 167  20      END newopnd
 168        
 169          opkind PROCEDURE (o PADRO) RETURNS (kind BYTE)
 170          ENTRY
 171   1        kind := o^.kind
 172   2      END opkind
 173        
 174          opreg PROCEDURE (o PREGO) RETURNS (reg BYTE)
 175          LOCAL
 176            pr PREGO
 177            pi PIDXO
 178            px PRXO
 179          ENTRY
 180   1        IF o^.kind
 181            CASE MREG MIR THEN
 182   2          pr := o
 183   3          reg := pr^.reg
 184            CASE MX MSX THEN
 185   4          pi := PIDXO o
 186   5          reg := pi^.reg
 187            CASE MBX THEN
 188   6          px := PRXO o
 189   7          reg := px^.index
 190            ELSE
 191   8          reg := 0
 192            FI
 193   9      END opreg
 194        
 195          opbase PROCEDURE (o PRXO) RETURNS (reg BYTE)
 196          LOCAL
 197            px PRXO
 198            pi PIDXO
 199          ENTRY
 200   1        IF o^.kind
 201            CASE MBX THEN
 202   2          px := o
 203   3          reg := px^.base
 204            CASE MBA THEN
 205   4          pi := PIDXO o
 206   5          reg := pi^.reg
 207            ELSE
 208   6          reg := 0
 209            FI
 210   7      END opbase
 211        
 212          ! The part that is relocated. !
 213          oprel PROCEDURE (o PADRO) RETURNS (tag BYTE, off WORD)
 214          LOCAL
 215            pa PADRO
 216            pi PIDXO
 217          ENTRY
 218   1        IF o^.kind
 219            CASE MIMM MDA MRA MLAB THEN
 220   2          pa := o
 221   3          tag := pa^.tag
 222   4          IF tag <> TNONE THEN
 223   5            off := pa^.off
 224              ELSE
 225   6            off := 0
 226              FI
 227            CASE MX MSX MBA THEN
 228   7          pi := PIDXO o
 229   8          tag := pi^.tag
 230   9          IF tag <> TNONE THEN
 231  10            off := pi^.off
 232              ELSE
 233  11            off := 0
 234              FI
 235            ELSE
 236  12          tag := TNONE
 237  13          off := 0
 238            FI
 239  14      END oprel
 240        
 241          oprelof PROCEDURE (o PADRO) RETURNS (off WORD)
 242          LOCAL
 243            pa PADRO
 244            pi PIDXO
 245            tag BYTE
 246          ENTRY
 247   1        IF o^.kind
 248            CASE MIMM MDA MRA MLAB THEN
 249   2          pa := o
 250   3          tag := pa^.tag
 251   4          IF tag <> TNONE THEN
 252   5            off := pa^.off
 253              ELSE
 254   6            off := 0
 255              FI
 256            CASE MX MSX MBA THEN
 257   7          pi := PIDXO o
 258   8          tag := pi^.tag
 259   9          IF tag <> TNONE THEN
 260  10            off := pi^.off
 261              ELSE
 262  11            off := 0
 263              FI
 264            ELSE
 265  12          off := 0
 266            FI
 267  13      END oprelof
 268        
 269          ! The constant part. !
 270          opabs PROCEDURE (o PADRO) RETURNS (tag BYTE, val WORD)
 271          LOCAL
 272            pa PADRO
 273            pi PIDXO
 274          ENTRY
 275   1        IF o^.kind
 276            CASE MIMM MDA MRA MLAB MCC MIMMS THEN
 277   2          pa := o
 278   3          tag := pa^.atag
 279   4          IF tag <> TNONE THEN
 280   5            val := pa^.val
 281              ELSE
 282   6            val := 0
 283              FI
 284            CASE MX MSX MBA THEN
 285   7          pi := PIDXO o
 286   8          tag := pi^.atag
 287   9          IF tag <> TNONE THEN
 288  10            val := pi^.val
 289              ELSE
 290  11            val := 0
 291              FI
 292            ELSE
 293  12          tag := TNONE
 294  13          val := 0
 295            FI
 296  14      END opabs
 297        
 298          opabsval PROCEDURE (o PADRO) RETURNS (val WORD)
 299          LOCAL
 300            pa PADRO
 301            pi PIDXO
 302            tag BYTE
 303          ENTRY
 304   1        IF o^.kind
 305            CASE MIMM MDA MRA MLAB MCC MIMMS THEN
 306   2          pa := o
 307   3          tag := pa^.atag
 308   4          IF tag <> TNONE THEN
 309   5            val := pa^.val
 310              ELSE
 311   6            val := 0
 312              FI
 313            CASE MX MSX MBA THEN
 314   7          pi := PIDXO o
 315   8          tag := pi^.atag
 316   9          IF tag <> TNONE THEN
 317  10            val := pi^.val
 318              ELSE
 319  11            val := 0
 320              FI
 321            ELSE
 322  12          val := 0
 323            FI
 324  13      END opabsval
 325        
 326          setkind PROCEDURE (o PREGO, kind BYTE)
 327          ENTRY
 328   1        o^.kind := kind
 329   2      END setkind
 330        
 331          setopreg PROCEDURE (o PREGO, reg BYTE)
 332          LOCAL
 333            pr PREGO
 334            pi PIDXO
 335            px PRXO
 336          ENTRY
 337   1        IF o^.kind
 338            CASE MIR THEN
 339   2          pr := o
 340   3          pr^.reg := reg
 341            CASE MX MSX THEN
 342   4          pi := PIDXO o
 343   5          pi^.reg := reg
 344            CASE MBX THEN
 345   6          px := PRXO o
 346   7          px^.index := reg
 347            FI
 348   8      END setopreg
 349        
 350          setopbas PROCEDURE (o PRXO, reg BYTE)
 351          LOCAL
 352            px PRXO
 353            pi PIDXO
 354          ENTRY
 355   1        IF o^.kind
 356            CASE MBX THEN
 357   2          px := o
 358   3          px^.base := reg
 359            CASE MBA THEN
 360   4          pi := PIDXO o
 361   5          pi^.reg := reg
 362            FI
 363   6      END setopbas
 364        
 365          setoprel PROCEDURE (o PADRO, tag BYTE, off WORD)
 366          LOCAL
 367            pa PADRO
 368            pi PIDXO
 369          ENTRY
 370   1        IF o^.kind
 371            CASE MIMM MDA MRA MLAB THEN
 372   2          pa := o
 373   3          pa^.tag := tag
 374   4          pa^.off := off
 375            CASE MX MSX MBA THEN
 376   5          pi := PIDXO o
 377   6          pi^.tag := tag
 378   7          pi^.off := off
 379            FI
 380   8      END setoprel
 381        
 382          setopabs PROCEDURE (o PADRO, tag BYTE, val WORD)
 383          LOCAL
 384            pa PADRO
 385            pi PIDXO
 386          ENTRY
 387   1        IF o^.kind
 388            CASE MIMM MDA MRA MLAB MCC MIMMS THEN
 389   2          pa := o
 390   3          pa^.atag := tag
 391   4          pa^.val := val
 392            CASE MX MSX MBA THEN
 393   5          pi := PIDXO o
 394   6          pi^.atag := tag
 395   7          pi^.val := val
 396            FI
 397   8      END setopabs
 398        
 399        INTERNAL
 400        
 401          tabsize PROCEDURE (size BYTE, n WORD) RETURNS (len WORD)
 402          ENTRY
 403   1        IF size
 404            CASE SBYTE THEN
 405   2          len := 4 * n
 406            CASE SWORD THEN
 407   3          len := 4 * n
 408            CASE SLONG THEN
 409   4          len := n * 6
 410            FI
 411   5      END tabsize
 412        
 413        GLOBAL
 414        
 415          newtable PROCEDURE (size BYTE, n WORD) RETURNS (p PREGO)
 416          LOCAL
 417            u1 WORD
 418          ENTRY
 419   1        p := alloc(tabsize(size, n), 3)
 420   2      END newtable
 421        
 422          tableof PROCEDURE (o PBW) RETURNS (p PBW)
 423          ENTRY
 424   1        p := o
 425   2      END tableof
 426        
 427          ! The instruction i replaced by those of list. !
 428          replace PROCEDURE (i PINST, list PINST)
 429          LOCAL
 430            before PINST
 431            after PINST
 432          ENTRY
 433   1        before := i^.prev
 434   2        after := i^.next
 435   3        before^.next := list
 436   4        list^.prev := before
 437            DO
 438   5          IF list^.next = NIL THEN EXIT FI
 439   6          list := list^.next
 440            OD
 441   7        list^.next := after
 442   8        after^.prev := list
 443   9      END replace
 444        
 445          ! r: the one before it. !
 446          remove PROCEDURE (i PINST) RETURNS (r PINST)
 447          LOCAL
 448            after PINST
 449          ENTRY
 450   1        r := i^.prev
 451   2        after := i^.next
 452   3        r^.next := after
 453   4        after^.prev := r
 454   5      END remove
 455        
 456          linkinst PROCEDURE (i PINST, next PINST)
 457          ENTRY
 458   1        i^.next := next
 459   2        next^.prev := i
 460   3      END linkinst
 461        
 462        END inst
