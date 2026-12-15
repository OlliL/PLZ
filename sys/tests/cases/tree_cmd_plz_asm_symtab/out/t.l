plzsys 0.00                              
   1        ! symtab.p: /bin/as 0x51a8..0x5834 (PLZ/SYS), the fourth module of the overlay of pass 1 (no data of its own but the
   2          select of find, 0x5e28..0x5e34): the symbol table. The names hash into hashtab (2039 words, open addressing, rehash
   3          steps on, 0 ends a search, 1 marks a freed slot); a record is 8 bytes and the name, in words from nextpos up to
   4          symtab_top, then in the symchunk the memory of achunk gives (newblk, grow, borrowsym). Names are ours (3.1b), the data
   5        
   6        symtab MODULE
   7        
   8        CONSTANT
   9          TRUE := %FF
  10          FALSE := 0
  11          HILO := 1
  12        
  13        TYPE
  14          PB ^BYTE
  15          WARR ARRAY [1 WORD]
  16          PWA ^WARR
  17          BLK RECORD [lim WORD tab PWA x WORD]
  18          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  19          PSYM ^SYM
  20        
  21        EXTERNAL
  22          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  23          achunk PROCEDURE RETURNS (PWA WORD)
  24          copy PROCEDURE (PB PB WORD)
  25          error PROCEDURE (BYTE)
  26          symovf PROCEDURE
  27          hashtab ARRAY [2039 WORD]
  28          symptr PSYM
  29          lastpsym WORD
  30          sameflag BYTE
  31          cursym PSYM
  32          nextpos WORD
  33          stb0index WORD
  34          symchunk ARRAY [6 BLK]
  35          symtab_top WORD
  36        
  37        GLOBAL
  38        
  39          ! The first block of symchunk not in use (lim = %FFFF); gets its memory (achunk) when it has none. 5 when all are
  40            used. !
  41          newblk PROCEDURE RETURNS (n BYTE)
  42          ENTRY
  43   1        n := 0
  44            DO
  45   2          IF symchunk[n].lim = %FFFF THEN EXIT FI
  46   3          n += 1
  47            OD
  48   4        IF n <> 5 ANDIF symchunk[n].x = 0 THEN symchunk[n].tab, symchunk[n].x := achunk FI
  49   6      END newblk
  50        
  51          ! Moves the symbol space into the next block: the old one ends at nextpos, symtab_top becomes the end of the new one.
  52            FALSE when there is no more memory. !
  53          grow PROCEDURE RETURNS (ok BYTE)
  54          LOCAL
  55            n BYTE
  56          ENTRY
  57   1        ok := 0
  58   2        n := newblk
  59   3        IF n <> 5 ANDIF symchunk[n].x <> 0 THEN
  60   4          symchunk[n].lim := %7FFF
  61   5          IF n = 0 THEN
  62   6            stb0index := nextpos
  63              ELSE
  64   7            symchunk[n - 1].lim := nextpos
  65              FI
  66   8          symtab_top := (symchunk[n].x - 3 * 8) / 2 + nextpos
  67   9          ok := TRUE
  68            FI
  69  10      END grow
  70        
  71          ! Room for size bytes: the rest of the symbol space when it is large enough, else a new block. Returns the
  72            address and its length (0: too small). !
  73          borrowsym PROCEDURE (size WORD) RETURNS (p PSYM, len WORD)
  74          LOCAL
  75            n BYTE
  76          ENTRY
  77   1        len := (symtab_top - nextpos) * 2
  78   2        IF len > size THEN
  79   3          p := symaddr(nextpos)
  80            ELSE
  81   4          n := newblk
  82   5          p := PSYM (symchunk[n].tab)
  83   6          len := symchunk[n].x
  84   7          IF len < size THEN len := 0 FI
  85            FI
  86   9      END borrowsym
  87        
  88          ! The hash of a counted name: its characters (upper case, minus %DA) summed as words, modulo 2039. !
  89          hashname PROCEDURE (s PB) RETURNS (h WORD)
  90          LOCAL
  91            n BYTE
  92            sum WORD
  93            c BYTE
  94            w WORD
  95            p PB
  96          ENTRY
  97   1        n := (s^ AND %7F) + 1
  98   2        sum := 0
  99   3        IF HILO = 1 THEN p := PB (#w) ELSE p := NIL FI
 100   6        w := 0
 101            DO
 102   7          c := (s^ AND %5F) - %DA
 103   8          IF p <> PB (#w) THEN p := PB (#w) ELSE p := INC p FI
 104  11          p^ := c
 105  12          sum := sum + w
 106  13          n -= 1
 107  14          IF n = 0 THEN EXIT FI
 108  15          s := INC s
 109            OD
 110  16        h := sum MOD %07F7
 111  17      END hashname
 112        
 113          ! The next slot of an open-addressing search: (h + 47) modulo 2039. !
 114          rehash PROCEDURE (a WORD, b WORD) RETURNS (h WORD)
 115          ENTRY
 116   1        h := (a + %2F) MOD %07F7
 117   2      END rehash
 118        
 119          ! Returns 0 (not called in pass 1). !
 120          nohash PROCEDURE (x WORD) RETURNS (r WORD)
 121          ENTRY
 122   1        r := 0
 123   2      END nohash
 124        
 125          ! Enters the counted name s into the symbol space at nextpos with the hash slot h; error %E7 and symovf when the
 126            space is full. Returns its index. !
 127          insert PROCEDURE (s PB, h WORD) RETURNS (r WORD)
 128          LOCAL
 129            len BYTE
 130            nx WORD
 131            p PSYM
 132          ENTRY
 133   1        r := nextpos
 134   2        len := s^ AND %7F
 135   3        nx := (WORD len + 8 + 1) / 2 + nextpos
 136   4        IF nx >= symtab_top ANDIF grow = 0 THEN
 137   5          error(%E7)
 138   6          symovf
 139            ELSE
 140   7          hashtab[h] := nextpos
 141   8          p := symaddr(nextpos)
 142   9          nextpos := nx
 143  10          copy(s, #p^.len, WORD (len + 1))
 144            FI
 145  11      END insert
 146        
 147          ! Whether the symbol n has the counted name s: a hidden symbol (attr %40) does not match while sameflag is set; a
 148            permanent symbol (below lastpsym) matches a name in lower case too. !
 149          same PROCEDURE (s PB, n WORD) RETURNS (r WORD)
 150          LOCAL
 151            i BYTE
 152            len BYTE
 153            c BYTE
 154            q PB
 155            unused WORD
 156          ENTRY
 157   1        r := 0
 158   2        symptr := symaddr(n)
 159   3        IF sameflag = %FF ANDIF symptr^.attr AND %40 <> 0 THEN RETURN FI
 160   4        q := #symptr^.len
 161   5        len := s^ AND %7F
 162   6        IF q^ AND %7F <> len THEN RETURN FI
 163   7        s := INC s
 164   8        q := INC q
 165   9        i := 1
 166  10        c := s^
 167  11        IF c = %24 ANDIF q^ = c THEN
 168  12          s := INC s
 169  13          q := INC q
 170  14          c := s^
 171  15          i += 1
 172            FI
 173  16        IF n < lastpsym ANDIF c >= %61 ANDIF c <= %7A THEN
 174              DO
 175  17            c := s^
 176  18            IF c >= %41 ANDIF c <= %5A THEN RETURN FI
 177  19            IF c >= %61 ANDIF c <= %7A THEN c := c AND %DF FI
 178  21            IF q^ <> c THEN RETURN FI
 179  22            IF len <= i THEN
 180  23              r := 1
 181  24              RETURN
 182                FI
 183  25            i += 1
 184  26            s := INC s
 185  27            q := INC q
 186              OD
 187            ELSE
 188              DO
 189  28            IF s^ <> q^ THEN RETURN FI
 190  29            IF len <= i THEN
 191  30              r := 1
 192  31              RETURN
 193                FI
 194  32            i += 1
 195  33            s := INC s
 196  34            q := INC q
 197              OD
 198            FI
 199  35      END same
 200        
 201          ! Searches the counted name s in hashtab: found and the slot; else the slot to enter it (a freed one first); errors
 202            %F1, %E7 when the hashtab is full. !
 203          find PROCEDURE (s PB) RETURNS (found WORD, h WORD)
 204          LOCAL
 205            h0 WORD
 206            free WORD
 207          ENTRY
 208   1        found := 0
 209   2        free := %FFFF
 210   3        h := hashname(s)
 211   4        h0 := h
 212            DO
 213   5          IF hashtab[h]
 214              CASE 0 THEN
 215   6            IF free <> %FFFF THEN h := free FI
 216   8            RETURN
 217              CASE 1 THEN
 218   9            IF free = %FFFF THEN free := h FI
 219              ELSE
 220  11            IF same(s, hashtab[h]) = 1 THEN
 221  12              found := 1
 222  13              RETURN
 223                FI
 224              FI
 225  14          h := rehash(h, WORD s)
 226  15          IF h = h0 THEN EXIT FI
 227            OD
 228  16        IF free <> %FFFF THEN
 229  17          h := free
 230            ELSE
 231  18          error(%F1)
 232  19          error(%E7)
 233  20          symovf
 234            FI
 235  21      END find
 236        
 237          ! The index of the symbol named s; a new one is entered as undefined (kind %79). !
 238          addsymbol PROCEDURE (s PB) RETURNS (r WORD)
 239          LOCAL
 240            found WORD
 241            h WORD
 242          ENTRY
 243   1        found, h := find(s)
 244   2        IF found <> 1 THEN
 245   3          r := insert(s, h)
 246   4          cursym := symaddr(r)
 247   5          cursym^.kind := %79
 248   6          cursym^.attr := 0
 249   7          cursym^.vhi := 0
 250   8          cursym^.vlo := 0
 251   9          cursym^.grp := 0
 252            ELSE
 253  10          r := hashtab[h]
 254            FI
 255  11      END addsymbol
 256        
 257          ! A symbol without name at nextpos (a label of the assembler; len 0); returns its index. !
 258          newsymbol PROCEDURE RETURNS (r WORD)
 259          LOCAL
 260            nx WORD
 261          ENTRY
 262   1        r := nextpos
 263   2        nx := (8 + 1) / 2 + nextpos
 264   3        IF nx >= symtab_top ANDIF grow = 0 THEN
 265   4          error(%E7)
 266   5          symovf
 267            ELSE
 268   6          nextpos := nx
 269   7          symptr := symaddr(r)
 270   8          symptr^.len := 0
 271   9          symptr^.grp := 0
 272            FI
 273  10      END newsymbol
 274        END symtab
