plzsys 0.00                              
   1        ! List.p: /usr/lib/plzcg3 0x4dc6..0x58fe (PLZ/SYS), its data 0x6710..0x6a5e: the listing !
   2        
   3        list MODULE
   4        
   5        CONSTANT
   6          TNONE := 0
   7          MIMM := 1
   8          SBYTE := 1
   9          MREG := 2
  10          TDATA := 2
  11          MIR := 3
  12          SWORD := 3
  13          TEXT := 3
  14          MDA := 4
  15          TFRAME := 4
  16          MX := 5
  17          MBA := 6
  18          TPROG := 6
  19          MBX := 7
  20          SLONG := 7
  21          LULST := 8
  22          IDIV := 9
  23          MLAB := 9
  24          IEXTS := %0A
  25          MRA := %0A
  26          MIMMS := %0B
  27          MCC := %0C
  28          MSX := %0D
  29          ILDA := %0F
  30          SQUAD := %0F
  31          IMULT := %14
  32          ICPIR := %26
  33          ISJP := %27
  34          ICASE := %28
  35          ILDIR := %2B
  36          ICPSIR := %2C
  37          ISTMT := %2D
  38        
  39        TYPE
  40          PB ^BYTE
  41          PL ^LONG
  42          PINST ^INST
  43          POPND ^OPND
  44          OPND RECORD [kind BYTE]
  45          PREGO ^REGO
  46          REGO RECORD [kind BYTE reg BYTE]
  47          PADRO ^ADRO
  48          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  49          PRXO ^RXO
  50          RXO RECORD [kind BYTE base BYTE index BYTE]
  51          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  52        
  53        EXTERNAL
  54          putch PROCEDURE (BYTE BYTE)
  55          blanks PROCEDURE (BYTE BYTE)
  56          putdec PROCEDURE (BYTE WORD)
  57          puthex PROCEDURE (BYTE WORD)
  58          putdecw PROCEDURE (BYTE WORD BYTE)
  59          puthexw PROCEDURE (BYTE WORD BYTE)
  60          putstr PROCEDURE (BYTE PB)
  61          badform PROCEDURE (PB)
  62          instop PROCEDURE (PINST) RETURNS (BYTE)
  63          instsize PROCEDURE (PINST) RETURNS (BYTE)
  64          instlen PROCEDURE (PINST) RETURNS (BYTE)
  65          nextinst PROCEDURE (PINST) RETURNS (PINST)
  66          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  67          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  68          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  69          opbase PROCEDURE (PRXO) RETURNS (BYTE)
  70          oprel PROCEDURE (PADRO) RETURNS (BYTE WORD)
  71          opabs PROCEDURE (PADRO) RETURNS (BYTE WORD)
  72          opnds PROCEDURE (BYTE) RETURNS (BYTE)
  73          ctime PROCEDURE (PL) RETURNS (PB)
  74          time PROCEDURE (PL) RETURNS (LONG)
  75          files ARRAY [9 PB]
  76          version ARRAY [36 BYTE]
  77          adrsize BYTE
  78          idxsize BYTE
  79        
  80        INTERNAL
  81          sccsid ARRAY [* BYTE] := '@[$]List.p%T1.1 11/05/81 12:42:25 - 87wega3.2c.%00'
  82          ! 8 characters by the instruction (I...) !
  83          mnemos ARRAY [* BYTE] := 'ADD     AND     BIT     CALL    CLR     COM     CP      CP      '
  84          mnemo2 ARRAY [* BYTE] := 'DEC     DIV     EXTS    INC     JP      JR      LD      LDA     '
  85          mnemo3 ARRAY [* BYTE] := 'LD      LD      LDK     LDM     MULT    NEG     NOP     OR      '
  86          mnemo4 ARRAY [* BYTE] := 'POP     PUSH    PUSH    RET     SLA     SLL     SRA     SRL     '
  87          mnemo5 ARRAY [* BYTE] := 'ST      ST      STM     SUB     TEST    XOR     CPIR    SJP     '
  88          mnemo6 ARRAY [* BYTE] := 'CASE    LABEL   DJNZ    LDIR    CPSIR                           '
  89          mnemo7 ARRAY [* BYTE] := '                        LDM     LDM     '
  90          tlabel ARRAY [* BYTE] := 'LABEL %00'
  91          ccnames ARRAY [* BYTE] :=
  92              'FALSE%00LT%00   LE%00   ULE%00  OV%00   MI%00   EQ%00   ULT%00  TRUE%00 GE%00   GT%00   UGT%00  NOV%00  PL%00   N
  93          now LONG
  94          datetext PB
  95          tlist ARRAY [* BYTE] := 'Symbolic Listing of file %00'
  96          tgener ARRAY [* BYTE] := '%RGenerated on %00'
  97          tproc ARRAY [* BYTE] := '%RProcedure %00'
  98          tnl2 ARRAY [3 BYTE] := [%0D %0D 0]
  99          tendl ARRAY [* BYTE] := '%REnd of Listing%R%00%00'
 100        
 101        INTERNAL
 102        
 103          nextsize PROCEDURE (size BYTE) RETURNS (r BYTE)
 104          ENTRY
 105   1        IF size
 106            CASE SBYTE THEN
 107   2          r := SWORD
 108            CASE SWORD THEN
 109   3          r := SLONG
 110            CASE SLONG THEN
 111   4          r := SQUAD
 112            FI
 113   5      END nextsize
 114        
 115          ! The size an operand is printed with: DIV, EXTS, MULT, the searches and LDA have two. !
 116          opndsize PROCEDURE (i PINST, k BYTE) RETURNS (size BYTE)
 117          ENTRY
 118   1        size := instsize(i)
 119   2        IF instop(i)
 120            CASE IDIV IEXTS IMULT THEN
 121   3          IF k = 1 THEN size := nextsize(size) FI
 122            CASE ICPIR ISJP ILDIR ICPSIR THEN
 123   5          IF k = 3 THEN size := SWORD FI
 124            CASE ILDA THEN
 125   7          IF k = 1 THEN size := adrsize FI
 126            FI
 127   9      END opndsize
 128        
 129          lstop PROCEDURE (i PINST)
 130          LOCAL
 131            n BYTE
 132            p PB
 133          ENTRY
 134   1        n := 0
 135   2        p := #mnemos[WORD instop(i) * 8]
 136            DO
 137   3          IF p^ = %20 THEN EXIT FI
 138   4          putch(LULST, p^)
 139   5          p := INC p
 140   6          n += 1
 141            OD
 142   7        IF instsize(i)
 143            CASE SBYTE THEN
 144   8          putch(LULST, 'B')
 145   9          n += 1
 146            CASE SLONG THEN
 147  10          putch(LULST, 'L')
 148  11          n += 1
 149            FI
 150  12        blanks(LULST, 7 - n)
 151  13      END lstop
 152        
 153          lstreg PROCEDURE (reg BYTE, size BYTE)
 154          ENTRY
 155   1        putch(LULST, 'R')
 156   2        IF size
 157            CASE SBYTE THEN
 158   3          IF reg < 8 THEN
 159   4            putch(LULST, 'H')
 160              ELSE
 161   5            putch(LULST, 'L')
 162   6            reg := reg - 8
 163              FI
 164            CASE SLONG THEN
 165   7          putch(LULST, 'R')
 166            CASE SQUAD THEN
 167   8          putch(LULST, 'Q')
 168            FI
 169   9        putdec(LULST, WORD reg)
 170  10      END lstreg
 171        
 172          lstimm PROCEDURE (o PADRO)
 173          LOCAL
 174            tag BYTE
 175            n WORD
 176            atag BYTE
 177            val WORD
 178          ENTRY
 179   1        putch(LULST, '#')
 180   2        tag, n := oprel(o)
 181   3        IF tag
 182            CASE TEXT THEN
 183   4          putch(LULST, 'E')
 184            CASE TDATA THEN
 185   5          putch(LULST, 'G')
 186            CASE TFRAME THEN
 187   6          putch(LULST, 'L')
 188            CASE TPROG THEN
 189   7          putch(LULST, 'P')
 190            FI
 191   8        IF tag <> TNONE THEN
 192   9          putch(LULST, ':')
 193  10          putdec(LULST, n)
 194            FI
 195  11        atag, val := opabs(o)
 196  12        IF atag <> TNONE THEN
 197  13          IF tag <> TNONE THEN putch(LULST, '+') FI
 198  15          putdec(LULST, val)
 199            FI
 200  16      END lstimm
 201        
 202          lstdist PROCEDURE (o PADRO)
 203          LOCAL
 204            tag BYTE
 205            n WORD
 206          ENTRY
 207   1        tag, n := opabs(o)
 208   2        IF tag <> TNONE THEN
 209   3          IF SHORT_INTEGER n >= 0 THEN
 210   4            putch(LULST, '+')
 211   5            putch(LULST, %25)
 212   6            puthex(LULST, WORD (INTEGER (SHORT_INTEGER n)))
 213              ELSE
 214   7            putch(LULST, '-')
 215   8            putch(LULST, %25)
 216   9            puthex(LULST, WORD (-(INTEGER (SHORT_INTEGER n))))
 217              FI
 218            FI
 219  10      END lstdist
 220        
 221          lstlabel PROCEDURE (o PADRO)
 222          LOCAL
 223            tag BYTE
 224            n WORD
 225          ENTRY
 226   1        tag, n := opabs(o)
 227   2        IF tag <> TNONE THEN
 228   3          putstr(LULST, #tlabel[0])
 229   4          putdec(LULST, n)
 230            FI
 231   5      END lstlabel
 232        
 233          lstcc PROCEDURE (o PADRO)
 234          LOCAL
 235            tag BYTE
 236            n WORD
 237          ENTRY
 238   1        tag, n := opabs(o)
 239   2        IF tag <> TNONE ANDIF n < %10 THEN putstr(LULST, #ccnames[n * 6]) FI
 240   4      END lstcc
 241        
 242          lstadr PROCEDURE (o PADRO)
 243          LOCAL
 244            tag BYTE
 245            n WORD
 246            atag BYTE
 247            val WORD
 248          ENTRY
 249   1        tag, n := oprel(o)
 250   2        IF tag
 251            CASE TEXT THEN
 252   3          putch(LULST, 'E')
 253            CASE TDATA THEN
 254   4          putch(LULST, 'G')
 255            CASE TFRAME THEN
 256   5          putch(LULST, 'L')
 257            CASE TPROG THEN
 258   6          putch(LULST, 'P')
 259            FI
 260   7        IF tag <> TNONE THEN
 261   8          putch(LULST, ':')
 262   9          putdec(LULST, n)
 263            FI
 264  10        atag, val := opabs(o)
 265  11        IF atag <> TNONE THEN
 266  12          IF tag <> TNONE THEN putch(LULST, '+') FI
 267  14          putdec(LULST, val)
 268            FI
 269  15      END lstadr
 270        
 271          lstr PROCEDURE (o PREGO, size BYTE)
 272          ENTRY
 273   1        lstreg(opreg(o), size)
 274   2      END lstr
 275        
 276          lstir PROCEDURE (o PREGO)
 277          ENTRY
 278   1        putch(LULST, '@')
 279   2        lstreg(opreg(o), adrsize)
 280   3      END lstir
 281        
 282          lstx PROCEDURE (o PADRO)
 283          LOCAL
 284            tag BYTE
 285            n WORD
 286            atag BYTE
 287            val WORD
 288          ENTRY
 289   1        tag, n := oprel(o)
 290   2        IF tag
 291            CASE TEXT THEN
 292   3          putch(LULST, 'E')
 293            CASE TDATA THEN
 294   4          putch(LULST, 'G')
 295            CASE TFRAME THEN
 296   5          putch(LULST, 'L')
 297            CASE TPROG THEN
 298   6          putch(LULST, 'P')
 299            FI
 300   7        IF tag <> TNONE THEN
 301   8          putch(LULST, ':')
 302   9          putdec(LULST, n)
 303            FI
 304  10        atag, val := opabs(o)
 305  11        IF atag <> TNONE THEN
 306  12          IF tag <> TNONE THEN putch(LULST, '+') FI
 307  14          putdec(LULST, val)
 308            FI
 309  15        putch(LULST, '(')
 310  16        lstreg(opreg(PREGO o), idxsize)
 311  17        putch(LULST, ')')
 312  18      END lstx
 313        
 314          ! A short address: in bars. !
 315          lstsx PROCEDURE (o PADRO)
 316          LOCAL
 317            tag BYTE
 318            n WORD
 319            atag BYTE
 320            val WORD
 321          ENTRY
 322   1        tag, n := oprel(o)
 323   2        putch(LULST, '|')
 324   3        IF tag
 325            CASE TEXT THEN
 326   4          putch(LULST, 'E')
 327            CASE TDATA THEN
 328   5          putch(LULST, 'G')
 329            CASE TFRAME THEN
 330   6          putch(LULST, 'L')
 331            CASE TPROG THEN
 332   7          putch(LULST, 'P')
 333            FI
 334   8        IF tag <> TNONE THEN
 335   9          putch(LULST, ':')
 336  10          putdec(LULST, n)
 337            FI
 338  11        atag, val := opabs(o)
 339  12        IF atag <> TNONE THEN
 340  13          IF tag <> TNONE THEN putch(LULST, '+') FI
 341  15          putdec(LULST, val)
 342            FI
 343  16        putch(LULST, '|')
 344  17        putch(LULST, '(')
 345  18        lstreg(opreg(PREGO o), idxsize)
 346  19        putch(LULST, ')')
 347  20      END lstsx
 348        
 349          lstba PROCEDURE (o PRXO)
 350          LOCAL
 351            tag BYTE
 352            n WORD
 353            atag BYTE
 354            val WORD
 355          ENTRY
 356   1        lstreg(opbase(o), adrsize)
 357   2        putch(LULST, '(')
 358   3        tag, n := oprel(PADRO o)
 359   4        IF tag
 360            CASE TEXT THEN
 361   5          putch(LULST, 'E')
 362            CASE TDATA THEN
 363   6          putch(LULST, 'G')
 364            CASE TFRAME THEN
 365   7          putch(LULST, 'L')
 366            CASE TPROG THEN
 367   8          putch(LULST, 'P')
 368            FI
 369   9        IF tag <> TNONE THEN
 370  10          putch(LULST, ':')
 371  11          putdec(LULST, n)
 372            FI
 373  12        atag, val := opabs(PADRO o)
 374  13        IF atag <> TNONE THEN
 375  14          IF tag <> TNONE THEN putch(LULST, '+') FI
 376  16          putdec(LULST, val)
 377            FI
 378  17        putch(LULST, ')')
 379  18      END lstba
 380        
 381          lstbx PROCEDURE (o PRXO)
 382          ENTRY
 383   1        lstreg(opbase(o), adrsize)
 384   2        putch(LULST, '(')
 385   3        lstreg(opreg(PREGO o), idxsize)
 386   4        putch(LULST, ')')
 387   5      END lstbx
 388        
 389          lstopnd PROCEDURE (o PREGO, size BYTE)
 390          ENTRY
 391   1        IF opkind(PADRO o)
 392            CASE MREG THEN
 393   2          lstr(o, size)
 394            CASE MIMM THEN
 395   3          lstimm(PADRO o)
 396            CASE MIMMS THEN
 397   4          lstimm(PADRO o)
 398            CASE MCC THEN
 399   5          lstcc(PADRO o)
 400            CASE MDA THEN
 401   6          lstadr(PADRO o)
 402            CASE MX THEN
 403   7          lstx(PADRO o)
 404            CASE MSX THEN
 405   8          lstsx(PADRO o)
 406            CASE MIR THEN
 407   9          lstir(o)
 408            CASE MBA THEN
 409  10          lstba(PRXO o)
 410            CASE MBX THEN
 411  11          lstbx(PRXO o)
 412            CASE MRA THEN
 413  12          lstdist(PADRO o)
 414            CASE MLAB THEN
 415  13          lstlabel(PADRO o)
 416            FI
 417  14      END lstopnd
 418        
 419        GLOBAL
 420        
 421          lstproc PROCEDURE (i PINST, adr WORD)
 422          LOCAL
 423            u1 WORD
 424            k BYTE
 425            o POPND
 426            stmt WORD
 427            new BYTE
 428          ENTRY
 429   1        stmt := 0
 430   2        new := 0
 431            DO
 432   3          IF i = NIL THEN EXIT FI
 433   4          IF instop(i)
 434              CASE ISTMT THEN
 435   5            stmt += 1
 436   6            new := 1
 437              CASE ICASE THEN
 438              ELSE
 439   7            blanks(LULST, 3)
 440   8            puthexw(LULST, adr, 5)
 441   9            blanks(LULST, 1)
 442  10            IF instlen(i) = 0 THEN
 443  11              blanks(LULST, 2)
 444                ELSE
 445  12              puthexw(LULST, WORD instlen(i), 2)
 446                FI
 447  13            IF new = 1 THEN
 448  14              putdecw(LULST, stmt, 4)
 449  15              new := 0
 450                ELSE
 451  16              blanks(LULST, 4)
 452                FI
 453  17            blanks(LULST, 3)
 454  18            lstop(i)
 455  19            k := 1
 456                DO
 457  20              IF opnds(instop(i)) < k THEN EXIT FI
 458  21              IF k > 1 THEN putch(LULST, ',') FI
 459  23              o := operand(i, k)
 460  24              lstopnd(PREGO o, opndsize(i, k))
 461  25              k += 1
 462                OD
 463  26            putch(LULST, %0D)
 464              FI
 465  27          adr += WORD instlen(i)
 466  28          i := nextinst(i)
 467            OD
 468  29      END lstproc
 469        
 470          lsthead PROCEDURE
 471          LOCAL
 472            p PB
 473          ENTRY
 474   1        putstr(LULST, #version[0])
 475   2        putstr(LULST, #tlist[0])
 476   3        p := files[5]
 477            DO
 478   4          IF p^ = 0 ORIF p^ = %20 THEN EXIT FI
 479   5          putch(LULST, p^)
 480   6          p := INC p
 481            OD
 482   7        putstr(LULST, #tgener[0])
 483   8        now := time(NIL)
 484   9        datetext := ctime(#now)
 485  10        putstr(LULST, datetext)
 486  11        putch(LULST, %0D)
 487  12      END lsthead
 488        
 489          lstpname PROCEDURE (k BYTE)
 490          ENTRY
 491   1        putstr(LULST, #tproc[0])
 492   2        putdec(LULST, WORD k)
 493   3        putstr(LULST, #tnl2[0])
 494   4      END lstpname
 495        
 496          lstend PROCEDURE
 497          ENTRY
 498   1        putstr(LULST, #tendl[0])
 499   2      END lstend
 500        
 501          checkmax PROCEDURE (n WORD, max WORD, text PB)
 502          ENTRY
 503   1        IF n > max THEN badform(text) FI
 504   3      END checkmax
 505        
 506        END list
