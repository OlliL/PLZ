plzsys 0.00                              
   1        ! ProcDatSec.p: /usr/bin/plzcg 0x2d04..0x323c (PLZ/SYS), its data 0x618c..0x6206: the files; the data section of the Z
   2          code copied into the object file !
   3        
   4        procdatsec MODULE
   5        
   6        CONSTANT
   7          LUZ := 4
   8          RSECT := 4
   9          LUOBJ := 5
  10          RGLOB := 5
  11          LUTMP := 6
  12          RMISC := 7
  13          LULST := 8
  14          LUDBG := %0A
  15          RLINE := %0A
  16          RCASE := %0B
  17          RSW := %0F
  18          RBYTE := %20
  19          RWORD := %21
  20          RLONG := %22
  21          REXT := %23
  22          RREL := %25
  23          RNREP := %41
  24          ROFFS := %45
  25        
  26        TYPE
  27          PB ^BYTE
  28          PLNK ^LNK
  29          LNK RECORD [pos WORD next PLNK]
  30          PAIR RECORD [val WORD adr WORD]
  31          PTAB ARRAY [64 PAIR]
  32          PLTAB ^LTAB
  33          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  34          PPTAB ^PTAB
  35        
  36        EXTERNAL
  37          openin PROCEDURE (BYTE PB)
  38          openupd PROCEDURE (BYTE PB)
  39          openout PROCEDURE (BYTE PB)
  40          getzw PROCEDURE RETURNS (WORD)
  41          putow PROCEDURE (WORD)
  42          copyb PROCEDURE RETURNS (BYTE)
  43          copyw PROCEDURE RETURNS (WORD)
  44          copyn PROCEDURE (BYTE)
  45          where PROCEDURE RETURNS (WORD)
  46          alloc PROCEDURE (WORD BYTE) RETURNS (PPTAB)
  47          fatal PROCEDURE (BYTE)
  48          checkesc PROCEDURE
  49          copyname PROCEDURE (PB PB) RETURNS (PB PB)
  50          skipblanks PROCEDURE
  51          hasz PROCEDURE (PB) RETURNS (BYTE)
  52          setext PROCEDURE (PB PB)
  53          options PROCEDURE
  54          files ARRAY [11 PB]
  55          codesize WORD
  56          namebuf ARRAY [80 BYTE]
  57          adrsize BYTE
  58          optlist BYTE
  59          opttree BYTE
  60          optshare BYTE
  61          optverb BYTE
  62          optdebug BYTE
  63          newz BYTE
  64          linetabs PLTAB
  65          globprocs PLNK
  66          cmdptr PB
  67          nameptr PB
  68          extz ARRAY [3 BYTE]
  69          nameout ARRAY [6 BYTE]
  70          noext BYTE
  71          extl ARRAY [3 BYTE]
  72          extd ARRAY [3 BYTE]
  73        
  74        INTERNAL
  75          sccsid ARRAY [* BYTE] := '@[$]ProcDatSec.p%T1.1 11/05/81 11:57:24 - 87wega3.2c.%00'
  76          lastglob PLNK
  77          lasttab PLTAB
  78        
  79        GLOBAL
  80        
  81          openall PROCEDURE (line PB)
  82          LOCAL
  83            last PB
  84          ENTRY
  85   1        optlist := 0
  86   2        opttree := 0
  87   3        optshare := 0
  88   4        optverb := 0
  89   5        optdebug := 0
  90   6        cmdptr := line
  91   7        nameptr := #namebuf[0]
  92   8        skipblanks
  93   9        options
  94  10        IF files[4] = NIL THEN fatal(1) FI
  95  12        IF hasz(files[4]) = 0 THEN setext(files[4], #extz[0]) FI
  96  14        openin(LUZ, files[4])
  97  15        openupd(LUTMP, NIL)
  98  16        IF files[5] = NIL THEN
  99  17          files[5] := nameptr
 100  18          last, nameptr := copyname(#nameout[0], nameptr)
 101            ELSE
 102  19          setext(files[5], #noext)
 103            FI
 104  20        openupd(LUOBJ, files[5])
 105  21        IF optlist = 1 ORIF opttree = 1 THEN
 106  22          IF files[8] = NIL THEN
 107  23            files[8] := nameptr
 108  24            last, nameptr := copyname(files[4], nameptr)
 109  25            setext(files[8], #extl[0])
 110              FI
 111  26          openout(LULST, files[8])
 112            FI
 113  27        IF optdebug = 1 THEN
 114  28          IF files[%0A] = NIL THEN
 115  29            files[%0A] := nameptr
 116  30            last, nameptr := copyname(files[4], nameptr)
 117  31            setext(files[%0A], #extd[0])
 118              FI
 119  32          openout(LUDBG, files[%0A])
 120            FI
 121  33      END openall
 122        
 123        INTERNAL
 124        
 125          addglob PROCEDURE
 126          LOCAL
 127            p PLNK
 128          ENTRY
 129   1        p := PLNK alloc(RSECT, adrsize)
 130   2        p^.pos := where - 4
 131   3        p^.next := NIL
 132   4        IF globprocs = NIL THEN
 133   5          globprocs := p
 134            ELSE
 135   6          lastglob^.next := p
 136            FI
 137   7        lastglob := p
 138   8      END addglob
 139        
 140          ! A table of statement numbers: the addresses come in pass 3. !
 141          addlines PROCEDURE (n BYTE)
 142          LOCAL
 143            p PLTAB
 144            k BYTE
 145          ENTRY
 146   1        p := PLTAB alloc(WORD n * 4 + 6, adrsize)
 147   2        p^.pos := where
 148   3        p^.next := NIL
 149   4        p^.n := n
 150   5        k := 0
 151            DO
 152   6          IF k = n THEN EXIT FI
 153   7          p^.tab[k].val := getzw
 154   8          p^.tab[k].adr := getzw
 155   9          putow(0)
 156  10          putow(0)
 157  11          k += 1
 158            OD
 159  12        IF linetabs = NIL THEN
 160  13          linetabs := p
 161            ELSE
 162  14          lasttab^.next := p
 163            FI
 164  15        lasttab := p
 165  16      END addlines
 166        
 167        GLOBAL
 168        
 169          procdata PROCEDURE
 170          LOCAL
 171            b BYTE
 172            n BYTE
 173            w WORD
 174            len BYTE
 175            kind WORD
 176            u1 WORD
 177            x WORD
 178          ENTRY
 179   1        globprocs := NIL
 180   2        linetabs := NIL
 181            DO
 182   3          checkesc
 183   4          IF copyb
 184              CASE RSW THEN
 185   5            b := copyb
 186   6            EXIT
 187              CASE RNREP THEN
 188   7            n := copyb
 189   8            IF copyb
 190                CASE RBYTE THEN
 191                CASE RWORD THEN
 192   9              n += n
 193                CASE RLONG THEN
 194  10              n := n * 4
 195                ELSE
 196  11              fatal(120)
 197                FI
 198                DO
 199  12              IF n = 0 THEN EXIT FI
 200  13              b := copyb
 201  14              n -= 1
 202                OD
 203              CASE RBYTE %40 THEN
 204  15            b := copyb
 205              CASE RWORD %10 ROFFS REXT THEN
 206  16            w := copyw
 207              CASE RLONG THEN
 208  17            w := copyw
 209  18            w := copyw
 210              CASE %43 %44 THEN
 211              CASE RREL THEN
 212  19            b := copyb
 213  20            w := copyw
 214              CASE RMISC THEN
 215  21            len := copyb
 216  22            copyn(len)
 217              CASE RCASE THEN
 218  23            len := copyb
 219  24            w := copyw
 220  25            w := copyw
 221  26            b := copyb
 222  27            IF b = %52 ORIF b = %62 THEN
 223  28              addlines((len - 5) / 4)
 224                ELSE
 225  29              copyn(len - 5)
 226                FI
 227              CASE RLINE THEN
 228  30            len := copyb
 229  31            w := copyw
 230  32            w := copyw
 231  33            b := copyb
 232  34            IF b = 0 THEN
 233  35              x := getzw
 234  36              IF x = %2F THEN x := %2E FI
 235  38              putow(x)
 236  39              copyn(len - 7)
 237                ELSE
 238  40              IF b = 1 THEN
 239  41                x := getzw
 240  42                IF newz = 1 THEN
 241  43                  IF x AND %8000 <> 0 THEN x := x AND %BFFF FI
 242                    ELSE
 243  45                  IF x = %2C THEN x := %2B FI
 244  47                  IF x > %37 THEN x := 0 FI
 245                    FI
 246  49                putow(x)
 247  50                copyn(len - 7)
 248                  ELSE
 249  51                copyn(len - 5)
 250                  FI
 251                FI
 252              CASE RGLOB THEN
 253  52            len := copyb
 254  53            kind := copyw
 255  54            IF kind = 1 THEN addglob FI
 256  56            w := copyw
 257  57            b := copyb
 258  58            x := getzw
 259  59            IF newz = 1 THEN
 260  60              IF x AND %8000 <> 0 THEN x := x AND %BFFF FI
 261                ELSE
 262  62              IF x = %2C THEN x := %2B FI
 263  64              IF x > %37 THEN x := 0 FI
 264                FI
 265  66            putow(x)
 266  67            copyn(len - 7)
 267              ELSE
 268  68            fatal(121)
 269              FI
 270            OD
 271  69      END procdata
 272        
 273        END procdatsec
