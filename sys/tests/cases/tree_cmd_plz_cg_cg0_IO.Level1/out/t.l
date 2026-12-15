plzsys 0.00                              
   1        ! IO.Level1.p: /usr/bin/plzcg 0x053c..0x08d0 (PLZ/SYS), its data 0x04ea..0x052e: the calls of PLZ.IO with their errors
   2          !
   3        
   4        io_level1 MODULE
   5        
   6        CONSTANT
   7          LUZ := 4
   8          LUOBJ := 5
   9          LUTMP := 6
  10          RCOK := %80
  11          RCNEW := %82
  12          RCEOF := %C9
  13        
  14        TYPE
  15          PB ^BYTE
  16        
  17        EXTERNAL
  18          ioabort PROCEDURE (WORD PB)
  19          GETSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  20          PUTSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  21          OPEN PROCEDURE (BYTE PB BYTE) RETURNS (BYTE)
  22          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  23          CLOSE PROCEDURE (BYTE) RETURNS (BYTE)
  24          TRUNC PROCEDURE (BYTE) RETURNS (BYTE)
  25          BGETSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  26          BPUTSEQ PROCEDURE (BYTE PB WORD) RETURNS (WORD BYTE)
  27          files ARRAY [9 PB]
  28          closing BYTE
  29        
  30        INTERNAL
  31          sccsid ARRAY [* BYTE] := '@[$]IO.Level1.p%T1.1 11/05/81 11:40:35 - 87wega3.2c.%00'
  32          iorc BYTE
  33          iocount WORD
  34        
  35        INTERNAL
  36        
  37          ! The files read and written in blocks. !
  38          isblock PROCEDURE (lu BYTE) RETURNS (yes BYTE)
  39          ENTRY
  40   1        IF lu
  41            CASE LUZ LUTMP LUOBJ THEN
  42   2          yes := 1
  43            ELSE
  44   3          yes := 0
  45            FI
  46   4      END isblock
  47        
  48          ioerr PROCEDURE (lu BYTE, rc BYTE)
  49          ENTRY
  50   1        IF rc <> RCOK ANDIF closing <> 1 THEN ioabort(WORD rc, files[lu]) FI
  51   3      END ioerr
  52        
  53        GLOBAL
  54        
  55          tryopen PROCEDURE (lu BYTE, name PB) RETURNS (rc BYTE)
  56          ENTRY
  57   1        rc := OPEN(lu, name, 0)
  58   2      END tryopen
  59        
  60          openin PROCEDURE (lu BYTE, name PB)
  61          LOCAL
  62            rc BYTE
  63          ENTRY
  64   1        rc := OPEN(lu, name, 0)
  65   2        IF rc <> RCOK THEN ioabort(WORD rc, name) FI
  66   4      END openin
  67        
  68          ! Reading and writing; RCNEW: made. !
  69          openupd PROCEDURE (lu BYTE, name PB)
  70          LOCAL
  71            rc BYTE
  72          ENTRY
  73   1        rc := OPEN(lu, name, 3)
  74   2        IF rc <> RCOK ANDIF rc <> RCNEW THEN ioabort(WORD rc, name) FI
  75   4      END openupd
  76        
  77          openout PROCEDURE (lu BYTE, name PB)
  78          LOCAL
  79            rc BYTE
  80          ENTRY
  81   1        rc := OPEN(lu, name, 1)
  82   2        IF rc <> RCOK THEN ioabort(WORD rc, name) FI
  83   4      END openout
  84        
  85          closelu PROCEDURE (lu BYTE)
  86          LOCAL
  87            rc BYTE
  88          ENTRY
  89   1        rc := CLOSE(lu)
  90   2      END closelu
  91        
  92          putbuf PROCEDURE (lu BYTE, p PB, n WORD)
  93          ENTRY
  94   1        IF isblock(lu) = 1 THEN
  95   2          iocount, iorc := BPUTSEQ(lu, p, n)
  96            ELSE
  97   3          iocount, iorc := PUTSEQ(lu, p, n)
  98            FI
  99   4        IF iorc <> RCOK THEN ioerr(lu, iorc) FI
 100   6      END putbuf
 101        
 102          getbuf PROCEDURE (lu BYTE, p PB, n WORD)
 103          ENTRY
 104   1        IF isblock(lu) = 1 THEN
 105   2          iocount, iorc := BGETSEQ(lu, p, n)
 106            ELSE
 107   3          iocount, iorc := GETSEQ(lu, p, n)
 108            FI
 109   4        IF iorc <> RCOK THEN ioerr(lu, iorc) FI
 110   6      END getbuf
 111        
 112          ! The end of the file is no error when something was read. !
 113          getsome PROCEDURE (lu BYTE, p PB, n WORD) RETURNS (count WORD)
 114          ENTRY
 115   1        IF isblock(lu) = 1 THEN
 116   2          count, iorc := BGETSEQ(lu, p, n)
 117            ELSE
 118   3          count, iorc := GETSEQ(lu, p, n)
 119            FI
 120   4        IF iorc <> RCOK ANDIF (iorc <> RCEOF ORIF count <= 0) THEN ioerr(lu, iorc) FI
 121   6      END getsome
 122        
 123          rewind PROCEDURE (lu BYTE)
 124          ENTRY
 125   1        iorc := SEEK(lu, 0, 0, 0)
 126   2        IF iorc <> RCOK THEN ioerr(lu, iorc) FI
 127   4      END rewind
 128        
 129          seek PROCEDURE (lu BYTE, hi WORD, lo WORD, mode SHORT_INTEGER)
 130          ENTRY
 131   1        iorc := SEEK(lu, hi, lo, BYTE mode)
 132   2        IF iorc <> RCOK THEN ioerr(lu, iorc) FI
 133   4      END seek
 134        
 135          truncate PROCEDURE (lu BYTE)
 136          ENTRY
 137   1        iorc := TRUNC(lu)
 138   2        IF iorc <> RCOK THEN ioerr(lu, iorc) FI
 139   4      END truncate
 140        
 141          getblock PROCEDURE (lu BYTE, p PB, n WORD) RETURNS (count WORD)
 142          ENTRY
 143   1        count := getsome(lu, p, n)
 144   2      END getblock
 145        
 146          putblock PROCEDURE (lu BYTE, p PB, n WORD)
 147          ENTRY
 148   1        putbuf(lu, p, n)
 149   2      END putblock
 150        
 151        END io_level1
