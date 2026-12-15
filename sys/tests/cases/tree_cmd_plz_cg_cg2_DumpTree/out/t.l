plzsys 0.00                              
   1        ! DumpTree.p: /usr/lib/plzcg2 0x6ba4..0x6ec8 (PLZ/SYS), its data 0x6a6a..0x6eb6: the trees in the listing (-t) !
   2        
   3        dumptree MODULE
   4        
   5        CONSTANT
   6          SNONE := 0
   7          SBYTE := 1
   8          TABS := 1
   9          TDATA := 2
  10          SWORD := 3
  11          TEXT := 3
  12          TFRAME := 4
  13          SLONG := 7
  14          LULST := 8
  15          SMULT := %10
  16          SCONST := %30
  17          SFLEX := %31
  18          SCONV := %32
  19          SLCALL := %33
  20          SVOID := %FF
  21        
  22        TYPE
  23          PB ^BYTE
  24          PNODE ^NODE
  25          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  26        
  27        EXTERNAL
  28          addptr PROCEDURE (PB WORD) RETURNS (PB)
  29          putch PROCEDURE (BYTE BYTE)
  30          putdec PROCEDURE (BYTE WORD)
  31          putstr PROCEDURE (BYTE PB)
  32          puthex4 PROCEDURE (BYTE PNODE)
  33          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  34          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  35          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  36          nodetag PROCEDURE (PNODE) RETURNS (BYTE)
  37          nodesign PROCEDURE (PNODE) RETURNS (BYTE)
  38          nodefirst PROCEDURE (PNODE) RETURNS (BYTE)
  39          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  40          nodeval2 PROCEDURE (PNODE) RETURNS (WORD)
  41        
  42        INTERNAL
  43          sccsid ARRAY [* BYTE] := '@[$]DumpTree.p%T1.1 11/05/81 12:10:17 - 87wega3.2c.%00'
  44          opnames ARRAY [810 BYTE] := [%7A %6C %64 %63 %20 %20 %20 %20 %20 0 %7A %6C %64 %20 %20 %20 %20 %20 %20 0 %7A %6C
  45              %64 %69 %20 %20 %20 %20 %20 0 %7A %6C %64 %66 %6C %64 %20 %20 %20 0 %7A %6C %64 %78 %20 %20 %20 %20 %20 0 %7A
  46              %73 %74 %20 %20 %20 %20 %20 %20 0 %7A %73 %74 %69 %20 %20 %20 %20 %20 0 %7A %73 %74 %66 %6C %64 %20 %20 %20 0
  47              %7A %73 %74 %78 %20 %20 %20 %20 %20 0 %7A %6C %64 %61 %20 %20 %20 %20 %20 0 %7A %69 %78 %61 %20 %20 %20 %20 %20
  48              0 %7A %63 %6C %72 %6D %20 %20 %20 %20 0 %7A %69 %6E %63 %6D %20 %20 %20 %20 0 %7A %64 %65 %63 %6D %20 %20 %20
  49              %20 0 %7A %69 %61 %73 %20 %20 %20 %20 %20 0 %7A %62 %69 %6E %20 %20 %20 %20 %20 0 %7A %75 %6F %70 %20 %20 %20
  50              %20 %20 0 %7A %69 %6E %63 %20 %20 %20 %20 %20 0 %7A %63 %6E %76 %20 %20 %20 %20 %20 0 %7A %63 %6A %70 %20 %20
  51              %20 %20 %20 0 %7A %6A %6D %70 %20 %20 %20 %20 %20 0 %7A %73 %6A %70 %20 %20 %20 %20 %20 0 %7A %63 %61 %6C %6C
  52              %20 %20 %20 %20 0 %7A %6D %73 %74 %20 %20 %20 %20 %20 0 %7A %65 %6E %74 %20 %20 %20 %20 %20 0 %7A %72 %65 %74
  53              %20 %20 %20 %20 %20 0 %7A %6E %6F %70 %20 %20 %20 %20 %20 0 %7A %73 %68 %69 %66 %74 %20 %20 %20 0 %7A %6C %61
  54              %62 %65 %6C %20 %20 %20 0 %7A %63 %61 %73 %65 %20 %20 %20 %20 0 %7A %72 %74 %6E %74 %79 %70 %20 %20 0 %7A %6A
  55              %6D %20 %20 %20 %20 %20 %20 0 %7A %6A %6D %76 %20 %20 %20 %20 %20 0 %7A %6D %6F %76 %20 %20 %20 %20 %20 0 %7A
  56              %6C %64 %6D %20 %20 %20 %20 %20 0 %7A %73 %74 %6D %20 %20 %20 %20 %20 0 %7A %65 %71 %20 %20 %20 %20 %20 %20 0
  57              %7A %6C %65 %20 %20 %20 %20 %20 %20 0 %7A %67 %65 %20 %20 %20 %20 %20 %20 0 %7A %6C %74 %20 %20 %20 %20 %20 %20
  58              0 %7A %67 %74 %20 %20 %20 %20 %20 %20 0 %7A %6E %65 %20 %20 %20 %20 %20 %20 0 %7A %75 %6C %65 %20 %20 %20 %20
  59              %20 0 %7A %75 %67 %65 %20 %20 %20 %20 %20 0 %7A %75 %6C %74 %20 %20 %20 %20 %20 0 %7A %75 %67 %74 %20 %20 %20
  60              %20 %20 0 %64 %69 %73 %70 %20 %20 %20 %20 %20 0 %7A %69 %73 %73 %20 %20 %20 %20 %20 0 %7A %61 %64 %64 %20 %20
  61              %20 %20 %20 0 %7A %73 %75 %62 %20 %20 %20 %20 %20 0 %7A %6D %75 %6C %20 %20 %20 %20 %20 0 %7A %64 %69 %76 %20
  62              %20 %20 %20 %20 0 %7A %6D %6F %64 %20 %20 %20 %20 %20 0 %7A %61 %6E %64 %20 %20 %20 %20 %20 0 %7A %69 %6F %72
  63              %20 %20 %20 %20 %20 0 %7A %78 %6F %72 %20 %20 %20 %20 %20 0 %7A %61 %62 %73 %20 %20 %20 %20 %20 0 %7A %6E %65
  64              %67 %20 %20 %20 %20 %20 0 %7A %6E %6F %74 %20 %20 %20 %20 %20 0 %7A %64 %65 %63 %20 %20 %20 %20 %20 0 %7A %73
  65              %32 %69 %20 %20 %20 %20 %20 0 %7A %62 %32 %77 %20 %20 %20 %20 %20 0 %7A %77 %32 %62 %20 %20 %20 %20 %20 0 %7A
  66              %77 %32 %6C %20 %20 %20 %20 %20 0 %7A %6C %32 %77 %20 %20 %20 %20 %20 0 %7A %62 %32 %6C %20 %20 %20 %20 %20 0
  67              %7A %6C %32 %62 %20 %20 %20 %20 %20 0 %7A %69 %32 %6C %69 %20 %20 %20 %20 0 %7A %73 %32 %6C %69 %20 %20 %20 %20
  68              0 %7A %69 %32 %73 %20 %20 %20 %20 %20 0 %7A %6C %69 %32 %73 %20 %20 %20 %20 0 %7A %6C %69 %32 %69 %20 %20 %20
  69              %20 0 %7A %62 %32 %73 %20 %20 %20 %20 %20 0 %7A %73 %32 %62 %20 %20 %20 %20 %20 0 %20 %20 %20 %20 %20 %20 %20
  70              %20 %20 0 %20 %20 %20 %20 %20 %20 %20 %20 %20 0 %20 %20 %20 %20 %20 %20 %20 %20 %20 0 %20 %20 %20 %20 %20 %20
  71              %20 %20 %20 0 %7A %6B %63 %75 %66 %20 %20 %20 %20 0 %73 %6C %61 %20 %20 %20 %20 %20 %20 0 %73 %72 %61 %20 %20
  72              %20 %20 %20 %20 0]  ! 10 characters by the operator (Z...): the names of the original !
  73          tgap ARRAY [* BYTE] := '         %00'
  74          tnosize ARRAY [* BYTE] := 'NoSize    %00'
  75          tbyte ARRAY [* BYTE] := 'Byte      %00'
  76          tword ARRAY [* BYTE] := 'Word      %00'
  77          tlong ARRAY [* BYTE] := 'Long      %00'
  78          tmult ARRAY [* BYTE] := 'Multiple  %00'
  79          tconst ARRAY [* BYTE] := 'Constant  %00'
  80          tflex ARRAY [* BYTE] := 'Flexable  %00'
  81          tconv ARRAY [* BYTE] := 'Convert   %00'
  82          tlcall ARRAY [* BYTE] := 'LongCall  %00'
  83          tvoid ARRAY [* BYTE] := 'Void      %00'
  84          twierd ARRAY [* BYTE] := 'WierdSize %00'
  85          tg ARRAY [* BYTE] := 'G %00'
  86          te ARRAY [* BYTE] := 'E %00'
  87          tl ARRAY [* BYTE] := 'L %00'
  88          tc ARRAY [* BYTE] := 'C %00'
  89          ts ARRAY [* BYTE] := 'S %00'
  90          tu ARRAY [* BYTE] := 'U %00'
  91          t2nd ARRAY [* BYTE] := '2nd %00'
  92          t1st ARRAY [* BYTE] := '1st %00'
  93          tquest ARRAY [* BYTE] := '?   %00'
  94          tcolon ARRAY [* BYTE] := ': %00'
  95        
  96        INTERNAL
  97        
  98          dumpop PROCEDURE (p PNODE)
  99          LOCAL
 100            t PB
 101          ENTRY
 102   1        t := addptr(#opnames[0], WORD nodeop(p) * %0A)
 103   2        putstr(LULST, t)
 104   3      END dumpop
 105        
 106          dumpsub PROCEDURE (p PNODE)
 107          LOCAL
 108            t PB
 109          ENTRY
 110   1        putstr(LULST, #tgap[0])
 111   2        t := addptr(#opnames[0], WORD nodesub(p) * %0A)
 112   3        putstr(LULST, t)
 113   4      END dumpsub
 114        
 115          dumpsize PROCEDURE (p PNODE)
 116          ENTRY
 117   1        IF nodesize(p)
 118            CASE SNONE THEN
 119   2          putstr(LULST, #tnosize[0])
 120            CASE SBYTE THEN
 121   3          putstr(LULST, #tbyte[0])
 122            CASE SWORD THEN
 123   4          putstr(LULST, #tword[0])
 124            CASE SLONG THEN
 125   5          putstr(LULST, #tlong[0])
 126            CASE SMULT THEN
 127   6          putstr(LULST, #tmult[0])
 128            CASE SCONST THEN
 129   7          putstr(LULST, #tconst[0])
 130            CASE SFLEX THEN
 131   8          putstr(LULST, #tflex[0])
 132            CASE SCONV THEN
 133   9          putstr(LULST, #tconv[0])
 134            CASE SLCALL THEN
 135  10          putstr(LULST, #tlcall[0])
 136            CASE SVOID THEN
 137  11          putstr(LULST, #tvoid[0])
 138            ELSE
 139  12          putstr(LULST, #twierd[0])
 140            FI
 141  13      END dumpsize
 142        
 143          dumptag PROCEDURE (p PNODE)
 144          ENTRY
 145   1        IF nodetag(p)
 146            CASE TDATA THEN
 147   2          putstr(LULST, #tg[0])
 148            CASE TEXT THEN
 149   3          putstr(LULST, #te[0])
 150            CASE TFRAME THEN
 151   4          putstr(LULST, #tl[0])
 152            CASE TABS THEN
 153   5          putstr(LULST, #tc[0])
 154            FI
 155   6      END dumptag
 156        
 157          dumpsign PROCEDURE (p PNODE)
 158          ENTRY
 159   1        IF nodesign(p)
 160            CASE 1 THEN
 161   2          putstr(LULST, #ts[0])
 162            CASE 0 THEN
 163   3          putstr(LULST, #tu[0])
 164            FI
 165   4      END dumpsign
 166        
 167          dumpfirst PROCEDURE (p PNODE)
 168          ENTRY
 169   1        IF nodefirst(p)
 170            CASE 0 THEN
 171   2          putstr(LULST, #t2nd[0])
 172            CASE 1 THEN
 173   3          putstr(LULST, #t1st[0])
 174            CASE %FF THEN
 175   4          putstr(LULST, #tquest[0])
 176            FI
 177   5      END dumpfirst
 178        
 179          dumpvals PROCEDURE (p PNODE)
 180          ENTRY
 181   1        putdec(LULST, nodeval(p))
 182   2        putch(LULST, ' ')
 183   3        putdec(LULST, nodeval2(p))
 184   4      END dumpvals
 185        
 186          indent PROCEDURE (n BYTE)
 187          ENTRY
 188            DO
 189   1          IF n = 0 THEN EXIT FI
 190   2          putch(LULST, ' ')
 191   3          putch(LULST, ' ')
 192   4          n -= 1
 193            OD
 194   5      END indent
 195        
 196        GLOBAL
 197        
 198          dumpnode PROCEDURE (p PNODE, n BYTE)
 199          ENTRY
 200   1        puthex4(LULST, p)
 201   2        putstr(LULST, #tcolon[0])
 202   3        indent(n)
 203   4        dumpop(p)
 204   5        dumpsub(p)
 205   6        dumpsize(p)
 206   7        dumptag(p)
 207   8        dumpsign(p)
 208   9        dumpfirst(p)
 209  10        dumpvals(p)
 210  11        putch(LULST, %0D)
 211  12      END dumpnode
 212        
 213        END dumptree
