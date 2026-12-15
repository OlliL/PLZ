plzsys 0.00                              
   1        ! types.p: /bin/as 0x98b4..0x9b56 (PLZ/SYS), module types of the overlay of pass 1 (u8as: e.types.): types (findtype,
   2          findbasetype, typespec, typedecls). Only this module declares error and eolerror with a WORD parameter (its calls
   3          load the code with ld r7, the other modules with ldb rl7). !
   4        
   5        types MODULE
   6        
   7        CONSTANT
   8          TRUE := %FF
   9          FALSE := 0
  10        
  11        TYPE
  12          PB ^BYTE
  13          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  14          PSYM ^SYM
  15          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  16        
  17        EXTERNAL
  18          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  19          newsymbol PROCEDURE RETURNS (WORD)
  20          getsize PROCEDURE (WORD BYTE) RETURNS (WORD)
  21          error PROCEDURE (WORD)
  22          eolerror PROCEDURE (WORD)
  23          advance PROCEDURE
  24          arraytype PROCEDURE (WORD)
  25          recordec PROCEDURE (WORD)
  26          iscond PROCEDURE RETURNS (BYTE)
  27          directive PROCEDURE
  28          symptr PSYM
  29          typ BYTE
  30          tok BYTE
  31          curid WORD
  32          nostars BYTE
  33        
  34        GLOBAL
  35          ! The kind of the type t (%73 BYTE, %74 WORD, %75 LONG; type names followed). !
  36          findtype PROCEDURE (t WORD) RETURNS (k BYTE)
  37          LOCAL
  38            p PSYM
  39          ENTRY
  40   1        IF t
  41   2        CASE %73 %74 %75 THEN k := BYTE t
  42            ELSE
  43   3          p := symaddr(t)
  44   4          IF p^.kind <> %78 THEN k := p^.kind ELSE k := findtype(p^.vlo) FI
  45            FI
  46   7      END findtype
  47        
  48          ! The scalar kind under the type t: an array its element type, a record %73, %77 kept; error %FF for anything
  49            else. !
  50          findbasetype PROCEDURE (t WORD) RETURNS (k BYTE)
  51          LOCAL
  52            p PSYM
  53          ENTRY
  54   1        IF t
  55   2        CASE %73 %74 %75 THEN k := BYTE t
  56            ELSE
  57   3          p := symaddr(t)
  58   4          IF p^.kind
  59   5          CASE %78 THEN k := findbasetype(p^.vlo)
  60   6          CASE %77 THEN k := %77
  61   7          CASE %7E THEN k := %73
  62   8          CASE %76 THEN k := findbasetype(p^.vhi)
  63              ELSE
  64   9            error(%FF)
  65              FI
  66            FI
  67  10      END findbasetype
  68        
  69          ! A type: BYTE (%73), WORD (%74), LONG (%75), ARRAY, RECORD, a type name; warning %3C for anything else. !
  70          typespec PROCEDURE RETURNS (t WORD)
  71          LOCAL
  72            n WORD
  73          ENTRY
  74   1        t := %73
  75   2        IF typ
  76            CASE %50 THEN
  77   3          IF tok
  78   4          CASE %AC THEN t := %73
  79   5          CASE %B3 THEN t := %74
  80   6          CASE %D5 THEN t := %75
  81              CASE %B4 THEN
  82   7            n := newsymbol
  83   8            t := n
  84   9            arraytype(n)
  85              CASE %BA THEN
  86  10            n := newsymbol
  87  11            t := n
  88  12            recordec(n)
  89              ELSE
  90  13            eolerror(%3C)
  91              FI
  92            CASE %53 THEN
  93  14          IF tok
  94  15          CASE %78 THEN t := curid
  95              ELSE
  96              FI
  97            ELSE
  98  16          eolerror(%3C)
  99            FI
 100  17      END typespec
 101        
 102          ! TYPE: name type .. (kind %78: vhi the size, vlo the type). !
 103          typedecls PROCEDURE
 104          LOCAL
 105            et WORD
 106            sz WORD
 107            n WORD
 108          ENTRY
 109   1        nostars := TRUE
 110            DO
 111   2          IF typ <> %54 THEN
 112   3            IF tok = %53 ANDIF iscond = 0 THEN
 113   4              directive
 114   5              REPEAT
 115                FI
 116   6            IF tok = %97 THEN
 117   7              eolerror(%52)
 118   8              advance
 119                FI
 120   9            nostars := 0
 121  10            EXIT
 122              FI
 123  11          n := curid
 124  12          advance
 125  13          et := typespec
 126  14          sz := getsize(et, 0)
 127  15          symptr := symaddr(n)
 128  16          symptr^.kind := %78
 129  17          symptr^.attr := 4
 130  18          symptr^.vhi := sz
 131  19          symptr^.vlo := et
 132  20          advance
 133            OD
 134  21      END typedecls
 135        END types
