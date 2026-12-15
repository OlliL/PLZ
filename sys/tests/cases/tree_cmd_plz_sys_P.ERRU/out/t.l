plzsys 0.00                              
   1        ! P.ERRU.p: /usr/bin/plzsys 0x4930..0x4c86 (PLZ/SYS), its data 0x063e..0x071e: the errors: of the current line and the
   2          line before they are kept in lists sorted by their position and printed below the line (puterrs) !
   3        
   4        erru MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          BA ARRAY [256 BYTE]
   9          PBA ^BA
  10          ERRS ARRAY [31 BYTE]
  11          LINE ARRAY [137 BYTE]
  12          PERRS ^ERRS
  13          PLINE ^LINE
  14        
  15        EXTERNAL
  16          numtext PROCEDURE (WORD PB BYTE BYTE) RETURNS (PB BYTE)
  17          put PROCEDURE (BYTE PB WORD)
  18          compile PROCEDURE (PB)
  19          trace PROCEDURE (BYTE)
  20          line PLINE
  21          prevpos BYTE
  22          tokpos BYTE
  23        
  24        INTERNAL
  25          sccsid ARRAY [* BYTE] := '@[$]P.ERRU.p%T1.1 11/05/81 10:36:30 - 87wega3.2c.%00'
  26          iserr BYTE  ! the current line has errors, warnings !
  27          iswarn BYTE
  28        
  29        GLOBAL
  30          iserrp BYTE  ! the line before !
  31          iswarnp BYTE
  32          nerrors WORD
  33          nwarnings WORD
  34          newline BYTE  ! the scanner has passed the end of the line before the current token !
  35        
  36        INTERNAL
  37          errbufs ARRAY [4 ERRS]  ! the number of entries, then the entries from 1 !
  38          poscur PERRS := #errbufs[0]  ! the positions and numbers of the errors of the current line !
  39          posprev PERRS := #errbufs[1]  ! of the line before !
  40          numcur PERRS := #errbufs[2]
  41          numprev PERRS := #errbufs[3]
  42          blank BYTE := ' '
  43          tabchar BYTE := 9
  44          caret BYTE := '^'
  45          crchar BYTE := %0D
  46          txerror ARRAY [* BYTE] := '***error(S)  '
  47          txwarn ARRAY [* BYTE] := '***warning(S)  '
  48        
  49        GLOBAL
  50        
  51          ! The errors of the current line become those of the line before. !
  52          nexterrs PROCEDURE
  53          LOCAL
  54            p PERRS
  55            q PERRS
  56          ENTRY
  57   1        iserrp := iserr
  58   2        iswarnp := iswarn
  59   3        iserr := 0
  60   4        iswarn := 0
  61   5        p := posprev
  62   6        posprev := poscur
  63   7        poscur := p
  64   8        q := numprev
  65   9        numprev := numcur
  66  10        numcur := q
  67  11        poscur^[0] := 0
  68  12      END nexterrs
  69        
  70        INTERNAL
  71        
  72          ! Error err at the position pos into the sorted lists poss, nums (one at a position, 30 a line); warnings are the
  73            numbers to 9. Numbers from 241 (errors of the compiler itself) only when there is no other error. !
  74          adderr PROCEDURE (err BYTE, nums PBA, flags PBA, pos BYTE, poss PERRS)
  75          LOCAL
  76            tmp BYTE
  77            n BYTE
  78            i BYTE
  79          ENTRY
  80   1        trace(0)
  81   2        IF (err < 241 ORIF nerrors <= 0) ANDIF poss^[0] < %1E THEN
  82   3          n := poss^[0]
  83   4          i := 1
  84              DO
  85   5            IF i > n THEN EXIT FI
  86   6            IF poss^[i] = pos THEN RETURN FI
  87   7            IF poss^[i] > pos THEN
  88   8              tmp := poss^[i]
  89   9              poss^[i] := pos
  90  10              pos := tmp
  91  11              tmp := nums^[i]
  92  12              nums^[i] := err
  93  13              err := tmp
  94                FI
  95  14            i += 1
  96              OD
  97  15          poss^[0] += 1
  98  16          poss^[i] := pos
  99  17          nums^[i] := err
 100  18          IF err > 9 THEN
 101  19            nerrors += 1
 102  20            flags^[0] := 1
 103              ELSE
 104  21            nwarnings += 1
 105  22            flags^[1] := 1
 106              FI
 107            FI
 108  23      END adderr
 109        
 110        GLOBAL
 111        
 112          ! An error at the current token. !
 113          error PROCEDURE (err BYTE)
 114          ENTRY
 115   1        adderr(err, PBA numcur, PBA #iserr, tokpos, poscur)
 116   2      END error
 117        
 118          ! An error at the token before (on the line before when a line end lies between). !
 119          errorp PROCEDURE (err BYTE)
 120          ENTRY
 121   1        IF newline = 0 THEN
 122   2          adderr(err, PBA numcur, PBA #iserr, prevpos, poscur)
 123            ELSE
 124   3          adderr(err, PBA numprev, PBA #iserrp, prevpos, posprev)
 125            FI
 126   4      END errorp
 127        
 128        INTERNAL
 129        
 130          ! As errorp; not used. !
 131          error2 PROCEDURE (err BYTE)
 132          ENTRY
 133   1        errorp(err)
 134   2      END error2
 135        
 136        GLOBAL
 137        
 138          ! The line of the carets, the line with the numbers. !
 139          puterrs PROCEDURE (lu BYTE)
 140          LOCAL
 141            i BYTE
 142            col BYTE
 143            n BYTE
 144            p PB
 145            len BYTE
 146            buf ARRAY [4 BYTE]
 147          ENTRY
 148   1        n := posprev^[0]
 149   2        i := 1
 150   3        col := 0
 151            DO
 152   4          IF i > n THEN EXIT FI
 153              DO
 154   5            IF posprev^[i] <= col THEN EXIT FI
 155   6            IF line^[col] = 9 THEN
 156   7              put(lu, #tabchar, 1)
 157                ELSE
 158   8              put(lu, #blank, 1)
 159                FI
 160   9            col += 1
 161              OD
 162  10          put(lu, #caret, 1)
 163  11          col += 1
 164  12          i += 1
 165            OD
 166  13        put(lu, #crchar, 1)
 167  14        IF iserrp = 1 THEN put(lu, #txerror[0], %0D) FI
 168  16        IF iswarnp = 1 THEN put(lu, #txwarn[0], %0F) FI
 169  18        i := 1
 170            DO
 171  19          IF i > n THEN EXIT FI
 172  20          p, len := numtext(WORD numprev^[i], #buf[0], %0A, 4)
 173  21          put(lu, #buf[0], 4)
 174  22          i += 1
 175            OD
 176  23        put(lu, #crchar, 1)
 177  24      END puterrs
 178        
 179          ! Calls compile. !
 180          start PROCEDURE (args PB)
 181          ENTRY
 182   1        compile(args)
 183   2      END start
 184        
 185        END erru
