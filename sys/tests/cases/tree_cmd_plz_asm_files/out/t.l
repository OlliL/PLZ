plzsys 0.00                              
   1        ! files.p: /lib/as2 and /lib/asz2 0x7dc2..0x8044 (as2) (PLZ/SYS), module files of the overlay of pass 2 (u8as:
   2          e.files.), with its data 0x660e..0x669a (as2): the I/O of pass 2: the errors of a unit (diskeror), open, get, put
   3          and seek with their checks, the intermediate file read by bytes and words (getifilebyte, getifileword), the listing
   4          buffer (unit 5) !
   5        
   6        files MODULE
   7        
   8        CONSTANT
   9          TRUE := %FF
  10          FALSE := 0
  11        
  12        EXTERNAL
  13          fatal PROCEDURE (BYTE)
  14          OPEN PROCEDURE (BYTE ^BYTE BYTE WORD) RETURNS (BYTE)
  15          get PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  16          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  17          SEEK PROCEDURE (BYTE WORD WORD BYTE) RETURNS (BYTE)
  18          iolun BYTE
  19          ioerrn BYTE
  20          ifilebuf ARRAY [256 BYTE]
  21          ifilecount WORD
  22          ifileflg BYTE
  23          endofile BYTE
  24        
  25        GLOBAL
  26          lfilebuf ARRAY [128 BYTE]
  27          lfilecount WORD
  28        
  29        GLOBAL
  30          diskeror PROCEDURE (lu BYTE, RCODE BYTE, code BYTE)
  31          ENTRY
  32   1        iolun := lu
  33   2        ioerrn := RCODE
  34   3        fatal(code)
  35   4      END diskeror
  36        
  37          openfile PROCEDURE (lu BYTE, name ^BYTE, mode BYTE, x WORD)
  38          LOCAL
  39            RCODE BYTE
  40          ENTRY
  41   1        RCODE := OPEN(lu, name, mode, x)
  42   2        IF RCODE <> %80 THEN diskeror(lu, RCODE, 1) FI
  43   4      END openfile
  44        
  45          readfile PROCEDURE (lu BYTE, p ^BYTE, n WORD)
  46          LOCAL
  47            RCODE BYTE
  48            RET_BYTE WORD
  49          ENTRY
  50   1        endofile := 0
  51   2        RET_BYTE, RCODE := get(lu, p, n)
  52   3        IF RCODE = %C9 THEN
  53   4          endofile := TRUE
  54            ELSE
  55   5          IF RCODE <> %80 THEN diskeror(lu, RCODE, 2) FI
  56            FI
  57   7      END readfile
  58        
  59          writefile PROCEDURE (lu BYTE, p ^BYTE, n WORD)
  60          LOCAL
  61            RCODE BYTE
  62            RET_BYTE WORD
  63          ENTRY
  64   1        RET_BYTE, RCODE := put(lu, p, n)
  65   2        IF RCODE <> %80 THEN diskeror(lu, RCODE, 3) FI
  66   4      END writefile
  67        
  68          seekfile PROCEDURE (lu BYTE, w WORD)
  69          LOCAL
  70            RCODE BYTE
  71          ENTRY
  72   1        RCODE := SEEK(lu, 0, w, 0)
  73   2        IF RCODE
  74            CASE %80 %C9 THEN
  75            ELSE
  76   3          diskeror(lu, RCODE, 4)
  77            FI
  78   4      END seekfile
  79        
  80          putifilebyte PROCEDURE (c BYTE)
  81          ENTRY
  82   1        ifilebuf[ifilecount] := c
  83   2        ifilecount += 1
  84   3        IF ifilecount = %100 THEN
  85   4          writefile(7, #ifilebuf[0], %100)
  86   5          ifilecount := 0
  87   6          ifileflg := TRUE
  88            FI
  89   7      END putifilebyte
  90        
  91          putlfilebyte PROCEDURE (c BYTE)
  92          ENTRY
  93   1        lfilebuf[lfilecount] := c
  94   2        lfilecount += 1
  95   3        IF lfilecount = %80 THEN
  96   4          writefile(5, #lfilebuf[0], %80)
  97   5          lfilecount := 0
  98            FI
  99   6      END putlfilebyte
 100        
 101          flushlfile PROCEDURE
 102          ENTRY
 103   1        writefile(5, #lfilebuf[0], lfilecount)
 104   2      END flushlfile
 105        
 106          getifilebyte PROCEDURE RETURNS (c BYTE)
 107          ENTRY
 108   1        IF ifilecount = %100 THEN
 109   2          readfile(7, #ifilebuf[0], %100)
 110   3          ifilecount := 0
 111            FI
 112   4        c := ifilebuf[ifilecount]
 113   5        ifilecount += 1
 114   6      END getifilebyte
 115        
 116          getifileword PROCEDURE RETURNS (w WORD)
 117          ENTRY
 118   1        w := WORD getifilebyte * 256
 119   2        w := WORD getifilebyte + w
 120   3      END getifileword
 121        END files
