plzsys 0.00                              
   1        ! cpu.p: /bin/as 0x250a..0x2bf2 (PLZ/SYS) and the global data of as 0x46e8..0x59f4 (shared with pass 2: the
   2          loader of the overlay reads the data of pass 2 from 0x59f4 on): the symbol hashtab (2039 words), the makemode of the
   3          options, the sections, the memory blocks; copy, the output of numbers, put and get (units 6..9 by bytes, the others
   4          by PLZ records), closing, abort and the I/O messages, the symbol addresses, the size of a type. Names are
   5          ours (3.1b), the data: DATA.md; xADDR: used only by pass 2, named with it (3.2). !
   6        
   7        cpu MODULE
   8        
   9        CONSTANT
  10          CR := %0D
  11          TRUE := %FF
  12          FALSE := 0
  13          ALIGN := 1
  14        
  15        TYPE
  16          TYP RECORD [kind BYTE vhi WORD vlo WORD]
  17          PTYP ^TYP
  18          WARR ARRAY [1 WORD]
  19          BLK RECORD [lim WORD tab ^WARR x WORD]
  20          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  21        
  22        EXTERNAL
  23          BPUTSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  24          PUTSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  25          BGETSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  26          GETSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  27          CLOSE PROCEDURE (BYTE) RETURNS (BYTE)
  28          Exit PROCEDURE (BYTE)
  29          getmem PROCEDURE
  30          flushobj PROCEDURE
  31          chlen0 WORD
  32          chunk0 WORD
  33          chlen1 WORD
  34          chunk1 WORD
  35          wtab WARR
  36        
  37        GLOBAL
  38          x46e8 WORD
  39          jflag BYTE
  40          ERRCNT WORD
  41          x46ee WORD
  42          fflag BYTE
  43          hashtab ARRAY [2039 WORD]
  44          ifilebuf ARRAY [256 BYTE]
  45          ifilecount WORD
  46          ifileflg BYTE
  47          ioerrn BYTE
  48          iolun BYTE
  49          mlist BYTE
  50          longtable ARRAY [4 BYTE] := [3 4 6 4]
  51          nextpos WORD := 1
  52          nextsect BYTE := 2
  53          obj BYTE := TRUE
  54          ovfflag WORD := 0
  55          inovl BYTE
  56          pcprnt BYTE
  57          print BYTE
  58          RCODE BYTE
  59          RET_BYTE WORD
  60          sectab ARRAY [15 SECT] := [[0 0 0 0 0 0 0 0 %FF] ...]
  61          x58c8 BYTE
  62          segmode BYTE
  63          shorttable ARRAY [4 BYTE] := [2 2 2 2]
  64          stb0index WORD := %FFFF
  65          symchunk ARRAY [6 BLK] := [[%FFFF NIL 0] ...]
  66          symptr WORD
  67          trace BYTE
  68          x58f7 BYTE
  69          x58f8 WORD
  70          verbose BYTE
  71          uoption BYTE
  72        
  73        INTERNAL
  74          abortmsg ARRAY [* BYTE] := '%RAssembler abort%R'
  75          x590d BYTE := %10
  76          errbuf ARRAY [* BYTE] := '      error on '
  77          m_std ARRAY [* BYTE] := 'standard output'
  78          m_src ARRAY [* BYTE] := 'source'
  79          m_lst ARRAY [* BYTE] := 'listing'
  80          m_obj ARRAY [* BYTE] := 'object'
  81          m_int ARRAY [* BYTE] := 'intermediate'
  82          m_rel ARRAY [* BYTE] := 'relocation'
  83          m_tmp ARRAY [* BYTE] := 'temporary object'
  84          m_file ARRAY [* BYTE] := ' file%R'
  85          m_read ARRAY [* BYTE] := '%RRead '
  86          m_write ARRAY [* BYTE] := '%RWrite'
  87          m_seek ARRAY [* BYTE] := '%RSeek '
  88          m_open ARRAY [* BYTE] := '%ROpen '
  89          bp ^BLK
  90          base WORD
  91        
  92        GLOBAL
  93        
  94          ! Empty (called before each token and each permanent symbol; guess: a hook left from debugging). !
  95          dummy1 PROCEDURE
  96          ENTRY
  97   1      END dummy1
  98        
  99          ! Empty. !
 100          dummy2 PROCEDURE
 101          ENTRY
 102   1      END dummy2
 103        
 104          ! Exits with code (TRUE when it does not fit a byte). !
 105          quit PROCEDURE (code WORD)
 106          ENTRY
 107   1        IF code < 256 THEN Exit(BYTE code) ELSE Exit(TRUE) FI
 108   4      END quit
 109        
 110          ! Returns 0. !
 111          zero PROCEDURE RETURNS (r WORD)
 112          ENTRY
 113   1        r := 0
 114   2      END zero
 115        
 116          ! Copies n bytes from src to dst. !
 117          copy PROCEDURE (src ^BYTE, dst ^BYTE, n WORD)
 118          ENTRY
 119            DO
 120   1          IF n = 0 THEN EXIT FI
 121   2          dst^ := src^
 122   3          dst := INC dst
 123   4          src := INC src
 124   5          n -= 1
 125            OD
 126   6      END copy
 127        
 128          ! Writes v as up to 4 decimal digits right-aligned into p[0..3], blanks in front. !
 129          putdec3 PROCEDURE (v WORD, p ^BYTE)
 130          LOCAL
 131            i BYTE
 132          ENTRY
 133   1        i := 3
 134   2        p := INC INC INC p
 135            DO
 136   3          p^ := BYTE (v MOD 10) + '0'
 137   4          v := v / 10
 138   5          IF i = 0 ORIF v = 0 THEN EXIT FI
 139   6          i -= 1
 140   7          p := DEC p
 141            OD
 142            DO
 143   8          IF i = 0 THEN EXIT FI
 144   9          p := DEC p
 145  10          p^ := ' '
 146  11          i -= 1
 147            OD
 148  12      END putdec3
 149        
 150          ! Writes the low byte of v as two hex digits into p. !
 151          puthex2 PROCEDURE (v WORD, p ^BYTE)
 152          ENTRY
 153   1        p^ := BYTE ((v / 16) AND %F + '0')
 154   2        IF p^ > '9' THEN p^ += 'A' - '0' - 10 FI
 155   4        p := INC p
 156   5        p^ := BYTE (v AND %F + '0')
 157   6        IF p^ > '9' THEN p^ += 'A' - '0' - 10 FI
 158   8      END puthex2
 159        
 160          ! v shifted left by n (right for n < 0, unsigned). !
 161          shift PROCEDURE (v WORD, n INTEGER) RETURNS (r WORD)
 162          ENTRY
 163   1        r := v
 164   2        IF n < 0 THEN
 165              DO
 166   3            r := r / 2
 167   4            n += 1
 168   5            IF n = 0 THEN RETURN FI
 169              OD
 170            ELSE
 171              DO
 172   6            IF n = 0 THEN EXIT FI
 173   7            r += r
 174   8            n -= 1
 175              OD
 176            FI
 177   9      END shift
 178        
 179          ! v shifted right by n. !
 180          shiftr PROCEDURE (v WORD, n INTEGER) RETURNS (r WORD)
 181          ENTRY
 182   1        r := shift(v, 0 - n)
 183   2      END shiftr
 184        
 185          ! Writes n bytes to the unit lu: the binary units 6..9 by BPUTSEQ, the others by PUTSEQ. !
 186          put PROCEDURE (lu BYTE, p ^BYTE, n WORD) RETURNS (c WORD, r BYTE)
 187          ENTRY
 188   1        IF lu
 189   2          CASE 6 7 8 9 THEN c, r := BPUTSEQ(lu, p, n)
 190            ELSE
 191   3          c, r := PUTSEQ(lu, p, n)
 192            FI
 193   4      END put
 194        
 195          ! Reads n bytes from the unit lu (BGETSEQ for 6..9, GETSEQ for the others). !
 196          get PROCEDURE (lu BYTE, p ^BYTE, n WORD) RETURNS (c WORD, r BYTE)
 197          ENTRY
 198   1        IF lu
 199   2          CASE 6 7 8 9 THEN c, r := BGETSEQ(lu, p, n)
 200            ELSE
 201   3          c, r := GETSEQ(lu, p, n)
 202            FI
 203   4      END get
 204        
 205        
 206          ! The end of the overlay (flushobj) and every file closed (units 4..9). !
 207          closeall PROCEDURE
 208          ENTRY
 209   1        flushobj
 210   2        RCODE := CLOSE(4)
 211   3        RCODE := CLOSE(6)
 212   4        RCODE := CLOSE(5)
 213   5        RCODE := CLOSE(7)
 214   6        RCODE := CLOSE(8)
 215   7        RCODE := CLOSE(9)
 216   8      END closeall
 217        
 218          ! "Assembler abort", every file closed, exit 1. !
 219          abort PROCEDURE
 220          ENTRY
 221   1        closeall
 222   2        RET_BYTE, RCODE := put(2, #abortmsg[0], 17)
 223   3        quit(1)
 224   4      END abort
 225        
 226          ! An I/O error: "Open/Read/Write/Seek error on" and the file of the unit iolun (2, 3 standard output, 4 source,
 227            5 listing, 6 object, 7 intermediate, 8 relocation, 9 temporary object), then abort. !
 228          fatal PROCEDURE (code BYTE)
 229          LOCAL
 230            msg ^BYTE
 231            len WORD
 232            op ^BYTE
 233          ENTRY
 234   1        IF code
 235   2          CASE 1 THEN op := #m_open[0]
 236   3          CASE 2 THEN op := #m_read[0]
 237   4          CASE 3 THEN op := #m_write[0]
 238   5          CASE 4 THEN op := #m_seek[0]
 239            FI
 240   6        copy(op, #errbuf[0], 6)
 241   7        RET_BYTE, RCODE := put(2, #errbuf[0], 15)
 242   8        IF iolun
 243              CASE 2 3 THEN
 244   9            msg := #m_std[0]
 245  10            len := 15
 246              CASE 4 THEN
 247  11            msg := #m_src[0]
 248  12            len := 6
 249              CASE 5 THEN
 250  13            msg := #m_lst[0]
 251  14            len := 7
 252              CASE 6 THEN
 253  15            msg := #m_obj[0]
 254  16            len := 6
 255              CASE 7 THEN
 256  17            msg := #m_int[0]
 257  18            len := 12
 258              CASE 8 THEN
 259  19            msg := #m_rel[0]
 260  20            len := 10
 261              CASE 9 THEN
 262  21            msg := #m_tmp[0]
 263  22            len := 16
 264            FI
 265  23        RET_BYTE, RCODE := put(2, msg, len)
 266  24        RET_BYTE, RCODE := put(2, #m_file[0], 6)
 267  25        abort
 268  26      END fatal
 269        
 270          ! The address of the symbol index n: in the data (wtab) below stb0index, else in the block of symchunk that holds it;
 271            NIL for 0. !
 272          symaddr PROCEDURE (n WORD) RETURNS (r PTYP)
 273          ENTRY
 274   1        IF n = 0 THEN
 275   2          r := NIL
 276            ELSE
 277   3          IF n < stb0index THEN
 278   4            r := PTYP #wtab[n]
 279              ELSE
 280   5            base := stb0index
 281   6            bp := #symchunk[0]
 282                DO
 283   7              IF bp^.lim > n THEN
 284   8                r := PTYP #bp^.tab^[n - base]
 285   9                EXIT
 286                  FI
 287  10              base := bp^.lim
 288  11              bp := INC bp
 289                OD
 290              FI
 291            FI
 292  12      END symaddr
 293        
 294          ! A block of memory for the symbol space: the rest of the data space (chlen0) first, then what getmem gives; 0
 295            when there is none. !
 296          achunk PROCEDURE RETURNS (b WORD, l WORD)
 297          ENTRY
 298   1        IF chlen0 <> 0 THEN
 299   2          b := chunk0
 300   3          l := chlen0
 301   4          chlen0 := 0
 302            ELSE
 303   5          IF chlen1 = 0 THEN getmem FI
 304   7          IF chlen1 <> 0 THEN
 305   8            b := chunk1
 306   9            l := chlen1
 307  10            chlen1 := 0
 308              ELSE
 309  11            b := 0
 310  12            l := 0
 311              FI
 312            FI
 313  13      END achunk
 314        
 315          ! The size of the type t: BYTE 1, WORD 2, LONG 4, an array its element size times its length (only the element
 316            size when f), a record its size, a type name that of its type. !
 317          getsize PROCEDURE (t WORD, f BYTE) RETURNS (v WORD)
 318          LOCAL
 319            p PTYP
 320          ENTRY
 321   1        IF t
 322   2          CASE %73 THEN v := 1
 323   3          CASE %74 THEN v := 2
 324   4          CASE %75 THEN v := 4
 325            ELSE
 326   5          p := symaddr(t)
 327   6          IF p^.kind
 328                CASE %76 THEN
 329   7              t := p^.vlo
 330   8              v := getsize(p^.vhi, FALSE)
 331   9              IF f <> TRUE THEN
 332  10                p := symaddr(t)
 333  11                v := p^.vhi * v
 334                  FI
 335  12            CASE %77 %7E THEN v := p^.vhi
 336  13            CASE %78 THEN v := getsize(p^.vlo, f)
 337              FI
 338            FI
 339  14      END getsize
 340        
 341          ! n made even (ALIGN). !
 342          fixsecsize PROCEDURE (n WORD) RETURNS (r WORD)
 343          ENTRY
 344   1        IF ALIGN <> 0 THEN r := (n + 1) AND %FFFE ELSE r := n FI
 345   4      END fixsecsize
 346        
 347        END cpu
