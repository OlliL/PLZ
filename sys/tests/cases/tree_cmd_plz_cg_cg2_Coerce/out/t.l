plzsys 0.00                              
   1        ! Coerce.p: /usr/lib/plzcg2 0x4120..0x5922 (PLZ/SYS), its data 0x63ea..0x65da: from where a value is (descriptor) to
   2          where it is wanted (specification) !
   3        
   4        coerce MODULE
   5        
   6        CONSTANT
   7          IADD := 0
   8          RHIGH := 0
   9          SNONE := 0
  10          WREG := 0
  11          MIMM := 1
  12          SBYTE := 1
  13          TABS := 1
  14          MREG := 2
  15          MIR := 3
  16          SWORD := 3
  17          TFRAME := 4
  18          MX := 5
  19          MBA := 6
  20          MBX := 7
  21          SLONG := 7
  22          MSTK := 8
  23          ILD := %0E
  24          ILDA := %0F
  25          SQUAD := %0F
  26          ILDK := %12
  27          ILDM := %13
  28          IPOP := %18
  29          IPUSH := %19
  30          IPUSHI := %1A
  31          IST := %20
  32          RWHOLE := %20
  33          ILDIR := %2B
  34          RLOHALF := %40
  35        
  36        TYPE
  37          PDESC ^DESC
  38          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  39          PSPEC ^SPEC
  40          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  41        
  42        EXTERNAL
  43          fatal PROCEDURE (BYTE)
  44          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  45          gen2raw PROCEDURE (BYTE BYTE PDESC PDESC)
  46          gen4raw PROCEDURE (BYTE BYTE PDESC PDESC PDESC PDESC)
  47          fits PROCEDURE (WORD PSPEC) RETURNS (BYTE)
  48          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  49          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  50          dmem PROCEDURE (PDESC) RETURNS (BYTE)
  51          dbase PROCEDURE (PDESC) RETURNS (WORD)
  52          dreg PROCEDURE (PDESC) RETURNS (WORD)
  53          dindex PROCEDURE (PDESC) RETURNS (WORD)
  54          setmode PROCEDURE (PDESC BYTE)
  55          setsize PROCEDURE (PDESC BYTE)
  56          setmem PROCEDURE (PDESC BYTE)
  57          settag PROCEDURE (PDESC BYTE WORD)
  58          setreg PROCEDURE (PDESC WORD)
  59          setbase PROCEDURE (PDESC WORD)
  60          setindex PROCEDURE (PDESC WORD)
  61          setatag PROCEDURE (PDESC BYTE)
  62          setval PROCEDURE (PDESC WORD)
  63          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  64          freedesc PROCEDURE (PDESC)
  65          movesp PROCEDURE (WORD)
  66          findreg PROCEDURE (BYTE BYTE BYTE) RETURNS (WORD)
  67          isfreereg PROCEDURE (WORD) RETURNS (BYTE)
  68          usereg PROCEDURE (WORD BYTE)
  69          freereg PROCEDURE (WORD)
  70          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  71          regsize PROCEDURE (WORD) RETURNS (BYTE)
  72          sharebits PROCEDURE (WORD WORD) RETURNS (BYTE)
  73          bytereg PROCEDURE (WORD) RETURNS (WORD)
  74          notedreg PROCEDURE (PDESC) RETURNS (PDESC)
  75          larger PROCEDURE (BYTE BYTE) RETURNS (BYTE)
  76          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  77          freespec PROCEDURE (PSPEC)
  78          swant PROCEDURE (PSPEC) RETURNS (BYTE)
  79          ssize PROCEDURE (PSPEC) RETURNS (BYTE)
  80          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  81          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  82          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  83          sreg PROCEDURE (PSPEC) RETURNS (WORD)
  84          soff PROCEDURE (PSPEC) RETURNS (WORD)
  85          slen PROCEDURE (PSPEC) RETURNS (WORD)
  86          adddepth PROCEDURE (INTEGER)
  87          segment BYTE
  88          adrsize BYTE
  89          idxsize BYTE
  90          regsp WORD
  91          regspo WORD
  92          dframe DESC
  93          dstack DESC
  94          dconst DESC
  95          dzero DESC
  96          dimm3 DESC
  97          slong SPEC
  98          sword SPEC
  99          sbyte SPEC
 100        
 101        INTERNAL
 102          sccsid ARRAY [* BYTE] := '@[$]/plz/cg/cg2/Coerce.p%T1.2 02/07/82 11:06:43 - 87wega3.2c.%00'
 103          ! what coerce does: by what is wanted (W...), mem and mode (M...) of the descriptor !
 104          actions ARRAY [10 ARRAY [2 ARRAY [9 BYTE]]] := [[[1 2 6 %0F 3 3 3 3 1] [1 1 1 2 2 2 2 2 9]] [[1 ...] ...] [[1 0 6
 105              %0F 3 3 3 3 1] [1 1 1 %10 %10 %10 2 2 9]] [[1 1 7 0 0 0 %0E %0E 1] [1 1 1 8 8 8 8 8 %0A]] [[1 0 6 %0F 3 3 3 3
 106              1] [1 1 1 %10 %10 %10 %10 %10 9]] [[1 1 7 0 0 0 0 0 1] [1 1 1 8 8 8 8 8 %0A]] [[1 4 4 4 5 5 5 5 1] [1 1 1 %0C
 107              %0C %0C %0D %0D 0]] [[1 0 6 %0F 3 3 3 3 1] [1 1 1 2 2 2 2 2 %0B]] [[1 %16 %16 %16 %15 %15 %15 %15 1] [1 1 1 %16
 108              %16 %16 %16 %16 %11]] [[1 %17 %17 %17 %18 %18 %18 %18 1] [1 1 1 %19 %19 %19 %1A %1A %12]]]
 109        
 110        INTERNAL
 111        
 112          lowpart PROCEDURE (reg WORD, size BYTE) RETURNS (r WORD)
 113          LOCAL
 114            sz BYTE
 115          ENTRY
 116   1        sz := regsize(reg)
 117   2        r := reg
 118            DO
 119   3          IF sz <= size THEN EXIT FI
 120   4          r := related(r, RLOHALF)
 121   5          sz := regsize(r)
 122            OD
 123   6      END lowpart
 124        
 125          takereg PROCEDURE (s PSPEC) RETURNS (reg WORD)
 126          ENTRY
 127   1        reg := findreg(larger(ssize(s), smin(s)), sbyter(s), snot0(s))
 128   2        IF reg = 0 THEN fatal(56) FI
 129   4        IF smin(s) > ssize(s) THEN reg := lowpart(reg, ssize(s)) FI
 130   6        usereg(reg, 0)
 131   7      END takereg
 132        
 133          ! The register of the address can be used again. !
 134          ownreg PROCEDURE (o PDESC) RETURNS (reg WORD)
 135          ENTRY
 136   1        reg := dbase(o)
 137   2        IF reg = 0 ORIF isfreereg(reg) = 0 THEN reg := 0 FI
 138   4        IF reg = 0 ANDIF adrsize = idxsize THEN
 139   5          reg := dindex(o)
 140   6          IF reg = 0 ORIF isfreereg(reg) = 0 THEN reg := 0 FI
 141            FI
 142   8      END ownreg
 143        
 144          takeadrreg PROCEDURE (o PDESC, s PSPEC) RETURNS (reg WORD)
 145          ENTRY
 146   1        reg := ownreg(o)
 147   2        IF fits(reg, s) = 0 THEN reg := 0 FI
 148   4        IF reg = 0 THEN reg := findreg(adrsize, sbyter(s), snot0(s)) FI
 149   6        IF reg = 0 THEN fatal(56) FI
 150   8        usereg(reg, 0)
 151   9      END takeadrreg
 152        
 153        GLOBAL
 154        
 155          ! A new register. !
 156          regdesc PROCEDURE (s PSPEC) RETURNS (r PDESC)
 157          LOCAL
 158            reg WORD
 159          ENTRY
 160   1        reg := takereg(s)
 161   2        r := newdesc(MREG, ssize(s))
 162   3        setreg(r, reg)
 163   4      END regdesc
 164        
 165        INTERNAL
 166        
 167          isfree PROCEDURE (reg WORD, s PSPEC) RETURNS (yes BYTE)
 168          LOCAL
 169            min BYTE
 170          ENTRY
 171   1        yes := 0
 172   2        min := smin(s)
 173   3        IF min
 174            CASE SNONE THEN
 175   4          yes := 1
 176            CASE SBYTE SWORD SLONG SQUAD THEN
 177              DO
 178   5            IF reg = 0 THEN RETURN FI
 179   6            IF regsize(reg) = min THEN EXIT FI
 180   7            reg := related(reg, RHIGH)
 181   8            reg := related(reg, RWHOLE)
 182              OD
 183   9          IF isfreereg(reg) = 1 THEN yes := 1 FI
 184            FI
 185  11      END isfree
 186        
 187          toreg PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 188          ENTRY
 189   1        IF fits(dreg(o), s) <> 1 ORIF isfree(dreg(o), s) <> 1 THEN
 190   2          r := regdesc(s)
 191   3          gen2(ILD, ssize(s), r, o)
 192   4          freedesc(o)
 193            ELSE
 194   5          r := o
 195            FI
 196   6      END toreg
 197        
 198        GLOBAL
 199        
 200          ! From a register with an address to the place it points to. !
 201          toind PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 202          ENTRY
 203   1        IF regsize(dreg(o)) = adrsize THEN
 204   2          r := newdesc(MIR, adrsize)
 205   3          setbase(r, dreg(o))
 206            ELSE
 207   4          fatal(57)
 208            FI
 209   5        freedesc(o)
 210   6      END toind
 211        
 212        INTERNAL
 213        
 214          toadr PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 215          ENTRY
 216   1        r := newdesc(MREG, adrsize)
 217   2        setreg(r, dbase(o))
 218   3        freedesc(o)
 219   4      END toadr
 220        
 221          topush PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 222          LOCAL
 223            reg WORD
 224            u1 WORD
 225          ENTRY
 226   1        IF dmode(o) = MIR ANDIF dmem(o) = 0 THEN o := toadr(o, s) FI
 227   3        IF dmode(o) = MREG ANDIF dsize(o) = SBYTE THEN
 228   4          o := toreg(o, #sbyte)
 229   5          reg := dreg(o)
 230   6          reg := related(reg, RWHOLE)
 231   7          setreg(o, reg)
 232   8          setsize(o, SWORD)
 233            FI
 234   9        IF dmode(o)
 235            CASE MIMM THEN
 236  10          gen2(IPUSHI, SWORD, #dstack, o)
 237  11          IF dsize(o) = SLONG THEN gen2(IPUSHI, SWORD, #dstack, #dzero) FI
 238            ELSE
 239  13          gen2(IPUSH, dsize(o), #dstack, o)
 240            FI
 241  14        IF dsize(o)
 242            CASE SBYTE SWORD THEN
 243  15          adddepth(2)
 244            CASE SLONG THEN
 245  16          adddepth(4)
 246            FI
 247  17        r := NIL
 248  18        freedesc(o)
 249  19      END topush
 250        
 251        GLOBAL
 252        
 253          ! From the notes or by LD. !
 254          load PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 255          LOCAL
 256            o2 PDESC
 257          ENTRY
 258   1        o2 := notedreg(o)
 259   2        IF o2 = o THEN
 260   3          r := regdesc(s)
 261   4          gen2(ILD, ssize(s), r, o2)
 262   5          freedesc(o2)
 263            ELSE
 264   6          IF isfreereg(dreg(o2)) = 0 THEN
 265   7            r := regdesc(s)
 266   8            gen2(ILD, ssize(s), r, o2)
 267   9            freedesc(o2)
 268              ELSE
 269  10            r := toreg(o2, s)
 270              FI
 271            FI
 272  11      END load
 273        
 274        INTERNAL
 275        
 276          ! LDA !
 277          loadadr PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 278          LOCAL
 279            reg WORD
 280          ENTRY
 281   1        reg := takeadrreg(o, s)
 282   2        r := newdesc(MREG, adrsize)
 283   3        setreg(r, reg)
 284   4        gen2(ILDA, SNONE, r, o)
 285   5        freedesc(o)
 286   6      END loadadr
 287        
 288          fromnote PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 289          ENTRY
 290   1        r := notedreg(o)
 291   2      END fromnote
 292        
 293          loadind PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 294          LOCAL
 295            reg WORD
 296          ENTRY
 297   1        reg := takeadrreg(o, s)
 298   2        r := newdesc(MREG, adrsize)
 299   3        setreg(r, reg)
 300   4        gen2(ILD, adrsize, r, o)
 301   5        setreg(r, 0)
 302   6        setmode(r, MIR)
 303   7        setbase(r, reg)
 304   8        freedesc(o)
 305   9      END loadind
 306        
 307        GLOBAL
 308        
 309          pop PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 310          LOCAL
 311            min BYTE
 312            u1 BYTE
 313            size BYTE
 314            sz2 BYTE
 315            s2 PSPEC
 316            byter BYTE
 317          ENTRY
 318   1        size := ssize(s)
 319   2        min := smin(s)
 320   3        byter := sbyter(s)
 321   4        sz2 := size
 322   5        IF sz2 = SBYTE THEN
 323   6          sz2 := SWORD
 324   7          byter := 1
 325            FI
 326   8        s2 := newspec(WREG, sz2, min, byter, snot0(s))
 327   9        r := regdesc(s2)
 328  10        gen2(IPOP, sz2, r, o)
 329  11        IF size = SBYTE THEN
 330  12          setreg(r, related(dreg(r), RLOHALF))
 331  13          setsize(r, SBYTE)
 332            FI
 333  14        IF sz2
 334            CASE SWORD THEN
 335  15          adddepth(-2)
 336            CASE SLONG THEN
 337  16          adddepth(-4)
 338            FI
 339  17        freedesc(o)
 340  18        freespec(s2)
 341  19      END pop
 342        
 343        INTERNAL
 344        
 345          popind PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 346          ENTRY
 347   1        r := pop(o, s)
 348   2        r := toind(r, s)
 349   3      END popind
 350        
 351          popbyte PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 352          ENTRY
 353   1        IF ssize(s) = SBYTE THEN
 354   2          r := pop(o, s)
 355            ELSE
 356   3          r := o
 357            FI
 358   4      END popbyte
 359        
 360        GLOBAL
 361        
 362          overlaps PROCEDURE (o1 PDESC, o2 PDESC) RETURNS (yes BYTE)
 363          LOCAL
 364            r1 WORD
 365            r2 WORD
 366            r3 WORD
 367          ENTRY
 368   1        IF dmode(o1) = MSTK THEN
 369   2          r1 := dbase(o1)
 370            ELSE
 371   3          fatal(58)
 372            FI
 373   4        IF dmode(o2)
 374            CASE MIR MBA MBX THEN
 375   5          r2 := dbase(o2)
 376            ELSE
 377   6          r2 := 0
 378            FI
 379   7        IF dmode(o2)
 380            CASE MX MBX THEN
 381   8          r3 := dindex(o2)
 382            ELSE
 383   9          r3 := 0
 384            FI
 385  10        IF sharebits(r1, r2) = 1 ORIF sharebits(r1, r3) = 1 THEN
 386  11          yes := 1
 387            ELSE
 388  12          yes := 0
 389            FI
 390  13      END overlaps
 391        
 392        INTERNAL
 393        
 394          storepush PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 395          ENTRY
 396   1        IF dsize(o)
 397            CASE SBYTE THEN
 398   2          o := load(o, #sbyte)
 399   3          setsize(o, SWORD)
 400   4          setreg(o, related(dreg(o), RWHOLE))
 401            CASE SLONG THEN
 402   5          IF overlaps(#dframe, o) = 1 THEN o := load(o, #slong) FI
 403            FI
 404   7        gen2(IPUSH, dsize(o), #dstack, o)
 405   8        IF dsize(o)
 406            CASE SWORD THEN
 407   9          adddepth(2)
 408            CASE SLONG THEN
 409  10          adddepth(4)
 410            FI
 411  11        freedesc(o)
 412  12        r := NIL
 413  13      END storepush
 414        
 415          tostkparm PROCEDURE (o PDESC, s PSPEC, here WORD) RETURNS (r PDESC)
 416          LOCAL
 417            o2 PDESC
 418          ENTRY
 419   1        o2 := newdesc(MX, dsize(o))
 420   2        setindex(o2, regsp)
 421   3        settag(o2, TFRAME, soff(s))
 422   4        IF dsize(o)
 423            CASE SBYTE THEN
 424   5          o := load(o, #sbyte)
 425   6          setsize(o, SWORD)
 426   7          setreg(o, related(dreg(o), RWHOLE))
 427            CASE SWORD THEN
 428   8          o := load(o, #sword)
 429            CASE SLONG THEN
 430   9          o := load(o, #slong)
 431            FI
 432  10        IF here = 0 THEN
 433  11          gen2(IPUSH, dsize(o), #dstack, o)
 434            ELSE
 435  12          gen2(IST, dsize(o), o2, o)
 436            FI
 437  13        IF here = 0 THEN
 438  14          IF dsize(o)
 439              CASE SWORD THEN
 440  15            adddepth(2)
 441              CASE SLONG THEN
 442  16            adddepth(4)
 443              FI
 444            FI
 445  17        freedesc(o)
 446  18        freedesc(o2)
 447  19        r := NIL
 448  20      END tostkparm
 449        
 450          popparmb PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 451          LOCAL
 452            reg WORD
 453            o2 PDESC
 454          ENTRY
 455   1        reg := sreg(s)
 456   2        r := newdesc(MREG, regsize(reg))
 457   3        setreg(r, reg)
 458   4        o2 := newdesc(MX, SWORD)
 459   5        settag(o2, TFRAME, 1)
 460   6        setindex(o2, regsp)
 461   7        gen2raw(ILD, SBYTE, r, o2)
 462   8        movesp(%FFFE)
 463   9        adddepth(-2)
 464  10        freedesc(o2)
 465  11        freedesc(o)
 466  12      END popparmb
 467        
 468          popparmw PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 469          ENTRY
 470   1        r := newdesc(MREG, SWORD)
 471   2        setreg(r, sreg(s))
 472   3        gen2raw(IPOP, SWORD, r, o)
 473   4        adddepth(-2)
 474   5        freedesc(o)
 475   6      END popparmw
 476        
 477          popparml PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 478          LOCAL
 479            u1 WORD
 480          ENTRY
 481   1        r := newdesc(MREG, SLONG)
 482   2        setreg(r, sreg(s))
 483   3        gen2raw(IPOP, SLONG, r, o)
 484   4        adddepth(-4)
 485   5        freedesc(o)
 486   6      END popparml
 487        
 488          popparmq PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 489          LOCAL
 490            o2 PDESC
 491            o3 PDESC
 492          ENTRY
 493   1        r := newdesc(MREG, SWORD)
 494   2        setreg(r, %0102)
 495   3        o2 := newdesc(MIR, adrsize)
 496   4        setbase(o2, regsp)
 497   5        o3 := #dimm3
 498   6        gen4raw(ILDM, SNONE, r, o2, o3, NIL)
 499   7        movesp(%FFF8)
 500   8        adddepth(-8)
 501   9        freedesc(o2)
 502  10        freedesc(o)
 503  11      END popparmq
 504        
 505          popparm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 506          LOCAL
 507            reg WORD
 508          ENTRY
 509   1        reg := sreg(s)
 510   2        IF regsize(reg)
 511            CASE SBYTE THEN
 512   3          r := popparmb(o, s)
 513            CASE SWORD THEN
 514   4          r := popparmw(o, s)
 515            CASE SLONG THEN
 516   5          r := popparml(o, s)
 517            CASE SQUAD THEN
 518   6          r := popparmq(o, s)
 519            ELSE
 520   7          fatal(59)
 521            FI
 522   8      END popparm
 523        
 524          moveparm PROCEDURE (o PDESC, s PSPEC, size BYTE) RETURNS (r PDESC)
 525          LOCAL
 526            o1 PDESC
 527            o2 PDESC
 528            o3 PDESC
 529            off WORD
 530            reg WORD
 531          ENTRY
 532   1        IF size = SWORD THEN
 533   2          reg := 2
 534            ELSE
 535   3          reg := 4
 536            FI
 537   4        off := soff(s)
 538   5        o1 := newdesc(MREG, size)
 539   6        setreg(o1, reg)
 540   7        o2 := newdesc(MIR, adrsize)
 541   8        setbase(o2, regsp)
 542   9        setmem(o2, 1)
 543  10        o3 := newdesc(MX, size)
 544  11        setindex(o3, regsp)
 545  12        settag(o3, TFRAME, off)
 546  13        gen2raw(IPOP, size, o1, o2)
 547  14        IF size = SWORD THEN
 548  15          adddepth(-2)
 549            ELSE
 550  16          adddepth(-4)
 551            FI
 552  17        IF off <> 0 THEN
 553  18          gen2raw(IST, size, o3, o1)
 554  19          r := o3
 555  20          freedesc(o2)
 556            ELSE
 557  21          gen2raw(IST, size, o2, o1)
 558  22          r := o2
 559  23          freedesc(o3)
 560            FI
 561  24        freedesc(o1)
 562  25        freedesc(o)
 563  26      END moveparm
 564        
 565          ! LDIR !
 566          blockparm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 567          LOCAL
 568            radr WORD
 569            rcnt WORD
 570            len WORD
 571            u1 WORD
 572            off WORD
 573            o1 PDESC
 574            o2 PDESC
 575            o3 PDESC
 576            s2 PSPEC
 577          ENTRY
 578   1        len := slen(s)
 579   2        IF len
 580            CASE 2 THEN
 581   3          r := moveparm(o, s, SWORD)
 582            CASE 4 THEN
 583   4          r := moveparm(o, s, SLONG)
 584            ELSE
 585   5          len += len AND 1
 586   6          s2 := newspec(WREG, SWORD, SWORD, 1, 0)
 587   7          IF segment = 1 THEN
 588   8            radr := takereg(#slong)
 589              ELSE
 590   9            radr := takereg(s2)
 591              FI
 592  10          rcnt := takereg(s2)
 593  11          freespec(s2)
 594  12          off := soff(s)
 595  13          r := newdesc(MREG, adrsize)
 596  14          setbase(r, radr)
 597  15          setreg(r, radr)
 598  16          o2 := newdesc(MREG, adrsize)
 599  17          setreg(o2, regsp)
 600  18          o1 := newdesc(MREG, SWORD)
 601  19          setreg(o1, rcnt)
 602  20          o3 := #dconst
 603  21          setatag(o3, TABS)
 604  22          setval(o3, len / 2)
 605  23          gen2raw(ILD, SWORD, o1, o3)
 606  24          gen2raw(ILD, adrsize, r, o2)
 607  25          setval(o3, len + off)
 608  26          IF segment = 1 THEN setreg(r, dreg(r) + 2) FI
 609  28          gen2raw(IADD, SWORD, r, o3)
 610  29          setmem(r, 1)
 611  30          setmode(r, MIR)
 612  31          gen4raw(ILDIR, SWORD, r, o, o1, NIL)
 613  32          freedesc(o1)
 614  33          freedesc(o2)
 615  34          freedesc(o)
 616  35          freereg(rcnt)
 617  36          freereg(radr)
 618            FI
 619  37      END blockparm
 620        
 621          regparm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 622          LOCAL
 623            size BYTE
 624            u1 ARRAY [3 BYTE]
 625            o3 PDESC
 626          ENTRY
 627   1        IF dmode(o) = MIR ANDIF dmem(o) = 0 THEN o := toadr(o, s) FI
 628   3        IF slen(s)
 629            CASE 1 THEN
 630   4          size := SBYTE
 631            CASE 2 THEN
 632   5          size := SWORD
 633            CASE 4 THEN
 634   6          size := SLONG
 635            CASE 8 THEN
 636   7          size := SQUAD
 637            FI
 638   8        r := newdesc(MREG, size)
 639   9        setreg(r, sreg(s))
 640  10        IF size = SQUAD THEN
 641  11          o3 := #dimm3
 642  12          gen4raw(ILDM, SNONE, r, o, o3, NIL)
 643            ELSE
 644  13          gen2raw(ILD, size, r, o)
 645            FI
 646  14        freedesc(o)
 647  15      END regparm
 648        
 649          adrparm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 650          LOCAL
 651            reg WORD
 652          ENTRY
 653   1        reg := sreg(s)
 654   2        r := newdesc(MREG, adrsize)
 655   3        setreg(r, reg)
 656   4        gen2raw(ILDA, SNONE, r, o)
 657   5        freedesc(o)
 658   6      END adrparm
 659        
 660          stkparm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 661          LOCAL
 662            u1 ARRAY [4 BYTE]
 663            o1 PDESC
 664            o2 PDESC
 665            size BYTE
 666          ENTRY
 667   1        IF dmode(o) = MIR ANDIF dmem(o) = 0 THEN o := toadr(o, s) FI
 668   3        size := dsize(o)
 669   4        o1 := newdesc(MX, size)
 670   5        setindex(o1, regspo)
 671   6        IF dmode(o)
 672            CASE MIMM THEN
 673   7          IF size = SLONG THEN
 674   8            settag(o1, TFRAME, soff(s) + 2)
 675   9            gen2(ILD, SWORD, o1, o)
 676              ELSE
 677  10            IF size = SBYTE THEN
 678  11              o2 := newdesc(MREG, SWORD)
 679  12              setreg(o2, 2)
 680  13              gen2(ILDK, SNONE, o2, o)
 681  14              setsize(o2, SBYTE)
 682  15              setreg(o2, bytereg(1))
 683  16              settag(o1, TFRAME, soff(s))
 684  17              gen2(IST, SBYTE, o1, o2)
 685  18              freedesc(o2)
 686                ELSE
 687  19              settag(o1, TFRAME, soff(s))
 688  20              gen2(IST, size, o1, o)
 689                FI
 690              FI
 691            ELSE
 692  21          settag(o1, TFRAME, soff(s))
 693  22          gen2(IST, size, o1, o)
 694            FI
 695  23        freedesc(o1)
 696  24        r := NIL
 697  25        freedesc(o)
 698  26      END stkparm
 699        
 700          stkparmm PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 701          LOCAL
 702            o1 PDESC
 703            o2 PDESC
 704          ENTRY
 705   1        o1 := newdesc(MX, dsize(o))
 706   2        setindex(o1, regspo)
 707   3        settag(o1, TFRAME, soff(s))
 708   4        o2 := newdesc(MREG, dsize(o))
 709   5        IF dsize(o)
 710            CASE SBYTE THEN
 711   6          setreg(o2, bytereg(1))
 712            CASE SWORD THEN
 713   7          setreg(o2, 2)
 714            CASE SLONG THEN
 715   8          setreg(o2, 4)
 716            FI
 717   9        gen2(ILD, dsize(o), o2, o)
 718  10        gen2(IST, dsize(o), o1, o2)
 719  11        freedesc(o)
 720  12        freedesc(o1)
 721  13        freedesc(o2)
 722  14        r := NIL
 723  15      END stkparmm
 724        
 725        GLOBAL
 726        
 727          coerce PROCEDURE (o PDESC, s PSPEC) RETURNS (r PDESC)
 728          ENTRY
 729   1        IF actions[swant(s)][dmem(o)][dmode(o)]
 730            CASE 3 THEN
 731   2          r := loadadr(o, s)
 732            CASE %0E THEN
 733   3          r := loadadr(o, s)
 734   4          r := toind(r, s)
 735            CASE 2 THEN
 736   5          r := load(o, s)
 737            CASE 6 THEN
 738   6          r := toreg(o, s)
 739            CASE 7 THEN
 740   7          r := toind(o, s)
 741            CASE %0F THEN
 742   8          r := toadr(o, s)
 743            CASE 8 THEN
 744   9          r := loadind(o, s)
 745            CASE 4 THEN
 746  10          r := topush(o, s)
 747            CASE 5 THEN
 748  11          r := loadadr(o, s)
 749  12          r := topush(r, s)
 750            CASE %0C THEN
 751  13          r := storepush(o, s)
 752            CASE %0D THEN
 753  14          r := tostkparm(o, s, 0)
 754            CASE 9 THEN
 755  15          r := pop(o, s)
 756            CASE %0A THEN
 757  16          r := popind(o, s)
 758            CASE %0B THEN
 759  17          r := popbyte(o, s)
 760            CASE %10 THEN
 761  18          r := fromnote(o, s)
 762            CASE 0 THEN
 763  19          r := o
 764            CASE %11 THEN
 765  20          r := popparm(o, s)
 766            CASE %12 THEN
 767  21          r := blockparm(o, s)
 768            CASE %13 THEN
 769  22          r := o
 770            CASE %15 THEN
 771  23          r := adrparm(o, s)
 772            CASE %16 THEN
 773  24          r := regparm(o, s)
 774            CASE %17 THEN
 775  25          r := stkparm(o, s)
 776            CASE %18 THEN
 777  26          r := loadadr(o, s)
 778  27          r := stkparm(o, s)
 779            CASE %19 THEN
 780  28          r := stkparmm(o, s)
 781            CASE %1A THEN
 782  29          r := tostkparm(o, s, 1)
 783            ELSE
 784  30          fatal(55)
 785            FI
 786  31      END coerce
 787        
 788        END coerce
