plzsys 0.00                              
   1        ! moan.unix.p: /usr/bin/plzcg 0x126a..0x156c (PLZ/SYS), its data 0x0ec8..0x0fb0: the messages; the texts of the
   2          numbers come from the file plzcg.errs: numbers, then the text in quotes !
   3        
   4        moan MODULE
   5        
   6        CONSTANT
   7          LUTTY := 2
   8          LUOBJ := 5
   9          LUERR := 7
  10          RCOK := %80
  11          RCNFILE := %C7
  12          RCEOF := %C9
  13        
  14        TYPE
  15          PB ^BYTE
  16        
  17        EXTERNAL
  18          closeall PROCEDURE
  19          tryopen PROCEDURE (BYTE PB) RETURNS (BYTE)
  20          closelu PROCEDURE (BYTE)
  21          getsome PROCEDURE (BYTE PB WORD) RETURNS (WORD)
  22          rewind PROCEDURE (BYTE)
  23          truncate PROCEDURE (BYTE)
  24          putch PROCEDURE (BYTE BYTE)
  25          putdec PROCEDURE (BYTE WORD)
  26          puthex PROCEDURE (BYTE WORD)
  27          putstr PROCEDURE (BYTE PB)
  28          endmem PROCEDURE
  29          stop PROCEDURE
  30          errname ARRAY [49 BYTE]
  31          closing BYTE
  32        
  33        INTERNAL
  34          sccsid ARRAY [* BYTE] := '@[$]moan.unix.p%T1.1 11/05/81 11:44:03 - 87wega3.2c.%00'
  35          tabort ARRAY [* BYTE] := 'error abort %00'
  36          tprog1 ARRAY [* BYTE] := 'plzcg: %00'
  37          tblank ARRAY [2 BYTE] := [%20 0]
  38          tprog2 ARRAY [* BYTE] := 'plzcg: %00'
  39          topen ARRAY [* BYTE] := 'can%Qt open %00'
  40          teof ARRAY [* BYTE] := 'eof encountered on %00'
  41          tioerr ARRAY [* BYTE] := 'io error (rio # %%%00'
  42          ton ARRAY [* BYTE] := ') on %00'
  43          ttemp ARRAY [* BYTE] := 'temp file%00%00'
  44        
  45        INTERNAL
  46        
  47          abortmsg PROCEDURE (code BYTE)
  48          ENTRY
  49   1        putstr(LUTTY, #tabort[0])
  50   2        putdec(LUTTY, WORD code)
  51   3      END abortmsg
  52        
  53          copymsg PROCEDURE
  54          LOCAL
  55            n WORD
  56            c BYTE
  57          ENTRY
  58            DO
  59   1          n := getsome(LUERR, #c, 1)
  60   2          IF n = 0 THEN RETURN FI
  61   3          IF c = %27 THEN EXIT FI
  62            OD
  63            DO
  64   4          n := getsome(LUERR, #c, 1)
  65   5          IF n = 0 ORIF c = %27 THEN EXIT FI
  66   6          putch(LUTTY, c)
  67            OD
  68   7      END copymsg
  69        
  70          ! The next number outside of quotes, %FFFF at the end. !
  71          nextnum PROCEDURE RETURNS (num WORD)
  72          LOCAL
  73            c BYTE
  74            quoted BYTE
  75            n WORD
  76          ENTRY
  77   1        quoted := 0
  78   2        num := 0
  79            DO
  80   3          n := getsome(LUERR, #c, 1)
  81   4          IF n = 0 THEN
  82   5            num := %FFFF
  83   6            RETURN
  84              FI
  85   7          IF quoted = 1 THEN
  86   8            IF c = %27 THEN quoted := 0 FI
  87              ELSE
  88  10            IF c
  89                CASE '0' '1' '2' '3' '4' '5' '6' '7' '8' '9' THEN
  90  11              EXIT
  91                CASE %27 THEN
  92  12              quoted := 1
  93                FI
  94              FI
  95            OD
  96            DO
  97  13          IF c
  98              CASE '0' '1' '2' '3' '4' '5' '6' '7' '8' '9' THEN
  99  14            num := num * %0A + WORD (c - '0')
 100              ELSE
 101  15            RETURN
 102              FI
 103  16          n := getsome(LUERR, #c, 1)
 104  17          IF n = 0 THEN EXIT FI
 105            OD
 106  18        num := %FFFF
 107  19      END nextnum
 108        
 109          ! 255 in the file fits every code. !
 110          findmsg PROCEDURE (code BYTE)
 111          LOCAL
 112            num WORD
 113          ENTRY
 114            DO
 115   1          num := nextnum
 116   2          IF num = %FFFF THEN RETURN FI
 117   3          IF WORD code = num ORIF num = %FF THEN EXIT FI
 118            OD
 119   4        copymsg
 120   5      END findmsg
 121        
 122        GLOBAL
 123        
 124          ! The message of the error, the object file cut to nothing, the end. !
 125          fatal PROCEDURE (code BYTE)
 126          ENTRY
 127   1        closing := 1
 128   2        rewind(LUOBJ)
 129   3        truncate(LUOBJ)
 130   4        closeall
 131   5        IF code <> 0 THEN
 132   6          putstr(LUTTY, #tprog1[0])
 133   7          abortmsg(code)
 134            FI
 135   8        IF tryopen(LUERR, #errname[0]) = RCOK THEN
 136   9          IF code <> 0 THEN putstr(LUTTY, #tblank[0]) FI
 137  11          findmsg(code)
 138  12          closelu(LUERR)
 139            FI
 140  13        putch(LUTTY, %0D)
 141  14        closing := 0
 142  15        endmem
 143  16        stop
 144  17      END fatal
 145        
 146          ioabort PROCEDURE (rc WORD, name PB)
 147          ENTRY
 148   1        closing := 1
 149   2        putstr(LUTTY, #tprog2[0])
 150   3        IF rc
 151            CASE RCNFILE THEN
 152   4          putstr(LUTTY, #topen[0])
 153            CASE RCEOF THEN
 154   5          putstr(LUTTY, #teof[0])
 155            ELSE
 156   6          putstr(LUTTY, #tioerr[0])
 157   7          puthex(LUTTY, rc)
 158   8          putstr(LUTTY, #ton[0])
 159            FI
 160   9        IF name = NIL THEN
 161  10          putstr(LUTTY, #ttemp[0])
 162            ELSE
 163              DO
 164  11            IF name^ = 0 ORIF name^ = %20 THEN EXIT FI
 165  12            putch(LUTTY, name^)
 166  13            name := INC name
 167              OD
 168            FI
 169  14        putch(LUTTY, %0D)
 170  15        closeall
 171  16        endmem
 172  17        closing := 0
 173  18        stop
 174  19      END ioabort
 175        
 176        END moan
