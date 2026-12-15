plzsys 0.00                              
   1        ! Fixups.p: /usr/lib/plzcg3 0x396c..0x40c8 (PLZ/SYS), its data 0x61ca..0x6548: labels and jumps: JR where it reaches,
   2          else JP !
   3        
   4        fixups MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          TABS := 1
   9          LUTTY := 2
  10          TDATA := 2
  11          ICALL := 3
  12          MDA := 4
  13          TPROG := 6
  14          LULST := 8
  15          MLAB := 9
  16          MRA := %0A
  17          IJP := %0C
  18          IJR := %0D
  19          ISJP := %27
  20          ICASE := %28
  21          ILABEL := %29
  22        
  23        TYPE
  24          PB ^BYTE
  25          PAIR RECORD [val WORD adr WORD]
  26          PTAB ARRAY [64 PAIR]
  27          PINST ^INST
  28          POPND ^OPND
  29          OPND RECORD [kind BYTE]
  30          PREGO ^REGO
  31          REGO RECORD [kind BYTE reg BYTE]
  32          PADRO ^ADRO
  33          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  34          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  35          LABT RECORD [adr WORD lab WORD jumps WORD]
  36          FIXT RECORD [adr WORD lab WORD short BYTE saved WORD inst PINST]
  37          PPTAB ^PTAB
  38        
  39        EXTERNAL
  40          putch PROCEDURE (BYTE BYTE)
  41          putdec PROCEDURE (BYTE WORD)
  42          putstr PROCEDURE (BYTE PB)
  43          fatal PROCEDURE (BYTE)
  44          addjump PROCEDURE (PINST)
  45          addtable PROCEDURE (PINST WORD)
  46          newinst PROCEDURE (BYTE BYTE) RETURNS (PINST)
  47          instop PROCEDURE (PINST) RETURNS (BYTE)
  48          instlen PROCEDURE (PINST) RETURNS (BYTE)
  49          nextinst PROCEDURE (PINST) RETURNS (PINST)
  50          operand PROCEDURE (PINST BYTE) RETURNS (POPND)
  51          setlen PROCEDURE (PINST BYTE)
  52          setopnd PROCEDURE (PINST BYTE POPND)
  53          newopnd PROCEDURE (BYTE) RETURNS (PREGO)
  54          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  55          oprel PROCEDURE (PADRO) RETURNS (BYTE WORD)
  56          opabs PROCEDURE (PADRO) RETURNS (BYTE WORD)
  57          setoprel PROCEDURE (PADRO BYTE WORD)
  58          setopabs PROCEDURE (PADRO BYTE WORD)
  59          replace PROCEDURE (PINST PINST)
  60          adrlen BYTE
  61          procs PPTAB
  62        
  63        INTERNAL
  64          sccsid ARRAY [* BYTE] := '@[$]Fixups.p%T1.1 11/05/81 12:41:25 - 87wega3.2c.%00'
  65          labels ARRAY [51 LABT]  ! address, number, the long jumps in front of it !
  66          jumps ARRAY [51 FIXT]  ! the jumps: address, label, 1 when JR reaches, the bytes saved up to here !
  67          nlabels WORD
  68          njumps WORD
  69        
  70        GLOBAL
  71        
  72          initfix PROCEDURE
  73          ENTRY
  74   1        nlabels := 1
  75   2        njumps := 1
  76   3        jumps[0].saved := 0
  77   4      END initfix
  78        
  79        INTERNAL
  80        
  81          addlabel PROCEDURE (adr WORD, lab WORD)
  82          ENTRY
  83   1        IF nlabels > %32 THEN fatal(90) FI
  84   3        labels[nlabels].adr := adr
  85   4        labels[nlabels].lab := lab
  86   5        labels[nlabels].jumps := njumps - 1
  87   6        nlabels += 1
  88   7      END addlabel
  89        
  90          addjp PROCEDURE (adr WORD, lab WORD, i PINST)
  91          ENTRY
  92   1        IF njumps > %32 THEN fatal(91) FI
  93   3        jumps[njumps].adr := adr
  94   4        jumps[njumps].lab := lab
  95   5        jumps[njumps].short := 0
  96   6        jumps[njumps].saved := 0
  97   7        jumps[njumps].inst := i
  98   8        njumps += 1
  99   9      END addjp
 100        
 101          findlabel PROCEDURE (lab WORD) RETURNS (r WORD)
 102          ENTRY
 103   1        r := 1
 104            DO
 105   2          IF r = nlabels THEN fatal(92) FI
 106   4          IF labels[r].lab = lab THEN EXIT FI
 107   5          r += 1
 108            OD
 109   6      END findlabel
 110        
 111          ! The numbers of the labels replaced by their places in the table. !
 112          setlabels PROCEDURE
 113          LOCAL
 114            k WORD
 115          ENTRY
 116   1        k := 1
 117            DO
 118   2          IF k = njumps THEN EXIT FI
 119   3          jumps[k].lab := findlabel(jumps[k].lab)
 120   4          k += 1
 121            OD
 122   5      END setlabels
 123        
 124          lastlabel PROCEDURE RETURNS (lab WORD)
 125          ENTRY
 126   1        IF nlabels > 1 THEN
 127   2          lab := labels[nlabels - 1].lab
 128            ELSE
 129   3          lab := 0
 130            FI
 131   4      END lastlabel
 132        
 133          dumpfix PROCEDURE
 134          LOCAL
 135            k WORD
 136            m WORD
 137          ENTRY
 138   1        k := 1
 139            DO
 140   2          IF k = njumps THEN EXIT FI
 141   3          putdec(LUTTY, jumps[k].lab)
 142   4          putch(LUTTY, ' ')
 143   5          k += 1
 144            OD
 145   6        putch(LUTTY, %0D)
 146   7        m := 1
 147            DO
 148   8          IF m = nlabels THEN EXIT FI
 149   9          putdec(LUTTY, labels[m].lab)
 150  10          putch(LUTTY, ' ')
 151  11          m += 1
 152            OD
 153  12        putch(LUTTY, %0D)
 154  13      END dumpfix
 155        
 156        GLOBAL
 157        
 158          labadr PROCEDURE (lab WORD) RETURNS (adr WORD)
 159          ENTRY
 160   1        adr := labels[findlabel(lab)].adr
 161   2      END labadr
 162        
 163        INTERNAL
 164        
 165          distance PROCEDURE (k WORD) RETURNS (r WORD)
 166          ENTRY
 167   1        r := labels[jumps[k].lab].adr - jumps[k].adr
 168   2      END distance
 169        
 170          ! Counts the bytes saved; a jump not short at first stays long. !
 171          shorten PROCEDURE
 172          LOCAL
 173            k WORD
 174            d WORD
 175          ENTRY
 176   1        k := 1
 177            DO
 178   2          IF k = njumps THEN EXIT FI
 179   3          d := distance(k)
 180   4          IF INTEGER d >= -%FE ANDIF INTEGER d <= %0100 THEN
 181   5            jumps[k].short := 1
 182   6            jumps[k].saved := jumps[k - 1].saved + WORD adrlen
 183              ELSE
 184   7            jumps[k].saved := jumps[k - 1].saved
 185              FI
 186   8          k += 1
 187            OD
 188   9      END shorten
 189        
 190          movejumps PROCEDURE
 191          LOCAL
 192            k WORD
 193          ENTRY
 194   1        k := 1
 195            DO
 196   2          IF k = njumps THEN EXIT FI
 197   3          jumps[k].adr -= jumps[k - 1].saved
 198   4          k += 1
 199            OD
 200   5      END movejumps
 201        
 202          movelabels PROCEDURE
 203          LOCAL
 204            k WORD
 205          ENTRY
 206   1        k := 1
 207            DO
 208   2          IF k = nlabels THEN EXIT FI
 209   3          labels[k].adr -= jumps[labels[k].jumps].saved
 210   4          k += 1
 211            OD
 212   5      END movelabels
 213        
 214          patchjumps PROCEDURE
 215          LOCAL
 216            k WORD
 217            i PINST
 218            jr PINST
 219            o PREGO
 220          ENTRY
 221   1        k := 1
 222            DO
 223   2          IF k = njumps THEN EXIT FI
 224   3          i := jumps[k].inst
 225   4          IF jumps[k].short = 1 THEN
 226   5            jr := newinst(IJR, SNONE)
 227   6            setlen(jr, 2)
 228   7            o := newopnd(MRA)
 229   8            setopabs(PADRO o, TABS, WORD (INTEGER (distance(k) - 2) / 2 AND %FF))
 230   9            setopnd(jr, 2, POPND o)
 231  10            setopnd(jr, 1, operand(i, 1))
 232  11            replace(i, jr)
 233              ELSE
 234  12            setlen(i, adrlen + 2)
 235  13            o := newopnd(MDA)
 236  14            setoprel(PADRO o, TPROG, labels[jumps[k].lab].adr)
 237  15            setopnd(i, 2, POPND o)
 238              FI
 239  16          k += 1
 240            OD
 241  17      END patchjumps
 242        
 243        GLOBAL
 244        
 245          fixjumps PROCEDURE RETURNS (saved WORD)
 246          ENTRY
 247   1        setlabels
 248   2        shorten
 249   3        movejumps
 250   4        movelabels
 251   5        patchjumps
 252   6        saved := jumps[njumps - 1].saved
 253   7      END fixjumps
 254        
 255          ! Two runs: the tables of CASE; addresses, labels, jumps, the targets of calls. !
 256          collect PROCEDURE (i PINST, start WORD) RETURNS (adr WORD)
 257          LOCAL
 258            p PINST
 259            lab PINST
 260            o POPND
 261            tag BYTE
 262            n WORD
 263            ptag BYTE
 264            n2 WORD
 265          ENTRY
 266   1        p := i
 267            DO
 268   2          IF p = NIL THEN EXIT FI
 269   3          IF instop(p)
 270              CASE ISJP THEN
 271   4            addjump(p)
 272              CASE ICASE THEN
 273   5            o := operand(lab, 1)
 274   6            tag, n := opabs(PADRO o)
 275   7            addtable(p, n)
 276              CASE ILABEL THEN
 277   8            lab := p
 278              FI
 279   9          p := nextinst(p)
 280            OD
 281  10        p := i
 282  11        adr := start
 283            DO
 284  12          IF p = NIL THEN EXIT FI
 285  13          IF instop(p)
 286              CASE ILABEL THEN
 287  14            o := operand(p, 1)
 288  15            tag, n := opabs(PADRO o)
 289  16            addlabel(adr, n)
 290              CASE IJP THEN
 291  17            o := operand(p, 2)
 292  18            IF opkind(PADRO o) = MLAB THEN
 293  19              tag, n := opabs(PADRO o)
 294  20              addjp(adr, n, p)
 295                FI
 296              CASE ICALL THEN
 297  21            o := operand(p, 1)
 298  22            ptag, n2 := oprel(PADRO o)
 299  23            IF ptag = TDATA THEN
 300  24              n2 := procs^[n2 - 1].adr
 301  25              setoprel(PADRO o, TPROG, n2)
 302                FI
 303              FI
 304  26          adr += WORD instlen(p)
 305  27          p := nextinst(p)
 306            OD
 307  28      END collect
 308        
 309          ! An instruction that cannot be coded: the text, then error 150. !
 310          badform PROCEDURE (text PB)
 311          ENTRY
 312   1        putch(LULST, %0D)
 313   2        putstr(LUTTY, text)
 314   3        putch(LULST, %0D)
 315   4        fatal(150)
 316   5      END badform
 317        
 318        END fixups
