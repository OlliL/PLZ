plzsys 0.00                              
   1        ! Update.p: /usr/lib/plzcg3 0x7e44..0x80bc (PLZ/SYS), its data 0x7400..0x743c: what the object file gets at its end:
   2          addresses of procedures, statement tables, sizes !
   3        
   4        update MODULE
   5        
   6        CONSTANT
   7          LUOBJ := 5
   8        
   9        TYPE
  10          PB ^BYTE
  11          PLNK ^LNK
  12          LNK RECORD [pos WORD next PLNK]
  13          PAIR RECORD [val WORD adr WORD]
  14          PTAB ARRAY [64 PAIR]
  15          PLTAB ^LTAB
  16          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  17          PPTAB ^PTAB
  18        
  19        EXTERNAL
  20          putbuf PROCEDURE (BYTE PB WORD)
  21          getbuf PROCEDURE (BYTE PB WORD)
  22          seek PROCEDURE (BYTE WORD WORD SHORT_INTEGER)
  23          fatal PROCEDURE (BYTE)
  24          segment BYTE
  25          datapos WORD
  26          codepos WORD
  27          linetabs PLTAB
  28          globprocs PLNK
  29          procs PPTAB
  30          nprocs BYTE
  31          curtab PLTAB
  32          curline BYTE
  33        
  34        INTERNAL
  35          sccsid ARRAY [* BYTE] := '@[$]Update.p%T1.1 11/05/81 12:44:55 - 87wega3.2c.%00'
  36          rec6 ARRAY [4 BYTE]
  37          rec6hi BYTE
  38          rec6lo BYTE
  39          rec5 ARRAY [3 BYTE]
  40          rec5hi BYTE
  41          rec5lo BYTE
  42        
  43        GLOBAL
  44        
  45          initstmts PROCEDURE
  46          ENTRY
  47   1        curtab := linetabs
  48   2        curline := 0
  49   3      END initstmts
  50        
  51          putglobs PROCEDURE
  52          LOCAL
  53            p PLNK
  54            k WORD
  55            adr WORD
  56          ENTRY
  57   1        p := globprocs
  58            DO
  59   2          IF p = NIL THEN EXIT FI
  60   3          seek(LUOBJ, 0, p^.pos, 0)
  61   4          getbuf(LUOBJ, #rec6[0], 6)
  62   5          k := WORD rec6hi * %0100 + WORD rec6lo
  63   6          IF WORD nprocs < k ORIF k = 0 THEN fatal(190) FI
  64   8          adr := procs^[k - 1].adr
  65   9          rec6lo := BYTE adr
  66  10          rec6hi := BYTE (adr / %0100)
  67  11          seek(LUOBJ, 0, p^.pos, 0)
  68  12          putbuf(LUOBJ, #rec6[0], 6)
  69  13          p := p^.next
  70            OD
  71  14      END putglobs
  72        
  73          putlines PROCEDURE
  74          LOCAL
  75            p PLTAB
  76          ENTRY
  77   1        p := linetabs
  78            DO
  79   2          IF p = NIL THEN EXIT FI
  80   3          seek(LUOBJ, 0, p^.pos, 0)
  81   4          putbuf(LUOBJ, PB #p^.tab[0], 4 * WORD p^.n)
  82   5          p := p^.next
  83            OD
  84   6      END putlines
  85        
  86          putsizes PROCEDURE (code WORD, data WORD) RETURNS (r WORD)
  87          LOCAL
  88            hi BYTE
  89            lo BYTE
  90          ENTRY
  91   1        seek(LUOBJ, 0, datapos, 0)
  92   2        getbuf(LUOBJ, #rec5[0], 5)
  93   3        rec5lo := BYTE data
  94   4        rec5hi := BYTE (data / %0100)
  95   5        seek(LUOBJ, 0, datapos, 0)
  96   6        putbuf(LUOBJ, #rec5[0], 5)
  97   7        r := data
  98   8        seek(LUOBJ, 0, codepos, 0)
  99   9        getbuf(LUOBJ, #rec5[0], 5)
 100  10        rec5lo := BYTE code
 101  11        rec5hi := BYTE (code / %0100)
 102  12        seek(LUOBJ, 0, codepos, 0)
 103  13        putbuf(LUOBJ, #rec5[0], 5)
 104  14        IF segment = 1 THEN
 105  15          seek(LUOBJ, 0, 4, 0)
 106            ELSE
 107  16          seek(LUOBJ, 0, 2, 0)
 108            FI
 109  17        lo := BYTE (data + code)
 110  18        hi := BYTE ((data + code) / %0100)
 111  19        putbuf(LUOBJ, #hi, 2)
 112  20      END putsizes
 113        
 114        END update
