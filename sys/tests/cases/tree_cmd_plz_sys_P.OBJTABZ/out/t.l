plzsys 0.00                              
   1        ! P.OBJTABZ.p: /usr/bin/plzsys 0x65ea..0x6a40 (PLZ/SYS), its data 0x786c..0x7926: the types of the language, the test
   2          of types, the use of the table !
   3        
   4        objtabz MODULE
   5        
   6        CONSTANT
   7          U8000S := 1
   8          OTYPE := 3
   9          BPTR := 7
  10        
  11        TYPE
  12          PB ^BYTE
  13          POBJ ^OBJ
  14          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  15        
  16        EXTERNAL
  17          settab PROCEDURE
  18          empty3 PROCEDURE
  19          newobj PROCEDURE (PB BYTE) RETURNS (POBJ)
  20          put PROCEDURE (BYTE PB WORD)
  21          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  22          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  23          subptr PROCEDURE (PB PB) RETURNS (WORD)
  24          trace PROCEDURE (BYTE)
  25          machine BYTE
  26          objfirst POBJ
  27          objlast POBJ
  28          objmod POBJ
  29          objproc POBJ
  30          strlow PB
  31          tbyte POBJ
  32          tshort POBJ
  33          tword POBJ
  34          tint POBJ
  35          tlong POBJ
  36          tlint POBJ
  37          tpointer POBJ
  38          tarray POBJ
  39          trecord POBJ
  40          tproc POBJ
  41          tconst POBJ
  42          tlabel POBJ
  43          taddr POBJ
  44          tstring POBJ
  45          tnil POBJ
  46          textend BYTE
  47          textmax WORD
  48        
  49        INTERNAL
  50          sccsid ARRAY [* BYTE] := '@[$]P.OBJTABZ.p%T1.1 11/05/81 10:39:07 - 87wega3.2c.%00'
  51          strinit POBJ
  52          typename ARRAY [46 BYTE] := [2 %2A %42 2 %2A %57 2 %2A %58 2 %2A %53 2 %2A %49 2 %2A %45 2 %2A %5E 2 %2A %41 2 %2A
  53              %52 2 %2A %50 2 %2A %43 2 %2A %4C 2 %2A %20 2 %2A %54 2 %2A %4E 0]  ! the names of the types of the language !
  54          sizes ARRAY [16 WORD] := [1 2 4 1 2 4 2 0 0 0 2 0 2 2 2 0]  ! their sizes; addresses have 4 bytes for U8000S !
  55        
  56        GLOBAL
  57          strsave PB
  58          objsave POBJ
  59        
  60        INTERNAL
  61          minfree WORD := %FFFF  ! the least space left !
  62        
  63        GLOBAL
  64        
  65          ! The types of the language. !
  66          inittypes PROCEDURE
  67          LOCAL
  68            o POBJ
  69            i BYTE
  70            j BYTE
  71            b BYTE
  72          ENTRY
  73   1        empty3
  74   2        settab
  75   3        objlast := DEC objfirst
  76   4        IF machine = U8000S THEN
  77   5          sizes[7 - 1] := 4
  78   6          sizes[%0D - 1] := 4
  79   7          sizes[%0E - 1] := 4
  80   8          sizes[%0F - 1] := 4
  81            FI
  82   9        i := 0
  83  10        j := 0
  84            DO
  85  11          b := i + 1
  86  12          IF typename[j] = 0 THEN EXIT FI
  87  13          o := newobj(#typename[j], 1)
  88  14          o^.kind := OTYPE
  89  15          o^.val := sizes[i]
  90  16          o^.link := POBJ (WORD b)
  91  17          IF b
  92              CASE 1 THEN
  93  18            tbyte := o
  94              CASE 4 THEN
  95  19            tshort := o
  96              CASE 2 THEN
  97  20            tword := o
  98              CASE 5 THEN
  99  21            tint := o
 100              CASE 3 THEN
 101  22            tlong := o
 102              CASE 6 THEN
 103  23            tlint := o
 104              CASE 7 THEN
 105  24            tpointer := o
 106              CASE 8 THEN
 107  25            tarray := o
 108              CASE 9 THEN
 109  26            trecord := o
 110              CASE %0A THEN
 111  27            tproc := o
 112              CASE %0B THEN
 113  28            tconst := o
 114              CASE %0C THEN
 115  29            tlabel := o
 116              CASE %0D THEN
 117  30            taddr := o
 118  31            o^.typ := tpointer
 119  32            o^.link := NIL
 120              CASE %0E THEN
 121  33            tstring := o
 122  34            o^.typ := tpointer
 123  35            o^.link := tbyte
 124              CASE %0F THEN
 125  36            tnil := o
 126  37            o^.typ := tpointer
 127  38            o^.link := NIL
 128              FI
 129  39          i += 1
 130  40          j += 3
 131            OD
 132  41        objmod := INC objlast
 133  42        strinit := POBJ strlow
 134  43        objproc := objmod
 135  44      END inittypes
 136        
 137          ! Whether two types fit: the same, a constant and a number, pointers by the names of their targets. !
 138          compatible PROCEDURE (a POBJ, b POBJ) RETURNS (r BYTE)
 139          LOCAL
 140            t POBJ
 141          ENTRY
 142   1        trace(%46)
 143   2        empty3
 144   3        IF a = b THEN
 145   4          r := 1
 146            ELSE
 147   5          r := 0
 148   6          IF b = tconst ORIF b = taddr ORIF b = tstring ORIF b = tnil THEN
 149   7            t := b
 150   8            b := a
 151   9            a := t
 152              FI
 153  10          IF a = tconst THEN
 154  11            IF basetype(b) < BPTR THEN r := 1 FI
 155              ELSE
 156  13            IF basetype(a) = BPTR ANDIF basetype(b) = BPTR THEN
 157  14              IF a = tnil THEN
 158  15                r := 1
 159                  ELSE
 160  16                IF a = tstring THEN
 161  17                  IF typesize(b^.link) = 1 THEN r := 1 FI
 162                    ELSE
 163  19                  IF a = taddr ORIF a^.id = b^.id THEN r := compatible(a^.link, b^.link) FI
 164                    FI
 165                  FI
 166                FI
 167              FI
 168            FI
 169  21      END compatible
 170        
 171          ! The least space left in objtab. !
 172          chkfree PROCEDURE
 173          LOCAL
 174            n WORD
 175          ENTRY
 176   1        n := subptr(strlow, PB INC objlast)
 177   2        IF n < minfree THEN minfree := n FI
 178   4      END chkfree
 179        
 180          ! How full the table was, in percent. !
 181          pctfull PROCEDURE RETURNS (r BYTE)
 182          LOCAL
 183            n WORD
 184            pc WORD
 185          ENTRY
 186   1        n := subptr(PB strinit, PB objmod)
 187   2        pc := (n + %32) / %64
 188   3        r := BYTE (%64 - (pc / 2 + minfree) / pc)
 189   4        IF SHORT_INTEGER r < 0 THEN r := 0 FI
 190   6      END pctfull
 191        
 192          putchr PROCEDURE (lu BYTE, c BYTE)
 193          ENTRY
 194   1        put(lu, #c, 1)
 195   2      END putchr
 196        
 197          putstr PROCEDURE (lu BYTE, p PB, n WORD)
 198          ENTRY
 199   1        put(lu, p, n)
 200   2      END putstr
 201        
 202          ! The text up to a /. !
 203          puttext PROCEDURE (lu BYTE, p PB)
 204          LOCAL
 205            n WORD
 206            q PB
 207          ENTRY
 208   1        n := 0
 209   2        q := p
 210            DO
 211   3          IF q^ = textend ORIF n = textmax THEN EXIT FI
 212   4          n += 1
 213   5          q := INC q
 214            OD
 215   6        put(lu, p, n)
 216   7      END puttext
 217        
 218        END objtabz
