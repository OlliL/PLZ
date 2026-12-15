plzsys 0.00                              
   1        ! OutParm.p: /usr/lib/plzcg2 0xb604..0xbe68 (PLZ/SYS), its data 0x8ed4..0x96e0: the results of a call !
   2        
   3        outparm MODULE
   4        
   5        CONSTANT
   6          SBYTE := 1
   7          MREG := 2
   8          SWORD := 3
   9          ZSTI := 6
  10          SLONG := 7
  11          SQUAD := %0F
  12          ZBIN := %0F
  13          ZUOP := %10
  14          ZCNV := %12
  15          ZRTNTYP := %1E
  16          ZSTM := %23
  17          SVOID := %FF
  18        
  19        TYPE
  20          PDESC ^DESC
  21          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  22          PNODE ^NODE
  23          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  24          OPAR RECORD [size WORD reg WORD off WORD]
  25          PREG RECORD [reg WORD bits WORD test WORD size WORD]
  26        
  27        EXTERNAL
  28          fatal PROCEDURE (BYTE)
  29          setreg PROCEDURE (PDESC WORD)
  30          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  31          pushparm PROCEDURE (WORD WORD)
  32          movesp PROCEDURE (WORD)
  33          resreg PROCEDURE (WORD) RETURNS (WORD WORD)
  34          placeparms PROCEDURE (PNODE) RETURNS (WORD)
  35          adddepth PROCEDURE (INTEGER)
  36          addouter PROCEDURE (WORD)
  37          pushdepth PROCEDURE
  38          popdepth PROCEDURE
  39          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  40          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  41          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  42          nodeval2 PROCEDURE (PNODE) RETURNS (WORD)
  43          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  44          nodeflags PROCEDURE (PNODE) RETURNS (BYTE)
  45          parent PROCEDURE (PNODE) RETURNS (PNODE)
  46          addflag PROCEDURE (PNODE BYTE)
  47          dresult DESC
  48          nout WORD
  49          newcall BYTE
  50        
  51        INTERNAL
  52          sccsid ARRAY [* BYTE] := '@[$]/plz/cg/cg2/OutParm.p%T1.2 02/07/82 11:12:14 - 87wega3.2c.%00'
  53          regstaken WORD
  54          outregs ARRAY [22 PREG] := [[9 %10 %10 1] [%0A %30 %30 2] [%0B %30 %20 1] [%0C %F0 %F0 4] [%0D %70 %40 1] [%0E %F0
  55              %C0 2] [%0F %F0 %80 1] [%0101 %01F0 %0100 1] [%0102 %03F0 %0300 2] [%0103 %03F0 %0200 1] [%0104 %0FF0 %0F00 4]
  56              [%0105 %07F0 %0400 1] [%0106 %0FF0 %0C00 2] [%0107 %0FF0 %0800 1] [%0108 %FFF0 %FF00 8] [%0109 %1FF0 %1000 1]
  57              [%010A %3FF0 %3000 2] [%010B %3FF0 %2000 1] [%010C %FFF0 %F000 4] [%010D %4FF0 %4000 1] [%010E %FFF0 %C000 2]
  58              [%010F %FFF0 %8000 1]]  ! the registers for results: number, bits taken, bits that must be free, size !
  59          inregs ARRAY [22 PREG] := [[%010D %4000 %4000 1] [%010E %C000 %C000 2] [%010F %C000 %8000 1] [%010C %F000 %F000 4]
  60              [%0109 %D000 %1000 1] [%010A %F000 %3000 2] [%010B %F000 %2000 1] [%0105 %F400 %0400 1] [%0106 %FC00 %0C00 2]
  61              [%0107 %FC00 %0800 1] [%0104 %FF00 %0F00 4] [%0101 %FD00 %0100 1] [%0102 %FF00 %0300 2] [%0103 %FF00 %0200 1]
  62              [%0108 %FF00 %FF00 8] [%0D %FF40 %40 1] [%0E %FFC0 %C0 2] [%0F %FFC0 %80 1] [%0C %FFF0 %F0 4] [9 %FFD0 %10 1]
  63              [%0A %FFF0 %30 2] [%0B %FFF0 %20 1]]  ! the registers for parameters !
  64          outparms ARRAY [256 OPAR]  ! the results of a call in a statement !
  65          noutparm WORD
  66          curparm WORD
  67          stackoff WORD
  68        
  69        GLOBAL
  70        
  71          callparms PROCEDURE (p PNODE, reslen WORD) RETURNS (len INTEGER)
  72          LOCAL
  73            q PNODE
  74            op BYTE
  75            q1 PNODE
  76            reg WORD
  77          ENTRY
  78   1        q := parent(p)
  79   2        op := nodeop(q)
  80   3        IF op = ZCNV ORIF op = ZBIN ORIF op = ZRTNTYP ORIF op = ZUOP THEN addflag(p, %10) FI
  81   5        IF newcall = 0 ANDIF nout > 1 THEN fatal(250) FI
  82   7        IF newcall = 1 ANDIF nout > 1 THEN
  83   8          newcall := 0
  84   9          nout := 1
  85  10          addflag(p, 1)
  86  11          movesp(reslen)
  87  12          IF INTEGER reslen > 0 THEN
  88  13            popdepth
  89  14            adddepth(INTEGER reslen)
  90  15            pushdepth
  91              FI
  92            ELSE
  93  16          q1 := son(p, 0)
  94  17          IF nodesize(q1) = SVOID THEN
  95  18            reg, reslen := resreg(nodeval2(q1))
  96  19            IF INTEGER reslen > 0 THEN
  97  20              movesp(reslen)
  98  21              popdepth
  99  22              adddepth(INTEGER reslen)
 100  23              pushdepth
 101                FI
 102  24            IF newcall = 1 THEN
 103  25              addflag(p, 2)
 104  26              newcall := 0
 105  27              nout := 1
 106                ELSE
 107  28              addflag(p, 4)
 108                FI
 109              ELSE
 110  29            IF newcall = 1 THEN
 111  30              addflag(p, 8)
 112  31              newcall := 0
 113  32              nout := 1
 114                ELSE
 115  33              fatal(250)
 116                FI
 117              FI
 118            FI
 119  34        len := INTEGER placeparms(p)
 120  35        movesp(WORD len)
 121  36        IF len > 0 THEN
 122  37          popdepth
 123  38          adddepth(len)
 124  39          pushdepth
 125            FI
 126  40      END callparms
 127        
 128        INTERNAL
 129        
 130          findouts PROCEDURE (p PNODE)
 131          LOCAL
 132            q PNODE
 133            size WORD
 134          ENTRY
 135   1        IF nodeop(p)
 136            CASE ZSTI THEN
 137   2          noutparm += 1
 138   3          IF nodesize(p)
 139              CASE SBYTE THEN
 140   4            size := 1
 141              CASE SWORD THEN
 142   5            size := 2
 143              CASE SLONG THEN
 144   6            size := 4
 145              FI
 146   7          outparms[noutparm].size := size
 147            CASE ZSTM THEN
 148   8          noutparm += 1
 149   9          size := nodeval(p)
 150  10          outparms[noutparm].size := size
 151            ELSE
 152  11          RETURN
 153            FI
 154  12        q := son(p, 0)
 155  13        findouts(q)
 156  14        q := son(p, 1)
 157  15        findouts(q)
 158  16      END findouts
 159        
 160        GLOBAL
 161        
 162          initstkoff PROCEDURE
 163          ENTRY
 164   1        stackoff := 0
 165   2      END initstkoff
 166        
 167          evenstkoff PROCEDURE
 168          ENTRY
 169   1        IF stackoff AND 1 = 1 THEN stackoff += 1 FI
 170   3      END evenstkoff
 171        
 172        INTERNAL
 173        
 174          stkoff PROCEDURE (size WORD) RETURNS (off WORD)
 175          ENTRY
 176   1        IF size > 1 ANDIF stackoff AND 1 = 1 THEN stackoff += 1 FI
 177   3        off := stackoff
 178   4        stackoff += size
 179   5      END stkoff
 180        
 181        GLOBAL
 182        
 183          ! A register by its size, else a place on the stack. !
 184          takeparm PROCEDURE (size WORD, out BYTE) RETURNS (reg WORD, off WORD)
 185          LOCAL
 186            u1 WORD
 187            k BYTE
 188            r WORD
 189            bits WORD
 190            test WORD
 191            u2 WORD
 192          ENTRY
 193   1        k := 0
 194            DO
 195   2          IF k >= %16 THEN
 196   3            regstaken := %FFFF
 197   4            reg := %FFFF
 198   5            off := stkoff(size)
 199   6            EXIT
 200              FI
 201   7          IF size
 202              CASE 1 THEN
 203              CASE 2 THEN
 204              CASE 4 THEN
 205              CASE 8 THEN
 206              ELSE
 207   8            regstaken := %FFFF
 208   9            reg := %FFFF
 209  10            off := stkoff(size)
 210  11            EXIT
 211              FI
 212  12          IF out = 1 ANDIF outregs[k].size = size THEN
 213  13            r := outregs[k].reg
 214  14            bits := outregs[k].bits
 215  15            test := outregs[k].test
 216  16            IF test AND regstaken = 0 THEN
 217  17              reg := r
 218  18              regstaken := regstaken OR bits
 219  19              off := %FFFF
 220  20              EXIT
 221                FI
 222              FI
 223  21          IF out = 0 ANDIF inregs[k].size = size THEN
 224  22            r := inregs[k].reg
 225  23            bits := inregs[k].bits
 226  24            test := inregs[k].test
 227  25            IF test AND regstaken = 0 THEN
 228  26              reg := r
 229  27              regstaken := regstaken OR bits
 230  28              off := %FFFF
 231  29              EXIT
 232                FI
 233              FI
 234  30          k += 1
 235            OD
 236  31      END takeparm
 237        
 238          initparms PROCEDURE
 239          ENTRY
 240   1        regstaken := %0F
 241   2      END initparms
 242        
 243        INTERNAL
 244        
 245          placeouts PROCEDURE RETURNS (len WORD)
 246          LOCAL
 247            k WORD
 248            size WORD
 249            reg WORD
 250            off WORD
 251          ENTRY
 252   1        IF noutparm <> 0 THEN
 253   2          initparms
 254   3          initstkoff
 255   4          k := noutparm
 256   5          len := 0
 257              DO
 258   6            IF INTEGER k < 1 THEN EXIT FI
 259   7            size := outparms[k].size
 260   8            reg, off := takeparm(size, 1)
 261   9            outparms[k].reg := reg
 262  10            outparms[k].off := off
 263  11            k -= 1
 264              OD
 265  12          IF off = %FFFF THEN
 266  13            len := 0
 267              ELSE
 268  14            len := off + size
 269  15            len += len AND 1
 270              FI
 271            FI
 272  16      END placeouts
 273        
 274        GLOBAL
 275        
 276          outparams PROCEDURE (p PNODE) RETURNS (len WORD, n WORD)
 277          ENTRY
 278   1        noutparm := 0
 279   2        findouts(p)
 280   3        IF noutparm = 0 THEN
 281   4          len := 0
 282   5          n := 0
 283            ELSE
 284   6          len := placeouts
 285   7          n := noutparm
 286   8          curparm := n
 287            FI
 288   9      END outparams
 289        
 290        INTERNAL
 291        
 292          regresult PROCEDURE (reg WORD, size BYTE) RETURNS (r PDESC)
 293          ENTRY
 294   1        r := newdesc(MREG, size)
 295   2        IF size = SBYTE THEN
 296   3          setreg(r, reg)
 297            ELSE
 298   4          setreg(r, reg)
 299            FI
 300   5      END regresult
 301        
 302        GLOBAL
 303        
 304          callresult PROCEDURE (p PNODE, o PDESC) RETURNS (r PDESC)
 305          LOCAL
 306            q PNODE
 307            flags BYTE
 308            size BYTE
 309            n WORD
 310            reg WORD
 311          ENTRY
 312   1        r := o
 313   2        q := son(p, 0)
 314   3        n := nodeval2(q)
 315   4        IF n
 316            CASE 1 THEN
 317   5          size := SBYTE
 318   6          reg := 9
 319            CASE 2 THEN
 320   7          size := SWORD
 321   8          reg := %0A
 322            CASE 4 THEN
 323   9          size := SLONG
 324  10          reg := %0C
 325            CASE 8 THEN
 326  11          size := SQUAD
 327  12          reg := %0108
 328            ELSE
 329  13          RETURN
 330            FI
 331  14        flags := nodeflags(p)
 332  15        IF flags AND 2 = 2 ORIF flags AND 4 = 4 THEN
 333  16          IF flags AND %10 = %10 ORIF size = SQUAD THEN
 334  17            pushparm(reg, n)
 335  18            IF n
 336                CASE 1 2 THEN
 337  19              addouter(2)
 338                CASE 4 8 THEN
 339  20              addouter(n)
 340                FI
 341              ELSE
 342  21            r := regresult(reg, size)
 343              FI
 344            FI
 345  22      END callresult
 346        
 347          nextout PROCEDURE (o PDESC) RETURNS (r PDESC, size WORD, off WORD)
 348          LOCAL
 349            reg WORD
 350            sz BYTE
 351          ENTRY
 352   1        IF INTEGER curparm < 1 THEN fatal(249) FI
 353   3        size := outparms[curparm].size
 354   4        reg := outparms[curparm].reg
 355   5        off := outparms[curparm].off
 356   6        IF size
 357            CASE 1 THEN
 358   7          sz := SBYTE
 359            CASE 2 THEN
 360   8          sz := SWORD
 361            CASE 4 THEN
 362   9          sz := SLONG
 363            CASE 8 THEN
 364  10          sz := SQUAD
 365            FI
 366  11        IF reg <> %FFFF THEN
 367  12          r := regresult(reg, sz)
 368            ELSE
 369  13          r := #dresult
 370            FI
 371  14        curparm -= 1
 372  15      END nextout
 373        
 374          nextsize PROCEDURE RETURNS (size WORD)
 375          ENTRY
 376   1        IF INTEGER curparm < 1 THEN
 377   2          size := 0
 378            ELSE
 379   3          size := outparms[curparm].size
 380            FI
 381   4      END nextsize
 382        
 383          resdesc PROCEDURE (p PNODE, o PDESC) RETURNS (r PDESC)
 384          LOCAL
 385            u1 ARRAY [12 BYTE]
 386            flags BYTE
 387          ENTRY
 388   1        flags := nodeflags(p)
 389   2        IF flags AND 1 = 1 THEN
 390   3          r := NIL
 391            ELSE
 392   4          IF flags AND 2 = 2 ORIF flags AND 4 = 4 THEN
 393   5            r := o
 394              ELSE
 395   6            IF flags AND 8 = 8 THEN
 396   7              r := o
 397                ELSE
 398   8              fatal(248)
 399                FI
 400              FI
 401            FI
 402   9      END resdesc
 403        
 404        END outparm
