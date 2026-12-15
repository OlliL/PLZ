plzsys 0.00                              
   1        ! Eval.p: /usr/lib/plzcg2 0x6ec8..0x71d8 (PLZ/SYS), its data 0x6eb6..0x6f4e: the code of a tree !
   2        
   3        eval MODULE
   4        
   5        CONSTANT
   6          ZLDC := 0
   7          ZLD := 1
   8          ZLDI := 2
   9          ZSTI := 6
  10          ZLDA := 9
  11          ZIAS := %0E
  12          ZBIN := %0F
  13          ZUOP := %10
  14          ZCNV := %12
  15          ZCJP := %13
  16          ZJMP := %14
  17          ZSJP := %15
  18          ZCALL := %16
  19          ZMST := %17
  20          ZENT := %18
  21          ZRET := %19
  22          ZNOP := %1A
  23          ZSHIFT := %1B
  24          ZLABEL := %1C
  25          ZCASE := %1D
  26          ZRTNTYP := %1E
  27          ZJM := %1F
  28          ZJMV := %20
  29          ZMOV := %21
  30          ZLDM := %22
  31          ZSTM := %23
  32          ZDISP := %2E
  33          ZMUL := %32
  34          ZDIV := %33
  35          ZMOD := %34
  36          ZKCUF := %4E
  37        
  38        TYPE
  39          PDESC ^DESC
  40          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  41          PSPEC ^SPEC
  42          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  43          PNODE ^NODE
  44          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  45        
  46        EXTERNAL
  47          fatal PROCEDURE (BYTE)
  48          binary PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  49          uneg PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  50          unary PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  51          casetab PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  52          casejump PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  53          displace PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  54          dumpnode PROCEDURE (PNODE BYTE)
  55          condjump PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  56          jump PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  57          label PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  58          literal PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  59          variable PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  60          indirect PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  61          address PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  62          assign PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  63          addassign PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  64          cmpstack PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  65          cmpblock PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  66          moveblock PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  67          pushblock PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  68          popblock PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  69          multiply PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  70          divide PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  71          convert PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  72          enter PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  73          leave PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  74          call PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  75          marker PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  76          shift PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  77          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  78          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  79          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  80        
  81        INTERNAL
  82          sccsid ARRAY [* BYTE] := '@[$]Eval.p%T1.1 11/05/81 12:10:39 - 87wega3.2c.%00'
  83        
  84        INTERNAL
  85        
  86          dumpsons PROCEDURE (p PNODE, n BYTE)
  87          LOCAL
  88            k BYTE
  89            q PNODE
  90          ENTRY
  91   1        dumpnode(p, n)
  92   2        k := 0
  93            DO
  94   3          q := son(p, k)
  95   4          IF q = NIL THEN EXIT FI
  96   5          dumpsons(q, n + 1)
  97   6          k += 1
  98            OD
  99   7      END dumpsons
 100        
 101        GLOBAL
 102        
 103          dumptree PROCEDURE (p PNODE)
 104          ENTRY
 105   1        dumpsons(p, 0)
 106   2      END dumptree
 107        
 108          ! The code of the tree p; s: how its value is wanted. !
 109          eval PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
 110          ENTRY
 111   1        IF nodeop(p)
 112            CASE ZLDC THEN
 113   2          r := literal(p, s)
 114            CASE ZLD THEN
 115   3          r := variable(p, s)
 116            CASE ZLDI THEN
 117   4          r := indirect(p, s)
 118            CASE ZLDA THEN
 119   5          r := address(p, s)
 120            CASE ZSTI THEN
 121   6          r := assign(p, s)
 122            CASE ZSHIFT THEN
 123   7          r := shift(p, s)
 124            CASE ZBIN THEN
 125   8          IF nodesub(p)
 126              CASE ZMUL THEN
 127   9            r := multiply(p, s)
 128              CASE ZDIV ZMOD THEN
 129  10            r := divide(p, s)
 130              CASE ZDISP THEN
 131  11            r := displace(p, s)
 132              ELSE
 133  12            r := binary(p, s)
 134              FI
 135            CASE ZUOP THEN
 136  13          IF nodesub(p)
 137              CASE ZKCUF THEN
 138  14            r := uneg(p, s)
 139              ELSE
 140  15            r := unary(p, s)
 141              FI
 142            CASE ZCNV THEN
 143  16          r := convert(p, s)
 144            CASE ZCJP THEN
 145  17          r := condjump(p, s)
 146            CASE ZJMP THEN
 147  18          r := jump(p, s)
 148            CASE ZCALL THEN
 149  19          r := call(p, s)
 150            CASE ZMST THEN
 151  20          r := marker(p, s)
 152            CASE ZENT THEN
 153  21          r := enter(p, s)
 154            CASE ZRET THEN
 155  22          r := leave(p, s)
 156            CASE ZLABEL THEN
 157  23          r := label(p, s)
 158            CASE ZNOP THEN
 159            CASE ZRTNTYP THEN
 160  24          r := eval(son(p, 0), s)
 161            CASE ZSJP THEN
 162  25          r := casejump(p, s)
 163            CASE ZCASE THEN
 164  26          r := casetab(p, s)
 165            CASE ZIAS THEN
 166  27          r := addassign(p, s)
 167            CASE ZJM THEN
 168  28          r := cmpblock(p, s)
 169            CASE ZJMV THEN
 170  29          r := cmpstack(p, s)
 171            CASE ZMOV THEN
 172  30          r := moveblock(p, s)
 173            CASE ZLDM THEN
 174  31          r := pushblock(p, s)
 175            CASE ZSTM THEN
 176  32          r := popblock(p, s)
 177            ELSE
 178  33          fatal(85)
 179            FI
 180  34      END eval
 181        
 182        END eval
