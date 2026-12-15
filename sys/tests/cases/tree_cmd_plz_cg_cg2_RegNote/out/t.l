plzsys 0.00                              
   1        ! RegNote.p: /usr/lib/plzcg2 0xe6c2..0xeb92 (PLZ/SYS), its data 0x9d8a..0x9e60: which register holds which variable !
   2        
   3        regnote MODULE
   4        
   5        CONSTANT
   6          TNONE := 0
   7          MREG := 2
   8          TDATA := 2
   9          TEXT := 3
  10          MDA := 4
  11          TFRAME := 4
  12          MX := 5
  13          MBA := 6
  14        
  15        TYPE
  16          PDESC ^DESC
  17          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  18          PRN ^RN
  19          RN RECORD [reg WORD tag BYTE off WORD next PRN]
  20        
  21        EXTERNAL
  22          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  23          dtag PROCEDURE (PDESC) RETURNS (BYTE)
  24          doff PROCEDURE (PDESC) RETURNS (WORD)
  25          dbase PROCEDURE (PDESC) RETURNS (WORD)
  26          dreg PROCEDURE (PDESC) RETURNS (WORD)
  27          dindex PROCEDURE (PDESC) RETURNS (WORD)
  28          datag PROCEDURE (PDESC) RETURNS (BYTE)
  29          clearnote PROCEDURE
  30          notereg PROCEDURE (WORD)
  31          unnote PROCEDURE (WORD)
  32          sharebits PROCEDURE (WORD WORD) RETURNS (BYTE)
  33          regfp WORD
  34          regfpo WORD
  35        
  36        INTERNAL
  37          sccsid ARRAY [* BYTE] := '@[$]RegNote.p%T1.1 11/05/81 12:18:29 - 87wega3.2c.%00'
  38          rnotes ARRAY [16 RN]  ! what a register holds: a variable by tag and offset !
  39        
  40        GLOBAL
  41          notes RN
  42        
  43        INTERNAL
  44          lastnote RN
  45          freenote RN
  46        
  47        GLOBAL
  48        
  49          initnotes PROCEDURE
  50          LOCAL
  51            k BYTE
  52          ENTRY
  53   1        clearnote
  54   2        notes.next := NIL
  55   3        lastnote.next := #notes
  56   4        freenote.next := #rnotes[0]
  57   5        k := 0
  58            DO
  59   6          IF k = %0F THEN EXIT FI
  60   7          rnotes[k].next := #rnotes[k + 1]
  61   8          k += 1
  62            OD
  63   9        rnotes[%0F].next := NIL
  64  10      END initnotes
  65        
  66        INTERNAL
  67        
  68          ! None free: the oldest. !
  69          dropnote PROCEDURE
  70          LOCAL
  71            n PRN
  72          ENTRY
  73   1        IF freenote.next = NIL THEN
  74   2          n := notes.next
  75   3          notes.next := n^.next
  76   4          IF notes.next = NIL THEN lastnote.next := #notes FI
  77   6          n^.next := freenote.next
  78   7          freenote.next := n
  79            FI
  80   8      END dropnote
  81        
  82          addnote PROCEDURE (reg WORD, tag BYTE, off WORD)
  83          LOCAL
  84            n PRN
  85          ENTRY
  86   1        n := freenote.next
  87   2        freenote.next := n^.next
  88   3        lastnote.next^.next := n
  89   4        lastnote.next := n
  90   5        n^.next := NIL
  91   6        n^.reg := reg
  92   7        n^.tag := tag
  93   8        n^.off := off
  94   9      END addnote
  95        
  96          delnote PROCEDURE (n PRN, before PRN)
  97          ENTRY
  98   1        before^.next := n^.next
  99   2        IF before^.next = NIL THEN lastnote.next := before FI
 100   4        n^.next := freenote.next
 101   5        freenote.next := n
 102   6      END delnote
 103        
 104          copynote PROCEDURE (reg WORD, src WORD)
 105          LOCAL
 106            n PRN
 107          ENTRY
 108   1        n := notes.next
 109            DO
 110   2          IF n = NIL THEN EXIT FI
 111   3          IF n^.reg = src THEN
 112   4            IF freenote.next = NIL THEN EXIT FI
 113   5            addnote(reg, n^.tag, n^.off)
 114              FI
 115   6          n := n^.next
 116            OD
 117   7      END copynote
 118        
 119          isreg PROCEDURE (o PDESC) RETURNS (yes BYTE)
 120          ENTRY
 121   1        IF dmode(o) = MREG THEN
 122   2          yes := 1
 123            ELSE
 124   3          yes := 0
 125            FI
 126   4      END isreg
 127        
 128        GLOBAL
 129        
 130          ! A variable without anything added. !
 131          isvar PROCEDURE (o PDESC) RETURNS (yes BYTE)
 132          LOCAL
 133            tag BYTE
 134            atag BYTE
 135            u1 ARRAY [4 BYTE]
 136            reg WORD
 137          ENTRY
 138   1        yes := 0
 139   2        IF dmode(o)
 140            CASE MDA THEN
 141   3          tag := dtag(o)
 142   4          atag := datag(o)
 143   5          IF (tag = TDATA ORIF tag = TEXT) ANDIF atag = TNONE THEN yes := 1 FI
 144            CASE MX THEN
 145   7          tag := dtag(o)
 146   8          atag := datag(o)
 147   9          reg := dindex(o)
 148  10          IF tag = TFRAME ANDIF atag = TNONE ANDIF reg = regfpo THEN yes := 1 FI
 149            CASE MBA THEN
 150  12          tag := dtag(o)
 151  13          atag := datag(o)
 152  14          reg := dbase(o)
 153  15          IF tag = TFRAME ANDIF atag = TNONE ANDIF reg = regfp THEN yes := 1 FI
 154            FI
 155  17      END isvar
 156        
 157          forgetall PROCEDURE
 158          ENTRY
 159   1        initnotes
 160   2      END forgetall
 161        
 162          remember PROCEDURE (reg WORD, o PDESC)
 163          ENTRY
 164   1        IF isvar(o) = 1 THEN
 165   2          dropnote
 166   3          addnote(reg, dtag(o), doff(o))
 167   4          notereg(reg)
 168            ELSE
 169   5          IF isreg(o) = 1 THEN
 170   6            copynote(reg, dreg(o))
 171   7            notereg(reg)
 172   8            notereg(dreg(o))
 173              FI
 174            FI
 175   9      END remember
 176        
 177          forgetreg PROCEDURE (reg WORD)
 178          LOCAL
 179            n PRN
 180            before PRN
 181          ENTRY
 182   1        n := notes.next
 183   2        before := #notes
 184            DO
 185   3          IF n = NIL THEN EXIT FI
 186   4          IF sharebits(n^.reg, reg) = 1 THEN
 187   5            delnote(n, before)
 188   6            n := before
 189              FI
 190   7          before := n
 191   8          n := n^.next
 192            OD
 193   9        unnote(reg)
 194  10      END forgetreg
 195        
 196          ! A store: not a simple variable, all are forgotten. !
 197          forgetvar PROCEDURE (o PDESC)
 198          LOCAL
 199            n PRN
 200            before PRN
 201          ENTRY
 202   1        IF isvar(o) = 0 THEN
 203   2          forgetall
 204            ELSE
 205   3          n := notes.next
 206   4          before := #notes
 207   5          clearnote
 208              DO
 209   6            IF n = NIL THEN EXIT FI
 210   7            IF dtag(o) = n^.tag ANDIF doff(o) = n^.off THEN
 211   8              delnote(n, before)
 212   9              n := before
 213                ELSE
 214  10              notereg(n^.reg)
 215                FI
 216  11            before := n
 217  12            n := n^.next
 218              OD
 219            FI
 220  13      END forgetvar
 221        
 222        END regnote
