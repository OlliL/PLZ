plzsys 0.00                              
   1        ! Shift.p: /usr/lib/plzcg2 0xeb92..0xed52 (PLZ/SYS), its data 0x9e60..0x9ea0: shifts; a value that is in a register
   2          already !
   3        
   4        shift MODULE
   5        
   6        CONSTANT
   7          WREG := 0
   8          MREG := 2
   9          ISLA := %1C
  10          ISLL := %1D
  11          ISRA := %1E
  12          ISRL := %1F
  13          ZSLA := %4F
  14          ZSRA := %50
  15          ZSLL := %51
  16          ZSRL := %52
  17        
  18        TYPE
  19          PDESC ^DESC
  20          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  21          PSPEC ^SPEC
  22          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  23          PNODE ^NODE
  24          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  25          PRN ^RN
  26          RN RECORD [reg WORD tag BYTE off WORD next PRN]
  27        
  28        EXTERNAL
  29          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  30          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  31          dsize PROCEDURE (PDESC) RETURNS (BYTE)
  32          dtag PROCEDURE (PDESC) RETURNS (BYTE)
  33          doff PROCEDURE (PDESC) RETURNS (WORD)
  34          setsize PROCEDURE (PDESC BYTE)
  35          setreg PROCEDURE (PDESC WORD)
  36          setval PROCEDURE (PDESC WORD)
  37          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  38          freedesc PROCEDURE (PDESC)
  39          eval PROCEDURE (PNODE PSPEC) RETURNS (PDESC)
  40          pushregs PROCEDURE
  41          popregs PROCEDURE
  42          isvar PROCEDURE (PDESC) RETURNS (BYTE)
  43          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  44          freespec PROCEDURE (PSPEC)
  45          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  46          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  47          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  48          nodesub PROCEDURE (PNODE) RETURNS (BYTE)
  49          nodesize PROCEDURE (PNODE) RETURNS (BYTE)
  50          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  51          son PROCEDURE (PNODE BYTE) RETURNS (PNODE)
  52          dconst DESC
  53          notes RN
  54        
  55        INTERNAL
  56          sccsid ARRAY [* BYTE] := '@[$]Shift.p%T1.1 11/05/81 12:19:17 - 87wega3.2c.%00'
  57        
  58        GLOBAL
  59        
  60          notedreg PROCEDURE (o PDESC) RETURNS (r PDESC)
  61          LOCAL
  62            n PRN
  63          ENTRY
  64   1        r := o
  65   2        IF isvar(o) <> 0 THEN
  66   3          n := notes.next
  67              DO
  68   4            IF n = NIL THEN EXIT FI
  69   5            IF dtag(o) = n^.tag ANDIF doff(o) = n^.off THEN
  70   6              r := newdesc(MREG, dsize(o))
  71   7              setreg(r, n^.reg)
  72   8              freedesc(o)
  73   9              EXIT
  74                FI
  75  10            n := n^.next
  76              OD
  77            FI
  78  11      END notedreg
  79        
  80          shift PROCEDURE (p PNODE, s PSPEC) RETURNS (r PDESC)
  81          LOCAL
  82            s1 PSPEC
  83            size BYTE
  84            op BYTE
  85          ENTRY
  86   1        size := nodesize(p)
  87   2        s1 := newspec(WREG, size, smin(s), sbyter(s), snot0(s))
  88   3        pushregs
  89   4        r := eval(son(p, 0), s1)
  90   5        popregs
  91   6        r := coerce(r, s1)
  92   7        setsize(#dconst, size)
  93   8        setval(#dconst, nodeval(p))
  94   9        IF nodesub(p)
  95            CASE ZSLA THEN
  96  10          op := ISLA
  97            CASE ZSRA THEN
  98  11          op := ISRA
  99            CASE ZSLL THEN
 100  12          op := ISLL
 101            CASE ZSRL THEN
 102  13          op := ISRL
 103            FI
 104  14        gen2(op, size, r, #dconst)
 105  15        freespec(s1)
 106  16      END shift
 107        
 108        END shift
