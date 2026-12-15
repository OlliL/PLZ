plzsys 0.00                              
   1        ! P.GENP5.p: /usr/bin/plzsys 0x37e0..0x3ef8 (PLZ/SYS), its data 0x0494..0x0546: the code of a procedure goes to the
   2          temporary file, cut into records; constants of LONG type and the tables of CASE get records of their own !
   3        
   4        genp5 MODULE
   5        
   6        CONSTANT
   7          QRET := %54
   8        
   9        TYPE
  10          PB ^BYTE
  11        
  12        EXTERNAL
  13          putzn PROCEDURE (WORD)
  14          store_opc PROCEDURE (BYTE WORD)
  15          store_ext PROCEDURE (BYTE BYTE BYTE WORD)
  16          error PROCEDURE (BYTE)
  17          errorp PROCEDURE (BYTE)
  18          empty3 PROCEDURE
  19          put PROCEDURE (BYTE PB WORD)
  20          putchr PROCEDURE (BYTE BYTE)
  21          puttext PROCEDURE (BYTE PB)
  22          putdec PROCEDURE (BYTE PB)
  23          addptr PROCEDURE (PB WORD) RETURNS (PB)
  24          subptr PROCEDURE (PB PB) RETURNS (WORD)
  25          trace PROCEDURE (BYTE)
  26          prev_jp BYTE
  27          warned BYTE
  28          nerrors WORD
  29          tracing BYTE
  30          lumsg BYTE
  31          lutmp BYTE
  32          codeptr PB
  33          codebuf ARRAY [1000 BYTE]
  34        
  35        INTERNAL
  36          sccsid ARRAY [* BYTE] := '@[$]P.GENP5.p%T1.1 11/05/81 10:26:03 - 87wega3.2c.%00'
  37          ghrec BYTE := %0C  ! a record without code (putghost) !
  38          ghlen BYTE
  39          ghbyte BYTE
  40          skrec BYTE := %0C
  41          sklen BYTE := 3
  42          sktag BYTE
  43          skhi BYTE
  44          sklo BYTE
  45          cdrec BYTE := %41  ! the record of code !
  46          cdlen BYTE
  47          y04D0 ARRAY [2 BYTE] := [%20 0]
  48          parec BYTE := %0C  ! the record of a parameter !
  49          palen BYTE := 6
  50          pakind BYTE
  51          pabase BYTE
  52          pasize WORD
  53          paoff WORD
  54          pcrec BYTE := %0C  ! the record of the numbers of parameters !
  55          pclen BYTE := 2
  56          pcin BYTE
  57          pcout BYTE
  58          tx6 ARRAY [* BYTE] := 'ghost_f6 error%R/'
  59          tx2err ARRAY [* BYTE] := 'ghost_f2 error%R/'
  60          txcase ARRAY [* BYTE] := 'case error%R/'
  61        
  62        INTERNAL
  63        
  64          ! Behind a number of one or two bytes. !
  65          skipnum PROCEDURE (p PB) RETURNS (r WORD)
  66          ENTRY
  67   1        r := WORD INC p
  68   2        IF p^ AND %80 <> 0 THEN r += 1 FI
  69   4      END skipnum
  70        
  71          ! A record of n bytes of code. !
  72          putcode PROCEDURE (p PB, n WORD)
  73          LOCAL
  74            i WORD
  75          ENTRY
  76   1        cdlen := BYTE n
  77   2        put(lutmp, #cdrec, 3)
  78   3        put(lutmp, p, n)
  79   4        IF tracing <> 0 THEN
  80   5          i := 0
  81              DO
  82   6            IF i >= n THEN EXIT FI
  83   7            putdec(lumsg, PB (WORD p^))
  84   8            p := INC p
  85   9            i += 1
  86              OD
  87  10          putchr(lumsg, %0D)
  88            FI
  89  11      END putcode
  90        
  91          ! The table of a CASE. !
  92          putcases PROCEDURE (p PB, size WORD) RETURNS (q PB)
  93          LOCAL
  94            n WORD
  95          ENTRY
  96   1        q := p
  97   2        n := WORD q^
  98   3        IF n >= %80 THEN
  99   4          q := INC q
 100   5          n := (n - %80) * %0100 + WORD q^
 101            FI
 102   6        q := INC q
 103   7        n := subptr(q, p) + (size + 2) * n
 104   8        q := addptr(p, n)
 105            DO
 106   9          IF n <= %FF THEN EXIT FI
 107  10          putcode(p, %FF)
 108  11          p := addptr(p, %FF)
 109  12          n -= %FF
 110            OD
 111  13        putcode(p, n)
 112  14      END putcases
 113        
 114          ! The record of a code without machine code. !
 115          putghost PROCEDURE (p PB) RETURNS (q PB)
 116          LOCAL
 117            size WORD
 118          ENTRY
 119   1        size := 0
 120   2        ghlen := 1
 121   3        q := INC p
 122   4        IF p^
 123            CASE %3C THEN
 124   5          ghlen := q^
 125   6          IF q^ <> 0 THEN
 126   7            error(242)
 127   8            puttext(lumsg, #tx6[0])
 128              FI
 129   9          q := INC q
 130            CASE %37 THEN
 131  10          ghbyte := 0
 132            CASE %4A THEN
 133  11          IF q^
 134              CASE 1 THEN
 135  12            ghbyte := 4
 136              CASE 2 THEN
 137  13            ghbyte := 8
 138              CASE 4 THEN
 139  14            sktag := %10
 140  15            q := INC q
 141  16            skhi := q^
 142  17            q := INC q
 143  18            sklo := q^
 144  19            q := INC q
 145  20            put(lutmp, #skrec, WORD sklen + 2)
 146  21            RETURN
 147              ELSE
 148  22            error(242)
 149  23            puttext(lumsg, #tx2err[0])
 150              FI
 151  24          q := INC q
 152            ELSE
 153  25          ghbyte := p^ - %0A
 154  26          IF ghbyte
 155              CASE 2 THEN
 156  27            size := 1
 157              CASE 1 THEN
 158  28            size := 2
 159              CASE 3 THEN
 160  29            size := 4
 161              ELSE
 162  30            error(242)
 163  31            puttext(lumsg, #txcase[0])
 164              FI
 165            FI
 166  32        put(lutmp, #ghrec, WORD ghlen + 2)
 167  33        IF size <> 0 THEN q := putcases(q, size) FI
 168  35      END putghost
 169        
 170          ! Behind a code with the prefix %3E. !
 171          skipwide PROCEDURE (p PB) RETURNS (r WORD)
 172          LOCAL
 173            op BYTE
 174          ENTRY
 175   1        r := WORD p
 176   2        op := p^
 177   3        IF op = %20 ORIF op >= %80 ANDIF %80 + %10 >= op ORIF op = %94 ORIF op = %96 THEN
 178   4          r += 1
 179            ELSE
 180   5          IF op >= %21 ANDIF op <= %23 ORIF op >= %A8 ANDIF %F0 + 8 > op THEN
 181   6            r += 2
 182              ELSE
 183   7            IF op >= %28 ANDIF op <= %30 THEN
 184   8              r += 1
 185   9              r := skipnum(PB r)
 186  10              r += 1
 187                ELSE
 188  11              IF op >= %98 ANDIF op < %A8 ORIF op >= %70 ANDIF op < %80 THEN
 189  12                r += 2
 190  13                r := skipnum(PB r)
 191                  ELSE
 192  14                error(241)
 193                  FI
 194                FI
 195              FI
 196            FI
 197  15      END skipwide
 198        
 199          ! As many codes as fit into a record. !
 200          coderun PROCEDURE (p PB) RETURNS (q PB, n WORD, ghost BYTE)
 201          LOCAL
 202            back WORD
 203            stop PB
 204            op BYTE
 205          ENTRY
 206   1        q := p
 207   2        stop := addptr(p, %FF - 5)
 208   3        ghost := 0
 209   4        back := 0
 210            DO
 211   5          IF q <> codeptr THEN
 212   6            op := q^
 213   7            IF op
 214                CASE %37 %3C %4A THEN
 215   8              ghost := 1
 216                ELSE
 217   9              IF op < %3A ORIF op >= %3F ANDIF op <= %42 ORIF op >= %80 ANDIF op < %A8 THEN
 218  10                q := INC q
 219                  ELSE
 220  11                IF op = %3A THEN
 221  12                  q := INC q
 222  13                  IF q^
 223                      CASE %0C %0B %0D THEN
 224  14                    ghost := 1
 225  15                    back := 1
 226  16                    EXIT
 227                      FI
 228  17                  q := INC q
 229  18                  op := q^
 230  19                  q := PB skipnum(q)
 231  20                  IF op >= %0F ANDIF op <= %11 THEN q := INC q FI
 232                    ELSE
 233  22                  IF op = %3B THEN
 234  23                    q := INC INC q
 235                      ELSE
 236  24                    IF op = %3D THEN
 237  25                      q := INC INC INC INC INC q
 238                        ELSE
 239  26                      IF op = %3E THEN
 240  27                        q := INC q
 241  28                        q := PB skipwide(q)
 242                          ELSE
 243  29                        IF op < %80 THEN
 244  30                          q := INC q
 245  31                          q := PB skipnum(q)
 246                            ELSE
 247  32                          q := INC INC q
 248                            FI
 249                          FI
 250                        FI
 251                      FI
 252                    FI
 253                  FI
 254  33              IF q <= stop THEN REPEAT FI
 255                FI
 256              FI
 257  34          EXIT
 258            OD
 259  34        n := subptr(q, p) - back
 260  35      END coderun
 261        
 262        GLOBAL
 263        
 264          ! The code of a procedure in records. !
 265          writecode PROCEDURE
 266          LOCAL
 267            p PB
 268            n WORD
 269            q PB
 270            ghost BYTE
 271          ENTRY
 272   1        empty3
 273   2        IF tracing = 1 THEN putchr(lumsg, %0D) FI
 274   4        p := #codebuf[1]
 275   5        n := subptr(codeptr, #codebuf[1])
 276            DO
 277   6          q, n, ghost := coderun(p)
 278   7          IF n > 0 THEN putcode(p, n) FI
 279   9          IF q = codeptr THEN EXIT FI
 280  10          IF ghost = 1 THEN q := putghost(q) FI
 281  12          p := q
 282            OD
 283  13      END writecode
 284        
 285          ! The record of a parameter or result. !
 286          putparm PROCEDURE (kind BYTE, base BYTE, size WORD, off WORD)
 287          ENTRY
 288   1        pakind := kind
 289   2        pabase := base
 290   3        pasize := size
 291   4        paoff := off
 292   5        put(lutmp, #parec, WORD palen + 2)
 293   6      END putparm
 294        
 295          ! The record of their numbers. !
 296          putparmcnt PROCEDURE (nin BYTE, nout BYTE)
 297          ENTRY
 298   1        pcin := nin
 299   2        pcout := nout
 300   3        put(lutmp, #pcrec, WORD pclen + 2)
 301   4      END putparmcnt
 302        
 303          ! The end code of a procedure, n the size of its frame. !
 304          endproc PROCEDURE (n WORD)
 305          ENTRY
 306   1        trace(%F6)
 307   2        empty3
 308   3        IF prev_jp = 1 THEN
 309   4          IF warned = 1 ANDIF nerrors = 0 THEN errorp(8) FI
 310   6          prev_jp := 0
 311            FI
 312   7        IF n = 0 THEN
 313   8          store_opc(%34, 0)
 314            ELSE
 315   9          store_ext(0, QRET, %34, n)
 316  10          putzn(n)
 317            FI
 318  11      END endproc
 319        
 320        END genp5
