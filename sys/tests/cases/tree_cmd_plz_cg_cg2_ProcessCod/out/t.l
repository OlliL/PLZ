plzsys 0.00                              
   1        ! ProcessCod.p: /usr/lib/plzcg2 0xd820..0xd96e (PLZ/SYS), its data 0x9ae2..0x9b1e: the second pass: tree by tree from
   2          the Z code to the temporary file !
   3        
   4        processcod MODULE
   5        
   6        CONSTANT
   7          LUTTY := 2
   8          SVOID := %FF
   9        
  10        TYPE
  11          PDESC ^DESC
  12          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  13          PSPEC ^SPEC
  14          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  15          PNODE ^NODE
  16          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  17        
  18        EXTERNAL
  19          putch PROCEDURE (BYTE BYTE)
  20          resetmem PROCEDURE
  21          checkesc PROCEDURE
  22          putend PROCEDURE
  23          putstart PROCEDURE
  24          initconst PROCEDURE
  25          initdesc PROCEDURE
  26          dumptree PROCEDURE (PNODE)
  27          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  28          clearops PROCEDURE
  29          readtree PROCEDURE RETURNS (PNODE BYTE BYTE)
  30          setshort PROCEDURE
  31          outparams PROCEDURE (PNODE) RETURNS (WORD WORD)
  32          retype PROCEDURE (PNODE BYTE)
  33          expand PROCEDURE (PNODE) RETURNS (PNODE)
  34          optimize PROCEDURE (PNODE) RETURNS (PNODE)
  35          order PROCEDURE (PNODE) RETURNS (BYTE)
  36          pushregs PROCEDURE
  37          popregs PROCEDURE
  38          initregs PROCEDURE
  39          initnotes PROCEDURE
  40          initspec PROCEDURE
  41          initdepth PROCEDURE
  42          putstmt PROCEDURE (WORD)
  43          initstmt PROCEDURE
  44          initzc PROCEDURE
  45          zcpos PROCEDURE RETURNS (WORD)
  46          opttree BYTE
  47          optverb BYTE
  48        
  49        INTERNAL
  50          sccsid ARRAY [* BYTE] := '@[$]ProcessCod.p%T1.1 11/05/81 12:17:07 - 87wega3.2c.%00'
  51        
  52        GLOBAL
  53          outlen WORD
  54          nout WORD
  55          newcall BYTE
  56        
  57        GLOBAL
  58        
  59          pass2 PROCEDURE
  60          LOCAL
  61            p PNODE
  62            q PNODE
  63            cost BYTE
  64            o PDESC
  65            parms BYTE
  66            last BYTE
  67          ENTRY
  68   1        clearops
  69   2        initzc
  70   3        putstart
  71   4        initdepth
  72   5        initregs
  73   6        initnotes
  74   7        initspec
  75   8        initdesc
  76   9        initconst
  77  10        initstmt
  78  11        parms := 0
  79  12        last := 0
  80  13        setshort
  81            DO
  82  14          checkesc
  83  15          IF parms = 0 THEN putstmt(zcpos) FI
  84  17          p, parms, last := readtree
  85  18          IF last = 1 THEN EXIT FI
  86  19          IF parms <> 1 THEN
  87  20            IF opttree = 1 THEN dumptree(p) FI
  88  22            q := expand(p)
  89  23            IF q <> NIL THEN p := q FI
  90  25            IF opttree = 1 THEN dumptree(p) FI
  91  27            retype(p, SVOID)
  92  28            IF opttree = 1 THEN dumptree(p) FI
  93  30            p := optimize(p)
  94  31            IF opttree = 1 THEN dumptree(p) FI
  95  33            cost := order(p)
  96  34            IF opttree = 1 THEN dumptree(p) FI
  97  36            newcall := 1
  98  37            outlen, nout := outparams(p)
  99  38            pushregs
 100  39            o := eval(p, NIL)
 101  40            popregs
 102  41            IF optverb = 1 THEN putch(LUTTY, '+') FI
 103  43            resetmem
 104              FI
 105            OD
 106  44        putend
 107  45      END pass2
 108        
 109        END processcod
