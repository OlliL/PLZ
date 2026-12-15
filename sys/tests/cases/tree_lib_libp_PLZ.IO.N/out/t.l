plzsys 0.00                              
   1        ! PLZ.IO.N.p: member PLZ.IO.N.o of /usr/lib/libp.a (PLZ/SYS, Zilog 02/03/82), written from the member: the PLZ
   2          I/O package (OPEN CLOSE GETSEQ PUTSEQ SEEK TRUNC DELETE on the logical units of LuTable). The SCCS line as in WEGA
   3          (Zilog, Inc. patched to 87wega3.2c.). Compiled by the plzsys and plzcg of the root (code generator 2.3). !
   4        
   5        plzio MODULE
   6        
   7        CONSTANT
   8          CR := %0D
   9          LF := %0A
  10          RECLEN := 128
  11          NAMELEN := 68
  12        
  13        EXTERNAL
  14          LuTable ARRAY [20 WORD]
  15          getpid PROCEDURE RETURNS (WORD)
  16          read PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)
  17          write PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)
  18          open PROCEDURE (^BYTE WORD) RETURNS (WORD)
  19          creat PROCEDURE (^BYTE WORD) RETURNS (WORD)
  20          close PROCEDURE (WORD) RETURNS (WORD)
  21          lseek PROCEDURE (WORD LONG WORD) RETURNS (LONG)
  22          unlink PROCEDURE (^BYTE) RETURNS (WORD)
  23        
  24        INTERNAL
  25          sccsid ARRAY [* BYTE] := '@[$]PLZ.IO.N.p%T1.1 02/03/82 12:02:36 - 87wega3.2c.%00'
  26          version ARRAY [* BYTE] := 'PLZ.IO.U 800918'
  27          fname ARRAY [69 BYTE]
  28          istemp ARRAY [20 BYTE]
  29          tmpname ARRAY [* BYTE] := 'T_xxxxx'
  30          rbuf ARRAY [RECLEN BYTE]
  31        
  32          tmpfile PROCEDURE (lu BYTE)
  33          LOCAL
  34            p ^BYTE
  35            pid WORD
  36            i BYTE
  37          ENTRY
  38   1        i := 7 - 1
  39   2        IF tmpname[i] = 'x' THEN
  40   3          p := #tmpname[i]
  41   4          i := 5
  42   5          pid := getpid
  43              DO
  44   6            p^ := BYTE (pid MOD 10 + '0')
  45   7            pid := pid / 10
  46   8            p := DEC p
  47   9            i -= 1
  48  10            IF i = 0 THEN EXIT FI
  49              OD
  50            FI
  51  11        i := 0
  52  12        p := #tmpname[0]
  53            DO
  54  13          IF i = 7 THEN EXIT FI
  55  14          fname[i] := p^
  56  15          p := INC p
  57  16          i += 1
  58            OD
  59  17        fname[i] := lu + 'A'
  60  18        fname[i + 1] := 0
  61  19      END tmpfile
  62        
  63          setname PROCEDURE (s ^BYTE)
  64          LOCAL
  65            i WORD
  66          ENTRY
  67   1        i := 0
  68            DO
  69   2          IF s = NIL ORIF s^ = CR ORIF s^ = ';' ORIF s^ = ' ' ORIF s^ = %09 THEN EXIT FI
  70   3          fname[i] := s^
  71   4          s := INC s
  72   5          i += 1
  73   6          IF i = NAMELEN THEN EXIT FI
  74            OD
  75   7        fname[i] := 0
  76   8      END setname
  77        
  78          translate PROCEDURE (c1 BYTE, c2 BYTE, p ^BYTE, n WORD)
  79          ENTRY
  80            DO
  81   1          IF n = 0 THEN EXIT FI
  82   2          IF p^ = c1 THEN p^ := c2 FI
  83   4          p := INC p
  84   5          n -= 1
  85            OD
  86   6      END translate
  87        
  88        GLOBAL
  89          GETSEQ PROCEDURE (lu BYTE, buf ^BYTE, n WORD) RETURNS (count WORD, rc BYTE)
  90          ENTRY
  91   1        count := read(LuTable[lu], buf, n)
  92   2        IF count = %FFFF THEN
  93   3          rc := %C6
  94   4          count := 0
  95            ELSE
  96   5          IF count = 0 THEN
  97   6            rc := %C9
  98              ELSE
  99   7            rc := %80
 100   8            translate(LF, CR, buf, count)
 101              FI
 102            FI
 103   9      END GETSEQ
 104        
 105          PUTSEQ PROCEDURE (lu BYTE, buf ^BYTE, n WORD) RETURNS (count WORD, rc BYTE)
 106          LOCAL
 107            len WORD
 108            i WORD
 109          ENTRY
 110   1        count := 0
 111            DO
 112   2          IF n > RECLEN THEN len := RECLEN ELSE len := n FI
 113   5          IF len = 0 THEN EXIT FI
 114   6          i := 0
 115              DO
 116   7            IF i >= len THEN EXIT FI
 117   8            IF buf^ = CR THEN
 118   9              rbuf[i] := LF
 119                ELSE
 120  10              rbuf[i] := buf^
 121                FI
 122  11            buf := INC buf
 123  12            i += 1
 124              OD
 125  13          n := n - len
 126  14          i := write(LuTable[lu], #rbuf[0], len)
 127  15          IF i = %FFFF ORIF i < len THEN
 128  16            rc := %C6
 129  17            EXIT
 130              FI
 131  18          rc := %80
 132  19          count := count + i
 133            OD
 134  20      END PUTSEQ
 135        
 136          OPEN PROCEDURE (lu BYTE, name ^BYTE, mode BYTE) RETURNS (rc BYTE)
 137          LOCAL
 138            fd WORD
 139          ENTRY
 140   1        setname(name)
 141   2        IF fname[0] = 0 THEN
 142   3          tmpfile(lu)
 143   4          istemp[lu] := 1
 144            FI
 145   5        IF mode
 146              CASE 0 THEN
 147   6            fd := open(#fname[0], 0)
 148              CASE 1 THEN
 149   7            fd := creat(#fname[0], %1ED)
 150   8            IF fd <> %FFFF THEN fd := close(fd) FI
 151  10            IF fd <> %FFFF THEN fd := open(#fname[0], 2) FI
 152              CASE 2 THEN
 153  12            fd := open(#fname[0], 0)
 154  13            IF fd <> %FFFF THEN fd := creat(#fname[0], %1ED) FI
 155              CASE 3 THEN
 156  15            fd := open(#fname[0], 2)
 157  16            IF fd = %FFFF THEN fd := creat(#fname[0], %1ED) FI
 158  18            IF fd <> %FFFF THEN fd := close(fd) FI
 159  20            IF fd <> %FFFF THEN fd := open(#fname[0], 2) FI
 160            ELSE
 161  22          fd := %FFFF
 162            FI
 163  23        IF fd = %FFFF THEN
 164  24          IF mode = 0 THEN
 165  25            rc := %C7
 166              ELSE
 167  26            rc := %C6
 168  27            istemp[lu] := 0
 169              FI
 170            ELSE
 171  28          LuTable[lu] := fd
 172  29          IF istemp[lu] = 0 THEN rc := %80 ELSE rc := %82 FI
 173            FI
 174  32      END OPEN
 175        
 176          SEEK PROCEDURE (lu BYTE, hi WORD, lo WORD, mode BYTE) RETURNS (rc BYTE)
 177          LOCAL
 178            pos LONG
 179          ENTRY
 180   1        pos := LONG hi * 256 * 256 + LONG lo
 181   2        pos := lseek(LuTable[lu], pos, WORD mode)
 182   3        IF -1 = pos THEN rc := %C6 ELSE rc := %80 FI
 183   6      END SEEK
 184        
 185          DELETE PROCEDURE (lu BYTE, name ^BYTE) RETURNS (rc BYTE)
 186          LOCAL
 187            r WORD
 188          ENTRY
 189   1        IF name = NIL THEN
 190   2          rc := %C6
 191            ELSE
 192   3          setname(name)
 193   4          r := unlink(#fname[0])
 194   5          IF r = 0 THEN rc := %80 ELSE rc := %C6 FI
 195            FI
 196   8      END DELETE
 197        
 198          CLOSE PROCEDURE (lu BYTE) RETURNS (rc BYTE)
 199          ENTRY
 200   1        rc := BYTE close(LuTable[lu])
 201   2        IF rc = 0 THEN rc := %80 ELSE rc := %C6 FI
 202   5        IF istemp[lu] <> 0 THEN
 203   6          tmpfile(lu)
 204   7          rc := DELETE(lu, #fname[0])
 205   8          istemp[lu] := 0
 206            FI
 207   9      END CLOSE
 208        
 209          TRUNC PROCEDURE (lu BYTE) RETURNS (rc BYTE)
 210          ENTRY
 211   1        rc := %80
 212   2      END TRUNC
 213        
 214        END plzio
