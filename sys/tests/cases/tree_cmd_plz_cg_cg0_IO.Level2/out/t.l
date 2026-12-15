plzsys 0.00                              
   1        ! IO.Level2.p: /usr/bin/plzcg 0x08d0..0x0d94 (PLZ/SYS), its data 0x052e..0x0d7c: the buffers of the Z code, the
   2          object, the temporary and the listing file !
   3        
   4        io_level2 MODULE
   5        
   6        CONSTANT
   7          LUZ := 4
   8          LUOBJ := 5
   9          LUTMP := 6
  10          LULST := 8
  11        
  12        TYPE
  13          PB ^BYTE
  14        
  15        EXTERNAL
  16          putbuf PROCEDURE (BYTE PB WORD)
  17          getblock PROCEDURE (BYTE PB WORD) RETURNS (WORD)
  18          putblock PROCEDURE (BYTE PB WORD)
  19        
  20        INTERNAL
  21          sccsid ARRAY [* BYTE] := '@[$]IO.Level2.p%T1.1 11/05/81 11:40:47 - 87wega3.2c.%00'
  22          objpos WORD  ! the bytes put into the object file !
  23          zbuf ARRAY [512 BYTE]
  24          zpos WORD
  25          zlen WORD
  26          objbuf ARRAY [512 BYTE]
  27          objfill WORD
  28          tmpbuf ARRAY [512 BYTE]  ! the temporary file: pass 2 writes the instructions, pass 3 reads them !
  29          tmppos WORD
  30          tmplen WORD
  31          lstbuf ARRAY [512 BYTE]
  32          lstfill WORD
  33        
  34        GLOBAL
  35        
  36          flush PROCEDURE (lu BYTE)
  37          ENTRY
  38   1        IF lu
  39            CASE LUTMP THEN
  40   2          IF tmppos <> 0 THEN
  41   3            putblock(LUTMP, #tmpbuf[0], tmppos)
  42   4            tmppos := 0
  43              FI
  44   5          tmplen := 0
  45            CASE LUOBJ THEN
  46   6          IF objfill <> 0 THEN
  47   7            putblock(LUOBJ, #objbuf[0], objfill)
  48   8            objfill := 0
  49              FI
  50            CASE LULST THEN
  51   9          IF lstfill <> 0 THEN
  52  10            putblock(LULST, #lstbuf[0], lstfill)
  53  11            lstfill := 0
  54              FI
  55            FI
  56  12      END flush
  57        
  58          ! A byte of the Z code. !
  59          getzb PROCEDURE RETURNS (b BYTE)
  60          ENTRY
  61   1        IF zpos = zlen THEN
  62   2          zlen := getblock(LUZ, #zbuf[0], %0200)
  63   3          zpos := 0
  64            FI
  65   4        b := zbuf[zpos]
  66   5        zpos += 1
  67   6      END getzb
  68        
  69          getzw PROCEDURE RETURNS (w WORD)
  70          LOCAL
  71            lo BYTE
  72            hi BYTE
  73          ENTRY
  74   1        hi := getzb
  75   2        lo := getzb
  76   3        w := WORD lo + WORD hi * %0100
  77   4      END getzw
  78        
  79          ! A byte of the temporary file. !
  80          gettb PROCEDURE RETURNS (b BYTE)
  81          ENTRY
  82   1        IF tmppos = tmplen THEN
  83   2          tmplen := getblock(LUTMP, #tmpbuf[0], %0200)
  84   3          tmppos := 0
  85            FI
  86   4        b := tmpbuf[tmppos]
  87   5        tmppos += 1
  88   6      END gettb
  89        
  90          gettw PROCEDURE RETURNS (w WORD)
  91          LOCAL
  92            lo BYTE
  93            hi BYTE
  94          ENTRY
  95   1        hi := gettb
  96   2        lo := gettb
  97   3        w := WORD lo + WORD hi * %0100
  98   4      END gettw
  99        
 100          puttb PROCEDURE (b BYTE)
 101          ENTRY
 102   1        IF tmppos = %0200 THEN
 103   2          putblock(LUTMP, #tmpbuf[0], %0200)
 104   3          tmppos := 0
 105            FI
 106   4        tmpbuf[tmppos] := b
 107   5        tmppos += 1
 108   6      END puttb
 109        
 110          puttw PROCEDURE (w WORD)
 111          ENTRY
 112   1        puttb(BYTE (w / %0100))
 113   2        puttb(BYTE w)
 114   3      END puttw
 115        
 116        INTERNAL
 117        
 118          puttn PROCEDURE (p PB, n WORD)
 119          ENTRY
 120            DO
 121   1          IF n = 0 THEN EXIT FI
 122   2          puttb(p^)
 123   3          n -= 1
 124   4          p := INC p
 125            OD
 126   5      END puttn
 127        
 128          ! Not used (and n += 1 where n -= 1 is meant). !
 129          gettn PROCEDURE (p PB, n WORD)
 130          ENTRY
 131            DO
 132   1          IF n = 0 THEN EXIT FI
 133   2          p^ := gettb
 134   3          n += 1
 135   4          p := INC p
 136            OD
 137   5      END gettn
 138        
 139        GLOBAL
 140        
 141          ! A byte of the object file. !
 142          putob PROCEDURE (b BYTE)
 143          ENTRY
 144   1        IF objfill = %0200 THEN
 145   2          putblock(LUOBJ, #objbuf[0], %0200)
 146   3          objfill := 0
 147            FI
 148   4        objbuf[objfill] := b
 149   5        objfill += 1
 150   6        objpos += 1
 151   7      END putob
 152        
 153          putow PROCEDURE (w WORD)
 154          ENTRY
 155   1        putob(BYTE (w / %0100))
 156   2        putob(BYTE w)
 157   3      END putow
 158        
 159        INTERNAL
 160        
 161          putlb PROCEDURE (b BYTE)
 162          ENTRY
 163   1        IF lstfill = %0200 THEN
 164   2          putblock(LULST, #lstbuf[0], %0200)
 165   3          lstfill := 0
 166            FI
 167   4        lstbuf[lstfill] := b
 168   5        lstfill += 1
 169   6      END putlb
 170        
 171        GLOBAL
 172        
 173          ! From the Z code to the object file. !
 174          copyb PROCEDURE RETURNS (b BYTE)
 175          ENTRY
 176   1        b := getzb
 177   2        putob(b)
 178   3      END copyb
 179        
 180          copyw PROCEDURE RETURNS (w WORD)
 181          ENTRY
 182   1        w := getzw
 183   2        putow(w)
 184   3      END copyw
 185        
 186          copyn PROCEDURE (n BYTE)
 187          ENTRY
 188            DO
 189   1          IF n = 0 THEN EXIT FI
 190   2          putob(getzb)
 191   3          n -= 1
 192            OD
 193   4      END copyn
 194        
 195          getzn PROCEDURE (p PB, n BYTE)
 196          ENTRY
 197            DO
 198   1          IF n = 0 THEN EXIT FI
 199   2          p^ := getzb
 200   3          p := INC p
 201   4          n -= 1
 202            OD
 203   5      END getzn
 204        
 205          puton PROCEDURE (p PB, n BYTE)
 206          ENTRY
 207            DO
 208   1          IF n = 0 THEN EXIT FI
 209   2          putob(p^)
 210   3          p := INC p
 211   4          n -= 1
 212            OD
 213   5      END puton
 214        
 215          where PROCEDURE RETURNS (pos WORD)
 216          ENTRY
 217   1        pos := objpos
 218   2      END where
 219        
 220          initio PROCEDURE
 221          ENTRY
 222   1        objpos := 0
 223   2        zpos := 0
 224   3        zlen := 0
 225   4        tmppos := 0
 226   5        tmplen := 0
 227   6        objfill := 0
 228   7        lstfill := 0
 229   8      END initio
 230        
 231          putch PROCEDURE (lu BYTE, c BYTE)
 232          ENTRY
 233   1        IF lu = LULST THEN
 234   2          putlb(c)
 235            ELSE
 236   3          putbuf(lu, #c, 1)
 237            FI
 238   4      END putch
 239        
 240          blanks PROCEDURE (lu BYTE, n BYTE)
 241          ENTRY
 242            DO
 243   1          IF n = 0 THEN EXIT FI
 244   2          putch(lu, ' ')
 245   3          n -= 1
 246            OD
 247   4      END blanks
 248        
 249        END io_level2
