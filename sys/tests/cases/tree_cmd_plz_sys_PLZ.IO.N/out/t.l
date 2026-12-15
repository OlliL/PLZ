plzsys 0.00                              
   1        ! PLZ.IO.N.p: /usr/bin/plzsys 0x743a..0x7a00 (PLZ/SYS), its data 0x7e4c..0x7f7e: the PLZ I/O package, the source of the
   2          member PLZ.IO.N.o of /usr/lib/libp.a (src/lib/libp) with the SCCS date of plzsys. !
   3        
   4        plzio MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8          LF := %0A
   9          RECLEN := 128
  10          NAMELEN := 68
  11        
  12        EXTERNAL
  13          LuTable ARRAY [20 WORD]
  14          getpid PROCEDURE RETURNS (WORD)
  15          read PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)
  16          write PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)
  17          open PROCEDURE (^BYTE WORD) RETURNS (WORD)
  18          creat PROCEDURE (^BYTE WORD) RETURNS (WORD)
  19          close PROCEDURE (WORD) RETURNS (WORD)
  20          lseek PROCEDURE (WORD LONG WORD) RETURNS (LONG)
  21          unlink PROCEDURE (^BYTE) RETURNS (WORD)
  22        
  23        INTERNAL
  24          sccsid ARRAY [* BYTE] := '@[$]PLZ.IO.N.p%T1.1 11/05/81 10:44:59 - 87wega3.2c.%00'
  25          version ARRAY [* BYTE] := 'PLZ.IO.U 800918'
  26          fname ARRAY [69 BYTE]
  27          istemp ARRAY [20 BYTE]
  28          tmpname ARRAY [* BYTE] := 'T_xxxxx'
  29          rbuf ARRAY [RECLEN BYTE]
  30        
  31          tmpfile PROCEDURE (lu BYTE)
  32          LOCAL
  33            p ^BYTE
  34            pid WORD
  35            i BYTE
  36          ENTRY
  37   1        i := 7 - 1
  38   2        IF tmpname[i] = 'x' THEN
  39   3          p := #tmpname[i]
  40   4          i := 5
  41   5          pid := getpid
  42              DO
  43   6            p^ := BYTE (pid MOD 10 + '0')
  44   7            pid := pid / 10
  45   8            p := DEC p
  46   9            i -= 1
  47  10            IF i = 0 THEN EXIT FI
  48              OD
  49            FI
  50  11        i := 0
  51  12        p := #tmpname[0]
  52            DO
  53  13          IF i = 7 THEN EXIT FI
  54  14          fname[i] := p^
  55  15          p := INC p
  56  16          i += 1
  57            OD
  58  17        fname[i] := lu + 'A'
  59  18        fname[i + 1] := 0
  60  19      END tmpfile
  61        
  62          setname PROCEDURE (s ^BYTE)
  63          LOCAL
  64            i WORD
  65          ENTRY
  66   1        i := 0
  67            DO
  68   2          IF s = NIL ORIF s^ = CR ORIF s^ = ';' ORIF s^ = ' ' ORIF s^ = %09 THEN EXIT FI
  69   3          fname[i] := s^
  70   4          s := INC s
  71   5          i += 1
  72   6          IF i = NAMELEN THEN EXIT FI
  73            OD
  74   7        fname[i] := 0
  75   8      END setname
  76        
  77          translate PROCEDURE (c1 BYTE, c2 BYTE, p ^BYTE, n WORD)
  78          ENTRY
  79            DO
  80   1          IF n = 0 THEN EXIT FI
  81   2          IF p^ = c1 THEN p^ := c2 FI
  82   4          p := INC p
  83   5          n -= 1
  84            OD
  85   6      END translate
  86        
  87        GLOBAL
  88          GETSEQ PROCEDURE (lu BYTE, buf ^BYTE, n WORD) RETURNS (count WORD, rc BYTE)
  89          ENTRY
  90   1        count := read(LuTable[lu], buf, n)
  91   2        IF count = %FFFF THEN
  92   3          rc := %C6
  93   4          count := 0
  94            ELSE
  95   5          IF count = 0 THEN
  96   6            rc := %C9
  97              ELSE
  98   7            rc := %80
  99   8            translate(LF, CR, buf, count)
 100              FI
 101            FI
 102   9      END GETSEQ
 103        
 104          PUTSEQ PROCEDURE (lu BYTE, buf ^BYTE, n WORD) RETURNS (count WORD, rc BYTE)
 105          LOCAL
 106            len WORD
 107            i WORD
 108          ENTRY
 109   1        count := 0
 110            DO
 111   2          IF n > RECLEN THEN len := RECLEN ELSE len := n FI
 112   5          IF len = 0 THEN EXIT FI
 113   6          i := 0
 114              DO
 115   7            IF i >= len THEN EXIT FI
 116   8            IF buf^ = CR THEN
 117   9              rbuf[i] := LF
 118                ELSE
 119  10              rbuf[i] := buf^
 120                FI
 121  11            buf := INC buf
 122  12            i += 1
 123              OD
 124  13          n := n - len
 125  14          i := write(LuTable[lu], #rbuf[0], len)
 126  15          IF i = %FFFF ORIF i < len THEN
 127  16            rc := %C6
 128  17            EXIT
 129              FI
 130  18          rc := %80
 131  19          count := count + i
 132            OD
 133  20      END PUTSEQ
 134        
 135          OPEN PROCEDURE (lu BYTE, name ^BYTE, mode BYTE) RETURNS (rc BYTE)
 136          LOCAL
 137            fd WORD
 138          ENTRY
 139   1        setname(name)
 140   2        IF fname[0] = 0 THEN
 141   3          tmpfile(lu)
 142   4          istemp[lu] := 1
 143            FI
 144   5        IF mode
 145              CASE 0 THEN
 146   6            fd := open(#fname[0], 0)
 147              CASE 1 THEN
 148   7            fd := creat(#fname[0], %1ED)
 149   8            IF fd <> %FFFF THEN fd := close(fd) FI
 150  10            IF fd <> %FFFF THEN fd := open(#fname[0], 2) FI
 151              CASE 2 THEN
 152  12            fd := open(#fname[0], 0)
 153  13            IF fd <> %FFFF THEN fd := creat(#fname[0], %1ED) FI
 154              CASE 3 THEN
 155  15            fd := open(#fname[0], 2)
 156  16            IF fd = %FFFF THEN fd := creat(#fname[0], %1ED) FI
 157  18            IF fd <> %FFFF THEN fd := close(fd) FI
 158  20            IF fd <> %FFFF THEN fd := open(#fname[0], 2) FI
 159            ELSE
 160  22          fd := %FFFF
 161            FI
 162  23        IF fd = %FFFF THEN
 163  24          IF mode = 0 THEN
 164  25            rc := %C7
 165              ELSE
 166  26            rc := %C6
 167  27            istemp[lu] := 0
 168              FI
 169            ELSE
 170  28          LuTable[lu] := fd
 171  29          IF istemp[lu] = 0 THEN rc := %80 ELSE rc := %82 FI
 172            FI
 173  32      END OPEN
 174        
 175          SEEK PROCEDURE (lu BYTE, hi WORD, lo WORD, mode BYTE) RETURNS (rc BYTE)
 176          LOCAL
 177            pos LONG
 178          ENTRY
 179   1        pos := LONG hi * 256 * 256 + LONG lo
 180   2        pos := lseek(LuTable[lu], pos, WORD mode)
 181   3        IF -1 = pos THEN rc := %C6 ELSE rc := %80 FI
 182   6      END SEEK
 183        
 184          DELETE PROCEDURE (lu BYTE, name ^BYTE) RETURNS (rc BYTE)
 185          LOCAL
 186            r WORD
 187          ENTRY
 188   1        IF name = NIL THEN
 189   2          rc := %C6
 190            ELSE
 191   3          setname(name)
 192   4          r := unlink(#fname[0])
 193   5          IF r = 0 THEN rc := %80 ELSE rc := %C6 FI
 194            FI
 195   8      END DELETE
 196        
 197          CLOSE PROCEDURE (lu BYTE) RETURNS (rc BYTE)
 198          ENTRY
 199   1        rc := BYTE close(LuTable[lu])
 200   2        IF rc = 0 THEN rc := %80 ELSE rc := %C6 FI
 201   5        IF istemp[lu] <> 0 THEN
 202   6          tmpfile(lu)
 203   7          rc := DELETE(lu, #fname[0])
 204   8          istemp[lu] := 0
 205            FI
 206   9      END CLOSE
 207        
 208          TRUNC PROCEDURE (lu BYTE) RETURNS (rc BYTE)
 209          ENTRY
 210   1        rc := %80
 211   2      END TRUNC
 212        
 213        END plzio
