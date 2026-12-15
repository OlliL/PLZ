plzsys 0.00                              
   1        ! Procs.p: /usr/lib/plzcg2 0xd96e..0xdfac (PLZ/SYS), its data 0x9b1e..0x9c50: entry, end and call of a procedure !
   2        
   3        procs MODULE
   4        
   5        CONSTANT
   6          IADD := 0
   7          SNONE := 0
   8          ICALL := 3
   9          SWORD := 3
  10          MDA := 4
  11          MSTK := 8
  12          IINC := %0B
  13          ZLDM := %22
  14          ISUB := %23
  15          SVOID := %FF
  16        
  17        TYPE
  18          PB ^BYTE
  19          PDESC ^DESC
  20          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  21          PSPEC ^SPEC
  22          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  23          PNODE ^NODE
  24          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  25        
  26        EXTERNAL
  27          puttb PROCEDURE (BYTE)
  28          puttw PROCEDURE (WORD)
  29          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  30          saveregs PROCEDURE
  31          restregs PROCEDURE (PSPEC PDESC) RETURNS (PDESC)
  32          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  33          saveframe PROCEDURE (BYTE)
  34          setmem PROCEDURE (PDESC BYTE)
  35          settag PROCEDURE (PDESC BYTE WORD)
  36          setbase PROCEDURE (PDESC WORD)
  37          setval PROCEDURE (PDESC WORD)
  38          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  39          freedesc PROCEDURE (PDESC)
  40          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  41          pushparms PROCEDURE
  42          loadress PROCEDURE
  43          movesp PROCEDURE (WORD)
  44          callparms PROCEDURE (PNODE WORD) RETURNS (INTEGER)
  45          callresult PROCEDURE (PNODE PDESC) RETURNS (PDESC)
  46          resdesc PROCEDURE (PNODE PDESC) RETURNS (PDESC)
  47          pushregs PROCEDURE
  48          popregs PROCEDURE
  49          forgetall PROCEDURE
  50          setsreg PROCEDURE (PSPEC WORD)
  51          setsoff PROCEDURE (PSPEC WORD)
  52          setslen PROCEDURE (PSPEC WORD)
  53          setsbase PROCEDURE (PSPEC WORD)
  54          addouter PROCEDURE (WORD)
  55          pushdepth PROCEDURE
  56          popdepth PROCEDURE
  57          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  58          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  59          nodetag PROCEDURE (PNODE) RETURNS (BYTE)
  60          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  61          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  62          nodereg PROCEDURE (PNODE) RETURNS (WORD)
  63          nodeoff PROCEDURE (PNODE) RETURNS (WORD)
  64          nodedepth PROCEDURE (PNODE) RETURNS (BYTE)
  65          nodelen PROCEDURE (PNODE) RETURNS (WORD)
  66          nodesons PROCEDURE (PNODE) RETURNS (BYTE)
  67          segment BYTE
  68          regsp WORD
  69          regsused ARRAY [256 BYTE]
  70          procno BYTE
  71          dresult DESC
  72          dconst DESC
  73          outlen WORD
  74          spush SPEC
  75          sregparm SPEC
  76          sstkparm SPEC
  77        
  78        INTERNAL
  79          sccsid ARRAY [* BYTE] := '@[$]/plz/cg/cg2/Procs.p%T1.2 02/07/82 11:12:52 - 87wega3.2c.%00'
  80        
  81        GLOBAL
  82          loclen WORD
  83        
  84        INTERNAL
  85          y9B5C ARRAY [19 BYTE] := [%FE 8 %0D 6 %19 7 3 %0E 2 %0C %FD 6 %19 7 3 %0E 2 %0C %FD]
  86          ! the code of the entry and of the end; %FE: here comes the length of the frame, %FD: the end !
  87          entryseg ARRAY [59 BYTE] := [6 %19 7 3 %0E 2 %0C 6 %0E 7 2 %0C 2 %0E %FE 8 %0F %FD 9 %0B 3 2 %0F 1 0 1 0 4 %FE %0B
  88              %0D 7 %1B 0 %0C 0 1 0 8 %FD 9 %0B 3 2 %0F 1 0 1 0 4 7 %1B 0 %0C 0 1 0 8 %FD]
  89          exitseg ARRAY [70 BYTE] := [6 %0E 7 2 %0E 2 %0C 6 %18 7 2 %0C 3 %0E 7 %1B 0 %0C 0 1 0 8 %FD 6 %18 3 2 0 3 %0F %FE 8
  90              %0F 6 %19 3 3 %0F 2 0 6 %19 3 3 %0F 2 %0E 6 %0E 3 2 %0E 2 %0F %FD 6 %19 3 3 %0F 2 %0E 6 %0E 3 2 %0E 2 %0F %FD]
  91          entryns ARRAY [62 BYTE] := [6 %19 3 3 %0F 2 %0E 6 %0E 3 2 %0E 2 %0F %FE 8 %0F %FD 6 %18 3 2 %0E 3 %0F 6 %18 3 2 1 3
  92              %0F %FE %0B %0F 9 %0C 0 %0C 0 1 0 8 3 1 %FD 6 %18 3 2 %0E 3 %0F 7 %1B 0 %0C 0 1 0 8 %FD]
  93          exitns ARRAY [24 BYTE] := [6 %0E 3 2 %0F 2 %0E 6 %18 3 2 %0E 3 %0F 7 %1B 0 %0C 0 1 0 8 %FD 0]
  94        
  95        INTERNAL
  96        
  97          putframe PROCEDURE (op BYTE, reg BYTE, len WORD)
  98          ENTRY
  99   1        IF len > 0 THEN
 100   2          IF len > %10 THEN
 101   3            IF op = IINC THEN
 102   4              op := IADD
 103                ELSE
 104   5              op := ISUB
 105                FI
 106              FI
 107   6          puttb(op)
 108   7          puttb(3)
 109   8          puttb(2)
 110   9          puttb(reg)
 111  10          puttb(1)
 112  11          puttb(0)
 113  12          puttb(1)
 114  13          puttw(len)
 115            FI
 116  14      END putframe
 117        
 118          putcodes PROCEDURE (p PB, len WORD)
 119          LOCAL
 120            op BYTE
 121            reg BYTE
 122            n BYTE
 123          ENTRY
 124            DO
 125   1          IF p^
 126              CASE %FD THEN
 127   2            EXIT
 128              CASE %FE THEN
 129   3            puttb(%FF)
 130   4            p := INC p
 131   5            op := p^
 132   6            p := INC p
 133   7            reg := p^
 134   8            putframe(op, reg, len)
 135   9            p := INC p
 136              ELSE
 137  10            n := p^
 138  11            p := INC p
 139  12            puttb(%FF)
 140                DO
 141  13              IF n = 0 THEN EXIT FI
 142  14              puttb(p^)
 143  15              p := INC p
 144  16              n -= 1
 145                OD
 146              FI
 147            OD
 148  17      END putcodes
 149        
 150        GLOBAL
 151        
 152          enter PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 153          LOCAL
 154            c PB
 155            u1 ARRAY [6 BYTE]
 156          ENTRY
 157   1        regsused[procno] := 0
 158   2        loclen := nodeval(p)
 159   3        forgetall
 160   4        IF segment = 1 THEN
 161   5          c := #entryseg[0]
 162            ELSE
 163   6          c := #entryns[0]
 164            FI
 165   7        putcodes(c, loclen + %0C)
 166   8        saveframe(1)
 167   9        pushparms
 168  10        r := NIL
 169  11      END enter
 170        
 171          leave PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 172          LOCAL
 173            c PB
 174          ENTRY
 175   1        loadress
 176   2        IF regsused[procno] = 1 THEN saveframe(0) FI
 177   4        IF segment = 1 THEN
 178   5          c := #exitseg[0]
 179            ELSE
 180   6          c := #exitns[0]
 181            FI
 182   7        putcodes(c, nodeval(p))
 183   8        puttb(%FC)
 184   9        r := NIL
 185  10        procno += 1
 186  11      END leave
 187        
 188          call PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 189          LOCAL
 190            s1 PSPEC
 191            s2 PSPEC
 192            s3 PSPEC
 193            q PNODE
 194            k BYTE
 195            tot WORD
 196            n WORD
 197            size WORD
 198            o2 PDESC
 199            plen WORD
 200            ncalls BYTE
 201          ENTRY
 202   1        saveregs
 203   2        s1 := #spush
 204   3        pushdepth
 205   4        plen := WORD callparms(p, outlen)
 206   5        k := 0
 207   6        ncalls := 0
 208            DO
 209   7          q := son(p, k)
 210   8          IF q = NIL THEN EXIT FI
 211   9          IF nodesize(q) = SVOID ANDIF k = 0 THEN
 212  10            k += 1
 213              ELSE
 214  11            IF nodedepth(q) > 1 ANDIF (nodedepth(q) <> 2 ORIF nodeop(q) <> ZLDM) THEN ncalls += 1 FI
 215  13            IF ncalls > 1 THEN EXIT FI
 216  14            k += 1
 217              FI
 218            OD
 219  15        k := 0
 220  16        tot := 0
 221  17        s2 := #sregparm
 222  18        s3 := #sstkparm
 223            DO
 224  19          q := son(p, k)
 225  20          IF q = NIL THEN EXIT FI
 226  21          pushregs
 227  22          r := eval(q, s1)
 228  23          IF k = 0 ANDIF r = NIL ORIF r = NIL THEN
 229  24            k += 1
 230  25            popregs
 231              ELSE
 232  26            IF ncalls > 1 THEN
 233  27              IF nodereg(q) <> %FFFF THEN
 234  28                r := coerce(r, s1)
 235  29                n := nodelen(q)
 236  30                n += n AND 1
 237  31                tot += n
 238                  ELSE
 239  32                setsoff(s3, nodeoff(q) + tot)
 240  33                setslen(s3, nodelen(q))
 241  34                r := coerce(r, s3)
 242                  FI
 243                ELSE
 244  35              IF nodereg(q) <> %FFFF THEN
 245  36                setsreg(s2, nodereg(q))
 246  37                setslen(s2, nodelen(q))
 247  38                r := coerce(r, s2)
 248                  ELSE
 249  39                setsoff(s3, nodeoff(q))
 250  40                setslen(s3, nodelen(q))
 251  41                r := coerce(r, s3)
 252                  FI
 253                FI
 254  42            freedesc(r)
 255  43            popregs
 256  44            k += 1
 257              FI
 258            OD
 259  45        IF ncalls > 1 THEN
 260  46          k := nodesons(p) - 1
 261  47          size := tot
 262              DO
 263  48            IF SHORT_INTEGER k < 0 THEN EXIT FI
 264  49            q := son(p, k)
 265  50            IF nodesize(q) = SVOID ANDIF k = 0 THEN EXIT FI
 266  51            IF nodeop(q) = ZLDM THEN
 267  52              k -= 1
 268                ELSE
 269  53              r := newdesc(MSTK, SWORD)
 270  54              setmem(r, 1)
 271  55              setbase(r, regsp)
 272  56              IF nodereg(q) <> %FFFF THEN
 273  57                setsreg(s2, nodereg(q))
 274  58                setslen(s2, nodelen(q))
 275  59                setsbase(s2, size)
 276  60                o2 := coerce(r, s2)
 277  61                freedesc(o2)
 278                  FI
 279  62              n := nodelen(q)
 280  63              n += n AND 1
 281  64              size -= n
 282  65              k -= 1
 283                FI
 284              OD
 285            FI
 286  66        r := newdesc(MDA, SNONE)
 287  67        settag(r, nodetag(p), nodeval(p))
 288  68        gen2(ICALL, SNONE, r, NIL)
 289  69        freedesc(r)
 290  70        movesp(-plen)
 291  71        addouter(-plen)
 292  72        r := #dresult
 293  73        r := callresult(p, r)
 294  74        popdepth
 295  75        r := resdesc(p, r)
 296  76        r := restregs(s, r)
 297  77      END call
 298        
 299          marker PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 300          LOCAL
 301            v WORD
 302            op BYTE
 303          ENTRY
 304   1        v := nodeval(p)
 305   2        setval(#dconst, v)
 306   3        IF v <= %10 THEN
 307   4          op := 8
 308            ELSE
 309   5          op := %23
 310            FI
 311   6        r := NIL
 312   7      END marker
 313        
 314        END procs
