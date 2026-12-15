plzsys 0.00                              
   1        ! parser.p: /bin/as 0x5834..0x5af2 (PLZ/SYS), the fifth module of the overlay of pass 1 (no data of its own but the
   2          selects, 0x5e34..0x5ea2): the frame of a source (pbody: MODULE, the declarations, the procedures, END), a statement
   3          of it (stmt) and the skips after an error (skip1, skip2). Its bounds are a guess (the selects have no variables
   4          before them). Names are ours (3.1b), the data: DATA.md. !
   5        
   6        parser MODULE
   7        
   8        CONSTANT
   9          TRUE := %FF
  10          FALSE := 0
  11          HILO := 1
  12        
  13        TYPE
  14          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  15          PSYM ^SYM
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17        
  18        EXTERNAL
  19          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  20          advance PROCEDURE
  21          error PROCEDURE (BYTE)
  22          eolerror PROCEDURE (BYTE)
  23          putb PROCEDURE (BYTE)
  24          datasect PROCEDURE (BYTE)
  25          decls PROCEDURE
  26          constdec PROCEDURE
  27          typedecls PROCEDURE
  28          line PROCEDURE
  29          datastmt PROCEDURE
  30          directive PROCEDURE
  31          init PROCEDURE
  32          sections PROCEDURE
  33          iputeols PROCEDURE
  34          sectab ARRAY [15 SECT]
  35          symptr PSYM
  36          typ BYTE
  37          tok BYTE
  38          curid WORD
  39          lc WORD
  40          locmode BYTE
  41          modid WORD
  42          nextid WORD
  43          sc BYTE
  44          sflag BYTE
  45        
  46        GLOBAL
  47        
  48          ! Skips to the next block (GLOBAL, EXTERNAL, CONSTANT, INTERNAL, TYPE, END) or line. !
  49          skip1 PROCEDURE
  50          ENTRY
  51            DO
  52   1          IF tok
  53   2          CASE %B8 %C1 %C0 %C1 %C2 %B2 %A8 %7D THEN EXIT
  54              CASE %51 %52 %53 THEN
  55   3            datasect(0)
  56   4            EXIT
  57              ELSE
  58   5            advance
  59              FI
  60            OD
  61   6      END skip1
  62        
  63          ! Skips to the next statement. !
  64          skip2 PROCEDURE
  65          ENTRY
  66            DO
  67   1          IF tok
  68   2          CASE %A0 %A1 %A2 %A3 %BB %AF %AE %A8 %7D %51 %52 %53 THEN EXIT
  69              ELSE
  70   3            advance
  71              FI
  72            OD
  73   4      END skip2
  74        
  75          ! One statement of the module: GLOBAL, EXTERNAL, INTERNAL (decls with their scope), CONSTANT, TYPE, a code line
  76            outside a procedure (warning %3E), a data line, a directive. !
  77          stmt PROCEDURE
  78          ENTRY
  79   1        IF tok
  80            CASE %B8 THEN
  81   2          advance
  82   3          sflag := %10
  83   4          decls
  84            CASE %C1 THEN
  85   5          advance
  86   6          sflag := 8
  87   7          decls
  88            CASE %C2 THEN
  89   8          advance
  90   9          sflag := %80
  91  10          decls
  92            CASE %C0 THEN
  93  11          advance
  94  12          sflag := 2
  95  13          constdec
  96            CASE %B2 THEN
  97  14          advance
  98  15          sflag := %80
  99  16          typedecls
 100            CASE %A8 %7D THEN
 101  17          error(%C7)
 102  18          tok := %A8
 103            CASE %51 THEN
 104  19          eolerror(%3E)
 105  20          datasect(0)
 106              DO
 107  21            line
 108  22            IF tok = %A8 ORIF tok = %7D THEN EXIT FI
 109              OD
 110  23          IF tok = %A8 ANDIF nextid <> modid THEN
 111  24            advance
 112  25            advance
 113  26            datasect(1)
 114              FI
 115  27        CASE %52 THEN datastmt
 116  28        CASE %53 THEN directive
 117            ELSE
 118  29          eolerror(%3E)
 119  30          skip1
 120            FI
 121  31      END stmt
 122        
 123          ! The module: init, the directives in front, name MODULE (modid, the sections), its statements up to END name
 124            (error 5 for another name, %C6 for text behind it). !
 125          pbody PROCEDURE
 126          ENTRY
 127   1        init
 128            DO
 129   2          IF tok <> %53 THEN EXIT FI
 130   3          directive
 131            OD
 132   4        modid := curid
 133   5        sections
 134   6        IF typ <> %54 THEN
 135   7          eolerror(%3D)
 136   8          skip1
 137            ELSE
 138   9          symptr := symaddr(curid)
 139  10          symptr^.kind := %6B
 140  11          advance
 141  12          IF tok = %B9 THEN
 142  13            advance
 143              ELSE
 144  14            eolerror(%3D)
 145  15            skip1
 146              FI
 147            FI
 148            DO
 149  16          IF tok = %A8 ORIF tok = %7D THEN EXIT FI
 150  17          datasect(1)
 151  18          stmt
 152            OD
 153  19        advance
 154  20        IF curid <> modid THEN error(5) FI
 155  22        advance
 156  23        IF tok <> %7D THEN
 157  24          error(%C6)
 158              DO
 159  25            advance
 160  26            IF tok = %7D THEN EXIT FI
 161              OD
 162            FI
 163  27        iputeols
 164  28        IF locmode = 0 ANDIF sc <> %FF ANDIF sectab[sc].f < lc THEN sectab[sc].f := lc FI
 165  30      END pbody
 166        
 167          ! A register number (vlo of the current token) into opbuffer; warning %5C for register 0 where it is not allowed. !
 168          pname PROCEDURE (f BYTE)
 169          LOCAL
 170            p PSYM
 171          ENTRY
 172   1        p := symaddr(curid)
 173   2        putb(%20)
 174   3        putb(BYTE p^.vlo)
 175   4        IF HILO = 1 ANDIF f = %FF ANDIF p^.vlo = 0 THEN eolerror(%5C) FI
 176   6      END pname
 177        END parser
