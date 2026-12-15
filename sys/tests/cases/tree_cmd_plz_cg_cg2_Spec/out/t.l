plzsys 0.00                              
   1        ! Spec.p: /usr/lib/plzcg2 0xedce..0xf2ae (PLZ/SYS), its data 0x9f82..0xa1a2: the specification of a value: what is
   2          wanted (W...), size, the size the register has at least, byter 1: with halves, not0: not R0; the stack depth !
   3        
   4        spec MODULE
   5        
   6        CONSTANT
   7          SBYTE := 1
   8        
   9        TYPE
  10          PSPEC ^SPEC
  11          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  12        
  13        EXTERNAL
  14          fatal PROCEDURE (BYTE)
  15          depths ARRAY [20 WORD]
  16          ndepth BYTE
  17        
  18        INTERNAL
  19          sccsid ARRAY [* BYTE] := '@[$]Spec.p%T1.1 11/05/81 12:31:40 - 87wega3.2c.%00'
  20          specs ARRAY [31 SPEC]  ! the specifications; the list of the free ones starts in element 0 !
  21        
  22        GLOBAL
  23        
  24          initspec PROCEDURE
  25          LOCAL
  26            s PSPEC
  27          ENTRY
  28   1        s := #specs[0]
  29            DO
  30   2          IF s = #specs[%1E] THEN
  31   3            s^.next := 0
  32   4            EXIT
  33              FI
  34   5          s^.next := WORD INC s
  35   6          s := INC s
  36            OD
  37   7      END initspec
  38        
  39          newspec PROCEDURE (want BYTE, size BYTE, min BYTE, byter BYTE, not0 BYTE) RETURNS (r PSPEC)
  40          ENTRY
  41   1        r := PSPEC specs[0].next
  42   2        IF r = NIL THEN fatal(175) FI
  43   4        specs[0].next := r^.next
  44   5        r^.want := want
  45   6        r^.size := size
  46   7        r^.min := min
  47   8        r^.byter := byter
  48   9        r^.not0 := not0
  49  10        r^.reg := %FFFF
  50  11        r^.off := %FFFF
  51  12        r^.len := %FFFF
  52  13        r^.base := %FFFF
  53  14        IF size = SBYTE THEN r^.byter := 1 FI
  54  16        r^.next := %FFFF
  55  17      END newspec
  56        
  57          freespec PROCEDURE (s PSPEC)
  58          ENTRY
  59   1        IF s <> NIL ANDIF s^.next = %FFFF THEN
  60   2          s^.next := specs[0].next
  61   3          specs[0].next := WORD s
  62            FI
  63   4      END freespec
  64        
  65          swant PROCEDURE (s PSPEC) RETURNS (r BYTE)
  66          ENTRY
  67   1        r := s^.want
  68   2      END swant
  69        
  70          ssize PROCEDURE (s PSPEC) RETURNS (r BYTE)
  71          ENTRY
  72   1        r := s^.size
  73   2      END ssize
  74        
  75          smin PROCEDURE (s PSPEC) RETURNS (r BYTE)
  76          ENTRY
  77   1        r := s^.min
  78   2      END smin
  79        
  80          sbyter PROCEDURE (s PSPEC) RETURNS (r BYTE)
  81          ENTRY
  82   1        r := s^.byter
  83   2      END sbyter
  84        
  85          snot0 PROCEDURE (s PSPEC) RETURNS (r BYTE)
  86          ENTRY
  87   1        r := s^.not0
  88   2      END snot0
  89        
  90          setsreg PROCEDURE (s PSPEC, reg WORD)
  91          ENTRY
  92   1        s^.reg := reg
  93   2      END setsreg
  94        
  95          setsoff PROCEDURE (s PSPEC, off WORD)
  96          ENTRY
  97   1        s^.off := off
  98   2      END setsoff
  99        
 100          setslen PROCEDURE (s PSPEC, len WORD)
 101          ENTRY
 102   1        s^.len := len
 103   2      END setslen
 104        
 105          setsbase PROCEDURE (s PSPEC, base WORD)
 106          ENTRY
 107   1        s^.base := base
 108   2      END setsbase
 109        
 110          sreg PROCEDURE (s PSPEC) RETURNS (r WORD)
 111          ENTRY
 112   1        r := s^.reg
 113   2      END sreg
 114        
 115          soff PROCEDURE (s PSPEC) RETURNS (r WORD)
 116          ENTRY
 117   1        r := s^.off
 118   2      END soff
 119        
 120          slen PROCEDURE (s PSPEC) RETURNS (r WORD)
 121          ENTRY
 122   1        r := s^.len
 123   2      END slen
 124        
 125        INTERNAL
 126        
 127          sbase PROCEDURE (s PSPEC) RETURNS (r WORD)
 128          ENTRY
 129   1        r := s^.base
 130   2      END sbase
 131        
 132        GLOBAL
 133        
 134          initdepth PROCEDURE
 135          ENTRY
 136   1        ndepth := 0
 137   2        depths[0] := 0
 138   3      END initdepth
 139        
 140          depth PROCEDURE RETURNS (r WORD)
 141          ENTRY
 142   1        r := depths[ndepth]
 143   2      END depth
 144        
 145          adddepth PROCEDURE (n INTEGER)
 146          ENTRY
 147   1        depths[ndepth] += WORD n
 148   2        IF INTEGER depths[ndepth] < 0 THEN fatal(182) FI
 149   4      END adddepth
 150        
 151          addouter PROCEDURE (n WORD)
 152          ENTRY
 153   1        depths[ndepth - 1] += n
 154   2        IF INTEGER depths[ndepth - 1] < 0 THEN fatal(182) FI
 155   4      END addouter
 156        
 157          pushdepth PROCEDURE
 158          ENTRY
 159   1        IF ndepth < %13 THEN
 160   2          ndepth += 1
 161   3          depths[ndepth] := depths[ndepth - 1]
 162            ELSE
 163   4          fatal(180)
 164            FI
 165   5      END pushdepth
 166        
 167          popdepth PROCEDURE
 168          ENTRY
 169   1        IF ndepth > 0 THEN
 170   2          ndepth -= 1
 171            ELSE
 172   3          fatal(181)
 173            FI
 174   4      END popdepth
 175        
 176        END spec
