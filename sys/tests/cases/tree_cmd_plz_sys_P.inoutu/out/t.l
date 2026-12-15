plzsys 0.00                              
   1        ! P.inoutu.p: /usr/bin/plzsys 0x5230..0x589c (PLZ/SYS), its data 0x6e00..0x7150: the files: source, listing, Z code,
   2          temporary file, errors; the lines of the listing !
   3        
   4        inoutu MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          LINE ARRAY [137 BYTE]
   9          PLINE ^LINE
  10        
  11        EXTERNAL
  12          nexterrs PROCEDURE
  13          errorp PROCEDURE (BYTE)
  14          puterrs PROCEDURE (BYTE)
  15          empty1 PROCEDURE
  16          empty3 PROCEDURE
  17          stars PROCEDURE (PB BYTE) RETURNS (PB)
  18          giveup PROCEDURE
  19          GETSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  20          PUTSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  21          OPEN PROCEDURE (BYTE PB BYTE) RETURNS (BYTE)
  22          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  23          DELETE PROCEDURE (BYTE PB) RETURNS (BYTE)
  24          CLOSE PROCEDURE (BYTE) RETURNS (BYTE)
  25          BGETSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  26          BPUTSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  27          getpid PROCEDURE RETURNS (WORD)
  28          iserrp BYTE
  29          iswarnp BYTE
  30          nerrors WORD
  31          newline BYTE
  32          tracing BYTE
  33          dumping BYTE
  34          codebuf ARRAY [1000 BYTE]
  35          iorc BYTE
  36          iocnt WORD
  37          ch BYTE
  38        
  39        INTERNAL
  40          sccsid ARRAY [* BYTE] := '@[$]P.inoutu.p%T1.1 11/05/81 10:41:44 - 87wega3.2c.%00'
  41        
  42        GLOBAL
  43          lumsg BYTE := 2  ! the logical units: messages, the standard output !
  44        
  45        INTERNAL
  46          lustd BYTE := 3  ! standard error; not opened !
  47        
  48        GLOBAL
  49          lusrc BYTE := 4  ! source !
  50          lulst BYTE := 5  ! listing !
  51          luz BYTE := 6  ! Z code !
  52          lutmp BYTE := 7  ! temporary file !
  53          luerr BYTE := 8  ! error file !
  54          stmtnext WORD := %FFFF  ! the first statement of the line being read, %FFFF none !
  55          stmtline WORD := %FFFF  ! of the line before !
  56        
  57        INTERNAL
  58          line1 LINE := [%70 %6C %7A %73 %79 %73 %20 %30 %2E %30 %30 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20
  59              %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %20 %0D 0 ...]
  60        
  61        GLOBAL
  62          line PLINE := #line1  ! the line to be printed; the line number and the statement in the first 12 characters !
  63        
  64        INTERNAL
  65          linevers PB := #line1[%14]  ! in the head line: the version !
  66        
  67        GLOBAL
  68          linetarg PB := #line1[%0C]  ! the target machine !
  69          linename PB := #line1[7]  ! the place of the version !
  70        
  71        INTERNAL
  72          tostd BYTE  ! 1: errors also on lustd; never set !
  73        
  74        GLOBAL
  75          linelen WORD := %2A
  76          erropt BYTE  ! 1 with -e: errors into a file !
  77          lineno WORD := 1
  78          nextlen WORD := %0C  ! the length of the line being read: the position of the current character !
  79        
  80        INTERNAL
  81          line2 LINE := [%20 ...]
  82          gotcr BYTE  ! the last character was the end of a line !
  83          gateof BYTE  ! the end of the file was read !
  84          nextline PLINE := #line2  ! the line being read !
  85          txioerr ARRAY [* BYTE] := 'i/o error '
  86          fnone0 ARRAY [* BYTE] := '                   %R'  ! the names of the files in the order of the logical units !
  87          fnone1 ARRAY [* BYTE] := '                   %R'
  88          fnstdout ARRAY [* BYTE] := 'standard output    %R'
  89          fnstderr ARRAY [* BYTE] := 'standard error     %R'
  90          fnsource ARRAY [* BYTE] := 'source file        %R'
  91          fnlist ARRAY [* BYTE] := 'listing file       %R'
  92          fnz ARRAY [* BYTE] := 'zcode file         %R'
  93          fntmp ARRAY [* BYTE] := 'temporary file     %R'
  94          fnerr ARRAY [* BYTE] := 'error file         %R'
  95          filenames ARRAY [9 PB] := [#fnone0[0] #fnone1[0] #fnstdout[0] #fnstderr[0] #fnsource[0] #fnlist[0] #fnz[0]
  96              #fntmp[0] #fnerr[0]]
  97          nextptr PB := #line2[%0C]
  98          inbuf ARRAY [256 BYTE]
  99          incnt WORD
 100          inrc BYTE := %80
 101          inptr PB
 102          tmpname ARRAY [* BYTE] := '/tmp/p'
 103          tmpnum ARRAY [* BYTE] := '         %00'
 104        
 105        GLOBAL
 106        
 107          ! The number n as text at p, at least wid characters (blanks before it), stars when it is too long; the character
 108            behind it and the length. !
 109          numtext PROCEDURE (n WORD, p PB, base BYTE, wid BYTE) RETURNS (q PB, len BYTE)
 110          LOCAL
 111            c BYTE
 112            b WORD
 113            s PB
 114            e PB
 115          ENTRY
 116   1        len := 0
 117   2        q := p
 118   3        b := WORD base
 119   4        IF b > 1 THEN
 120              DO
 121   5            c := BYTE (n MOD b)
 122   6            IF c >= %0A THEN
 123   7              c += %37
 124                ELSE
 125   8              c += %30
 126                FI
 127   9            q^ := c
 128  10            len += 1
 129  11            q := INC q
 130  12            n := n / b
 131  13            IF n = 0 THEN EXIT FI
 132  14            IF wid <> 0 ANDIF len >= wid THEN
 133  15              q := stars(p, wid)
 134  16              RETURN
 135                FI
 136              OD
 137              DO
 138  17            IF len >= wid THEN EXIT FI
 139  18            q^ := %20
 140  19            q := INC q
 141  20            len += 1
 142              OD
 143  21          s := p
 144  22          e := DEC q
 145              DO
 146  23            IF s >= e THEN EXIT FI
 147  24            c := s^
 148  25            s^ := e^
 149  26            e^ := c
 150  27            s := INC s
 151  28            e := DEC e
 152              OD
 153            FI
 154  29      END numtext
 155        
 156          ! Prints an input or output error (rc of the last operation) and gives up. !
 157          chkio PROCEDURE (lu BYTE)
 158          LOCAL
 159            rc BYTE
 160            u1 ARRAY [4 BYTE]
 161          ENTRY
 162   1        IF iorc <> %80 ANDIF iorc <> %82 THEN
 163   2          iocnt, rc := PUTSEQ(lumsg, #txioerr[0], %0A)
 164   3          iocnt, rc := PUTSEQ(lumsg, filenames[lu], %14)
 165   4          IF iorc AND %40 <> 0 THEN giveup FI
 166            FI
 167   6      END chkio
 168        
 169          ! Opens the temporary file /tmp/pPID. !
 170          opentmp PROCEDURE (p PB)
 171          LOCAL
 172            q PB
 173            n BYTE
 174          ENTRY
 175   1        q, n := numtext(getpid, #tmpnum[0], %0A, 0)
 176   2        q^ := %0D
 177   3        iorc := OPEN(lutmp, #tmpname[0], 1)
 178   4        chkio(lutmp)
 179   5      END opentmp
 180        
 181          ! Deletes it. !
 182          deltmp PROCEDURE
 183          ENTRY
 184   1        iorc := DELETE(lutmp, #tmpname[0])
 185   2      END deltmp
 186        
 187          ! Writes n bytes; with an error the program ends. !
 188          put PROCEDURE (lu BYTE, p PB, n WORD)
 189          ENTRY
 190   1        IF nerrors = 0 ORIF lu <> lutmp ANDIF lu <> luz ORIF tracing = 1 ORIF dumping = 1 THEN
 191   2          IF lu = lutmp ORIF lu = luz THEN
 192   3            iocnt, iorc := BPUTSEQ(lu, p, n)
 193              ELSE
 194   4            iocnt, iorc := PUTSEQ(lu, p, n)
 195              FI
 196   5          chkio(lu)
 197            FI
 198   6      END put
 199        
 200          ! Sets the position of the Z code file. !
 201          seekz PROCEDURE (pos WORD)
 202          ENTRY
 203   1        iorc := SEEK(luz, 0, pos, 0)
 204   2        chkio(luz)
 205   3      END seekz
 206        
 207          ! Appends the temporary file. !
 208          copytmp PROCEDURE (dest BYTE, src BYTE)
 209          ENTRY
 210   1        iorc := CLOSE(lutmp)
 211   2        chkio(lutmp)
 212   3        iorc := OPEN(lutmp, #tmpname[0], 0)
 213   4        chkio(lutmp)
 214            DO
 215   5          iocnt, iorc := BGETSEQ(src, #codebuf[0], %03E8)
 216   6          IF iorc = %C9 THEN
 217   7            put(dest, #codebuf[0], iocnt)
 218   8            EXIT
 219              FI
 220   9          chkio(src)
 221  10          put(dest, #codebuf[0], iocnt)
 222            OD
 223  11      END copytmp
 224        
 225        INTERNAL
 226        
 227          blanks PROCEDURE (p PB, n BYTE)
 228          ENTRY
 229            DO
 230   1          IF n <= 0 THEN EXIT FI
 231   2          p^ := %20
 232   3          n -= 1
 233   4          p := INC p
 234            OD
 235   5      END blanks
 236        
 237        GLOBAL
 238        
 239          ! The end of a line: line number and statement, the line into the listing, its errors (also on lumsg and into the
 240            error file); the line being read becomes the current one. !
 241          endline PROCEDURE
 242          LOCAL
 243            p PLINE
 244            q PB
 245            n BYTE
 246          ENTRY
 247   1        empty1
 248   2        IF lineno > 1 THEN
 249   3          q, n := numtext(lineno - 1, PB line, %0A, 4)
 250   4          IF stmtline = %FFFF THEN
 251   5            blanks(q, 4)
 252              ELSE
 253   6            q, n := numtext(stmtline, q, %0A, 4)
 254              FI
 255            FI
 256   7        put(lulst, PB line, linelen)
 257   8        IF tostd = 1 THEN put(lustd, PB line, linelen) FI
 258  10        IF iserrp = 1 ORIF iswarnp = 1 THEN
 259  11          puterrs(lulst)
 260  12          IF tostd = 1 THEN
 261  13            puterrs(lustd)
 262              ELSE
 263  14            put(lumsg, PB line, linelen)
 264  15            puterrs(lumsg)
 265              FI
 266  16          IF erropt = 1 THEN
 267  17            put(luerr, PB line, linelen)
 268  18            puterrs(luerr)
 269              FI
 270            FI
 271  19        IF lineno = 1 THEN blanks(#line^[8], 4) FI
 272  21        lineno += 1
 273  22        p := line
 274  23        line := nextline
 275  24        nextline := p
 276  25        nexterrs
 277  26        linelen := nextlen
 278  27        nextlen := %0C
 279  28        nextptr := #nextline^[%0C]
 280  29        nextptr^ := %0D
 281  30        stmtline := stmtnext
 282  31        stmtnext := %FFFF
 283  32      END endline
 284        
 285        INTERNAL
 286        
 287          ! The current character into the line being read (at most 120). !
 288          linechar PROCEDURE
 289          ENTRY
 290   1        empty3
 291   2        IF ch = %0D THEN gotcr := 1 FI
 292   4        IF nextlen >= %85 THEN
 293   5          nextlen -= 1
 294   6          nextptr := DEC nextptr
 295            FI
 296   7        nextptr^ := ch
 297   8        nextlen += 1
 298   9        nextptr := INC nextptr
 299  10      END linechar
 300        
 301          ! The next character of the source. !
 302          getch PROCEDURE RETURNS (n WORD, rc BYTE, c BYTE)
 303          ENTRY
 304   1        IF incnt = 0 THEN
 305              DO
 306   2            IF inrc = %80 THEN
 307   3              incnt, inrc := GETSEQ(lusrc, #inbuf[0], %0100)
 308   4              IF incnt > 0 THEN EXIT FI
 309                FI
 310   5            n := 0
 311   6            rc := inrc
 312   7            RETURN
 313              OD
 314   8          inptr := #inbuf[0]
 315            FI
 316   9        c := inptr^
 317  10        inptr := INC inptr
 318  11        incnt -= 1
 319  12        rc := %80
 320  13        n := 1
 321  14      END getch
 322        
 323        GLOBAL
 324        
 325          ! The next character into ch; %0D at the end of the file, then 0. !
 326          nextch PROCEDURE
 327          ENTRY
 328   1        empty3
 329   2        IF gateof = 1 THEN
 330   3          errorp(199)
 331   4          ch := %0D
 332   5          linechar
 333   6          endline
 334   7          endline
 335   8          giveup
 336            FI
 337   9        iocnt, iorc, ch := getch
 338  10        IF iorc = %C9 THEN
 339  11          IF gotcr <> 1 THEN
 340  12            ch := %0D
 341              ELSE
 342  13            ch := 0
 343  14            gateof := 1
 344              FI
 345            ELSE
 346  15          chkio(lusrc)
 347            FI
 348  16        IF gotcr = 1 THEN
 349  17          gotcr := 0
 350  18          newline := 1
 351  19          endline
 352            FI
 353  20        ch := ch AND %7F
 354  21        linechar
 355  22      END nextch
 356        
 357        END inoutu
