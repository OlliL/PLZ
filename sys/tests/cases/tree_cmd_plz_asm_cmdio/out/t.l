plzsys 0.00                              
   1        ! cmdio.p: /bin/as 0x1eec..0x2096 (PLZ/SYS): the names of the output files; puts (a string to a unit), getc (the
   2          source in blocks of 512 bytes; at the end %7F twice, then ERR 199), fopen (OPEN with the messages of as). !
   3        
   4        cmdio MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8          NAMELEN := 68
   9        
  10        EXTERNAL
  11          GETSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  12          OPEN PROCEDURE (BYTE ^BYTE BYTE) RETURNS (BYTE)
  13          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  14          fatal PROCEDURE (BYTE)
  15          abort PROCEDURE
  16          ioerrn BYTE
  17          iolun BYTE
  18        
  19        GLOBAL
  20          lstfnb ARRAY [71 BYTE] := [CR ...]
  21          objfnb ARRAY [73 BYTE] := [CR ...]
  22          relfnb ARRAY [71 BYTE] := [CR ...]
  23          name4 ARRAY [71 BYTE] := [CR ...]
  24        
  25        INTERNAL
  26          n WORD
  27          eofcnt BYTE
  28          nfmsg ARRAY [* BYTE] := '%RFILE NOT FOUND: '
  29          p ^BYTE
  30          wcount WORD
  31          buf ARRAY [512 BYTE]
  32          bufn WORD
  33          bufp ^BYTE := #buf[0]
  34          errmsg ARRAY [* BYTE] := 'ERR 199%R'
  35        
  36        GLOBAL
  37        
  38          ! Writes len bytes to the unit lu (fatal error 3 when that fails). !
  39          puts PROCEDURE (lu BYTE, s ^BYTE, len WORD)
  40          ENTRY
  41   1        IF len <> 0 THEN
  42   2          iolun := lu
  43   3          wcount, ioerrn := put(lu, s, len)
  44   4          IF ioerrn <> %80 THEN fatal(3) FI
  45            FI
  46   6      END puts
  47        
  48          ! The next character of the source (unit 4, blocks of 512 bytes); %7F at the end, "ERR 199" and abort when it is
  49            read past the end three times; fatal error 2 for a read error. !
  50          getc PROCEDURE RETURNS (c BYTE)
  51          ENTRY
  52   1        IF bufn = 0 THEN
  53   2          iolun := 4
  54   3          bufp := #buf[0]
  55   4          bufn, ioerrn := GETSEQ(4, bufp, 512)
  56   5          IF ioerrn <> %80 THEN
  57   6            IF ioerrn = %C9 THEN
  58   7              IF bufn = 0 THEN
  59   8                eofcnt += 1
  60   9                IF eofcnt < 3 THEN
  61  10                  c := %7F
  62  11                  RETURN
  63                    ELSE
  64  12                  puts(2, #errmsg[0], 8)
  65  13                  abort
  66                    FI
  67                  FI
  68                ELSE
  69  14              fatal(2)
  70                FI
  71              FI
  72            FI
  73  15        c := bufp^
  74  16        bufp := INC bufp
  75  17        bufn -= 1
  76  18      END getc
  77        
  78          ! Opens the unit lu with name and mode: "FILE NOT FOUND" and abort when it is not there; fatal error 1 for any
  79            other error (%82 is accepted for the units 7, 8, 9). !
  80          fopen PROCEDURE (lu BYTE, name ^BYTE, mode BYTE)
  81          ENTRY
  82   1        iolun := lu
  83   2        ioerrn := OPEN(lu, name, mode)
  84   3        IF ioerrn
  85              CASE %80 THEN
  86              CASE %82 THEN
  87   4            IF lu <> 7 ANDIF lu <> 8 ANDIF lu <> 9 THEN fatal(1) FI
  88              CASE %C7 THEN
  89   6            puts(2, #nfmsg[0], 17)
  90   7            n := 0
  91   8            p := name
  92                DO
  93   9              IF p^ = CR THEN EXIT FI
  94  10              n += 1
  95  11              p := INC p
  96                OD
  97  12            puts(2, name, n)
  98  13            abort
  99            ELSE
 100  14          fatal(1)
 101            FI
 102  15      END fopen
 103        END cmdio
