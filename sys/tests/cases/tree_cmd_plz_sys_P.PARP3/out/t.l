plzsys 0.00                              
   1        ! P.PARP3.p: /usr/bin/plzsys 0xb434..0xb848 (PLZ/SYS), its data 0x856a..0x85b8: one statement; expressions: sum, term,
   2          conditions. An expression returns its type (POBJ 1: a condition) and chains of jumps: jtrue, jfalse, last the jump
   3          of the last relation !
   4        
   5        parp3 MODULE
   6        
   7        CONSTANT
   8          IDENT := 1
   9          KIF := %28
  10          KFI := %29
  11          KDO := %2A
  12          KOD := %2B
  13          KEXIT := %4E
  14          KORIF := %53
  15          KANDIF := %62
  16          KREPEAT := %71
  17          KRETURN := %72
  18          NONE := %FF
  19        
  20        TYPE
  21          PB ^BYTE
  22          POBJ ^OBJ
  23          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  24        
  25        EXTERNAL
  26          newstmt PROCEDURE (WORD)
  27          binary PROCEDURE (BYTE POBJ POBJ POBJ) RETURNS (POBJ)
  28          joinchain PROCEDURE (WORD WORD) RETURNS (WORD)
  29          negjump PROCEDURE (WORD)
  30          setlabel PROCEDURE (WORD)
  31          error PROCEDURE (BYTE)
  32          errorp PROCEDURE (BYTE)
  33          empty3 PROCEDURE
  34          same PROCEDURE (PB PB BYTE) RETURNS (BYTE)
  35          next PROCEDURE
  36          trace PROCEDURE (BYTE)
  37          skipstmt PROCEDURE
  38          addop PROCEDURE RETURNS (BYTE)
  39          mulop PROCEDURE RETURNS (BYTE)
  40          exitstmt PROCEDURE
  41          returnstmt PROCEDURE
  42          repeatstmt PROCEDURE
  43          dostmt PROCEDURE
  44          idstmt PROCEDURE
  45          ifstmt PROCEDURE
  46          factor PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  47          relation PROCEDURE (POBJ) RETURNS (POBJ WORD WORD WORD)
  48          nerrors WORD
  49          tconst POBJ
  50          tok BYTE
  51          ident PB
  52          loopstart WORD
  53        
  54        INTERNAL
  55          sccsid ARRAY [* BYTE] := '@[$]P.PARP3.p%T1.1 11/05/81 11:31:33 - 87wega3.2c.%00'
  56        
  57        GLOBAL
  58        
  59          statement PROCEDURE
  60          ENTRY
  61   1        trace(%47)
  62   2        empty3
  63   3        newstmt(0)
  64   4        IF tok
  65            CASE IDENT THEN
  66   5          idstmt
  67            CASE KIF THEN
  68   6          next
  69   7          ifstmt
  70            CASE KDO THEN
  71   8          next
  72   9          dostmt
  73            CASE KRETURN THEN
  74  10          next
  75  11          returnstmt
  76            CASE KEXIT THEN
  77  12          next
  78  13          IF loopstart = %FFFF THEN
  79  14            errorp(23)
  80              ELSE
  81  15            exitstmt
  82              FI
  83            CASE KREPEAT THEN
  84  16          next
  85  17          IF loopstart = %FFFF THEN
  86  18            errorp(22)
  87              ELSE
  88  19            repeatstmt
  89              FI
  90            CASE KFI THEN
  91  20          error(30)
  92  21          next
  93            CASE KOD THEN
  94  22          error(20)
  95  23          next
  96            ELSE
  97  24          error(90)
  98  25          skipstmt
  99            FI
 100  26      END statement
 101        
 102          ! The field of the current identifier. !
 103          findfield PROCEDURE (o POBJ) RETURNS (f POBJ)
 104          ENTRY
 105   1        trace(%48)
 106   2        empty3
 107            DO
 108   3          IF o = NIL ORIF same(ident, o^.id, 0) = 1 THEN EXIT FI
 109   4          o := o^.link
 110            OD
 111   5        f := o
 112   6      END findfield
 113        
 114        INTERNAL
 115        
 116          ! factor { * / AND MOD factor }; want the type that a constant gets. !
 117          term PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 118          LOCAL
 119            op BYTE
 120            t2 POBJ
 121            nerr WORD
 122          ENTRY
 123   1        trace(%49)
 124   2        empty3
 125   3        t, jtrue, jfalse, last := factor(want)
 126   4        IF t <> NIL THEN
 127              DO
 128   5            op := mulop
 129   6            IF op = NONE THEN EXIT FI
 130   7            nerr := nerrors
 131   8            IF t <> tconst THEN want := t FI
 132  10            t2, jtrue, jfalse, last := factor(want)
 133  11            IF nerr = nerrors THEN
 134  12              IF t2 = NIL THEN
 135  13                errorp(110)
 136                  ELSE
 137  14                t := binary(op, t, t2, want)
 138                  FI
 139                FI
 140              OD
 141            FI
 142  15      END term
 143        
 144        GLOBAL
 145        
 146          ! term { + - OR XOR term } !
 147          expr PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 148          LOCAL
 149            op BYTE
 150            t2 POBJ
 151            nerr WORD
 152          ENTRY
 153   1        trace(%4A)
 154   2        empty3
 155   3        t, jtrue, jfalse, last := term(want)
 156   4        IF t <> NIL THEN
 157              DO
 158   5            op := addop
 159   6            IF op = NONE THEN EXIT FI
 160   7            nerr := nerrors
 161   8            IF t <> tconst THEN want := t FI
 162  10            t2, jtrue, jfalse, last := term(want)
 163  11            IF nerr = nerrors THEN
 164  12              IF t2 = NIL THEN
 165  13                errorp(110)
 166                  ELSE
 167  14                t := binary(op, t, t2, want)
 168                  FI
 169                FI
 170              OD
 171            FI
 172  15      END expr
 173        
 174        INTERNAL
 175        
 176          ! relation { ANDIF relation } !
 177          andcond PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 178          LOCAL
 179            j WORD
 180          ENTRY
 181   1        trace(%4B)
 182   2        empty3
 183   3        jfalse := 0
 184   4        t, jtrue, j, last := relation(want)
 185   5        IF t = POBJ 1 THEN
 186              DO
 187   6            jfalse := joinchain(jfalse, j)
 188   7            IF tok <> KANDIF THEN EXIT FI
 189   8            jfalse := joinchain(jfalse, last)
 190   9            next
 191  10            setlabel(jtrue)
 192  11            t, jtrue, j, last := relation(want)
 193  12            IF t <> POBJ 1 THEN errorp(111) FI
 194              OD
 195  14          negjump(last)
 196            FI
 197  15      END andcond
 198        
 199        GLOBAL
 200        
 201          ! andcond { ORIF andcond } !
 202          orcond PROCEDURE (want POBJ) RETURNS (t POBJ, jtrue WORD, jfalse WORD, last WORD)
 203          LOCAL
 204            j WORD
 205          ENTRY
 206   1        trace(%4C)
 207   2        empty3
 208   3        jtrue := 0
 209   4        t, j, jfalse, last := andcond(want)
 210   5        IF t = POBJ 1 THEN
 211              DO
 212   6            jtrue := joinchain(jtrue, j)
 213   7            IF tok <> KORIF THEN EXIT FI
 214   8            jtrue := joinchain(jtrue, last)
 215   9            next
 216  10            setlabel(jfalse)
 217  11            t, j, jfalse, last := andcond(want)
 218  12            IF t <> POBJ 1 THEN errorp(111) FI
 219              OD
 220  14          negjump(last)
 221            FI
 222  15      END orcond
 223        
 224        END parp3
