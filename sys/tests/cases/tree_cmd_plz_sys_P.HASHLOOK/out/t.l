plzsys 0.00                              
   1        ! P.HASHLOOK.p: /usr/bin/plzsys 0x4cde..0x5230 (PLZ/SYS), its data 0x655c..0x6e00: the search of names: the names of
   2          the module by a hash table, those of a procedure one by one from the last !
   3        
   4        hashlook MODULE
   5        
   6        CONSTANT
   7          OFIELD := 5
   8          ODIM := %0B
   9        
  10        TYPE
  11          PB ^BYTE
  12          POBJ ^OBJ
  13          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  14        
  15        EXTERNAL
  16          error PROCEDURE (BYTE)
  17          errorp PROCEDURE (BYTE)
  18          empty3 PROCEDURE
  19          endline PROCEDURE
  20          giveup PROCEDURE
  21          addname PROCEDURE (PB) RETURNS (PB)
  22          putchr PROCEDURE (BYTE BYTE)
  23          puttext PROCEDURE (BYTE PB)
  24          putdec PROCEDURE (BYTE PB)
  25          addptr PROCEDURE (PB WORD) RETURNS (PB)
  26          subptr PROCEDURE (PB PB) RETURNS (WORD)
  27          same PROCEDURE (PB PB BYTE) RETURNS (BYTE)
  28          trace PROCEDURE (BYTE)
  29          Exit PROCEDURE (BYTE)
  30          strlow PB
  31          numwid BYTE
  32          ident PB
  33          cached BYTE
  34        
  35        INTERNAL
  36          sccsid ARRAY [* BYTE] := '@[$]P.HASHLOOK.p%T1.1 11/05/81 10:37:01 - 87wega3.2c.%00'
  37        
  38        GLOBAL
  39          objfirst POBJ  ! the first object of the table !
  40          objlast POBJ  ! the last one !
  41          objmod POBJ  ! the first one behind the types of the language !
  42          objproc POBJ  ! the first one of the procedure; = objmod outside of procedures !
  43        
  44        INTERNAL
  45          lastres POBJ  ! the result of the last search (find), NIL: nothing !
  46          lastobj POBJ  ! objlast and !
  47          lastlow POBJ  ! the lower bound at the last search !
  48          hashtab ARRAY [1024 WORD] := [%FFFF ...]  ! offsets in objtab, %FFFF free !
  49          nhash WORD
  50          nsyms WORD
  51          ncoll WORD
  52          nlook WORD
  53          ncompare WORD
  54          txstat1 ARRAY [* BYTE] := 'LOOKUPS, HASHLOOKUPS, SYMBOLCOUNT, COLLISIONS/'
  55          txstat2 ARRAY [* BYTE] := ', LOCAL_STRING_COMPARES:%R/'
  56          txhash ARRAY [* BYTE] := '%RHASH TABLE:%R/'
  57        
  58        GLOBAL
  59        
  60          ! Copies n bytes from p to q. !
  61          copy PROCEDURE (p PB, q PB, n WORD)
  62          ENTRY
  63            DO
  64   1          IF n = 0 THEN EXIT FI
  65   2          q^ := p^
  66   3          n -= 1
  67   4          q := INC q
  68   5          p := INC p
  69            OD
  70   6      END copy
  71        
  72          ! Ends the program with status 1. !
  73          quit PROCEDURE
  74          ENTRY
  75   1        Exit(1)
  76   2      END quit
  77        
  78        INTERNAL
  79        
  80          ! The hash value of a name: the product of three characters and the length. !
  81          hash PROCEDURE (id PB) RETURNS (h WORD)
  82          LOCAL
  83            n WORD
  84            p PB
  85            q PB
  86          ENTRY
  87   1        n := WORD id^
  88   2        IF n = 0 THEN
  89   3          h := 0
  90            ELSE
  91   4          p := addptr(id, WORD (INTEGER n / 2))
  92   5          q := addptr(id, n)
  93   6          id := INC id
  94   7          h := (WORD id^ * WORD p^ * WORD q^ + n) AND %03FF
  95            FI
  96   8      END hash
  97        
  98          ! The object of a name in hashtab, or NIL and the free place h. !
  99          hashfind PROCEDURE (id PB) RETURNS (o POBJ, h WORD)
 100          ENTRY
 101   1        nhash += 1
 102   2        h := hash(id)
 103            DO
 104   3          IF hashtab[h] = %FFFF THEN
 105   4            o := NIL
 106   5            EXIT
 107              FI
 108   6          o := POBJ addptr(PB objfirst, hashtab[h])
 109   7          IF same(id, o^.id, 0) = 1 THEN EXIT FI
 110   8          ncoll += 1
 111   9          h += 1
 112  10          IF h >= %0400 THEN h := 0 FI
 113            OD
 114  12      END hashfind
 115        
 116        GLOBAL
 117        
 118          ! Error 231 and the end when objects and names meet. !
 119          chktable PROCEDURE
 120          ENTRY
 121   1        IF DEC strlow <= PB INC objlast THEN
 122   2          errorp(231)
 123   3          endline
 124   4          endline
 125   5          giveup
 126            FI
 127   6      END chktable
 128        
 129          ! A new object; loc 0: its name goes into hashtab (244 when it is there). !
 130          newobj PROCEDURE (id PB, loc BYTE) RETURNS (o POBJ)
 131          LOCAL
 132            old POBJ
 133            h WORD
 134          ENTRY
 135   1        empty3
 136   2        objlast := INC objlast
 137   3        chktable
 138   4        objlast^.id := addname(id)
 139   5        objlast^.typ := NIL
 140   6        objlast^.val := %FFFF
 141   7        objlast^.kind := %FF
 142   8        objlast^.link := NIL
 143   9        o := objlast
 144  10        IF loc = 0 THEN
 145  11          old, h := hashfind(id)
 146  12          IF old <> NIL THEN
 147  13            error(244)
 148              ELSE
 149  14            nsyms += 1
 150  15            hashtab[h] := subptr(PB o, PB objfirst)
 151  16            IF nsyms >= %0400 THEN error(228) FI
 152              FI
 153            FI
 154  18      END newobj
 155        
 156        INTERNAL
 157        
 158          ! The object of the current identifier, not below low; a second search of the same token takes the result of the
 159            first. !
 160          find PROCEDURE (low POBJ) RETURNS (o POBJ)
 161          LOCAL
 162            h WORD
 163          ENTRY
 164   1        empty3
 165   2        nlook += 1
 166   3        o := NIL
 167   4        IF cached = 1 ANDIF lastobj = objlast THEN
 168   5          IF lastres = NIL THEN
 169   6            IF lastlow <= low THEN
 170   7              trace(%30)
 171   8              RETURN
 172                FI
 173              ELSE
 174   9            IF low <= lastres THEN o := lastres FI
 175  11            trace(%30)
 176  12            RETURN
 177              FI
 178            FI
 179  13        IF objproc > objmod THEN
 180  14          o := objlast
 181              DO
 182  15            IF o < objproc THEN
 183  16              o := NIL
 184  17              EXIT
 185                FI
 186  18            ncompare += 1
 187  19            IF o^.kind <> ODIM ANDIF same(ident, o^.id, 0) = 1 ANDIF o^.kind <> OFIELD THEN EXIT FI
 188  20            o := DEC o
 189              OD
 190            FI
 191  21        IF o = NIL ANDIF low = objmod THEN
 192  22          o, h := hashfind(ident)
 193            FI
 194  23        lastres := o
 195  24        lastlow := low
 196  25        lastobj := objlast
 197  26        cached := 1
 198  27        trace(%31)
 199  28      END find
 200        
 201        GLOBAL
 202        
 203          ! The object of the current identifier, NIL when it is not declared. !
 204          lookup PROCEDURE RETURNS (o POBJ)
 205          ENTRY
 206   1        o := find(objmod)
 207   2      END lookup
 208        
 209          ! A new object for the current identifier; err 99: declared already, else %FF. !
 210          declare PROCEDURE RETURNS (o POBJ, err BYTE)
 211          ENTRY
 212   1        empty3
 213   2        o := find(objproc)
 214   3        IF o <> NIL THEN
 215   4          err := 99
 216            ELSE
 217   5          err := 255
 218   6          IF objproc = objmod THEN
 219   7            o := newobj(ident, 0)
 220              ELSE
 221   8            o := newobj(ident, 1)
 222              FI
 223   9          lastres := o
 224  10          lastobj := objlast
 225            FI
 226  11      END declare
 227        
 228          ! Prints the numbers of the searches and the use of hashtab (-s). !
 229          hashstat PROCEDURE (lu BYTE)
 230          LOCAL
 231            wid BYTE
 232            i WORD
 233            stop WORD
 234          ENTRY
 235   1        wid := numwid
 236   2        numwid := 7
 237   3        puttext(lu, #txstat1[0])
 238   4        puttext(lu, #txstat2[0])
 239   5        putdec(lu, PB nlook)
 240   6        putdec(lu, PB nhash)
 241   7        putdec(lu, PB nsyms)
 242   8        putdec(lu, PB ncoll)
 243   9        putdec(lu, PB ncompare)
 244  10        puttext(lu, #txhash[0])
 245  11        i := 0
 246            DO
 247  12          IF i >= %0400 THEN EXIT FI
 248  13          stop := i + %40
 249  14          IF stop > %0400 THEN stop := %0400 + 1 FI
 250  16          putdec(lu, PB i)
 251  17          putchr(lu, %20)
 252              DO
 253  18            IF i >= stop THEN EXIT FI
 254  19            IF hashtab[i] = %FFFF THEN
 255  20              putchr(lu, %2E)
 256                ELSE
 257  21              putchr(lu, %2A)
 258                FI
 259  22            i += 1
 260              OD
 261  23          putchr(lu, %0D)
 262            OD
 263  24        numwid := wid
 264  25      END hashstat
 265        
 266        END hashlook
