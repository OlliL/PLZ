plzsys 0.00                              
   1        ! Identify.p: /usr/lib/plzcg2 0xa922..0xace2 (PLZ/SYS), its data 0x8804..0x8966: the next Z code: its prefix and the
   2          numbers in it !
   3        
   4        identify MODULE
   5        
   6        CONSTANT
   7          EINSTR := 0
   8          EEND := 3
   9          ESTMT := %0C
  10          EPARMS := %20
  11        
  12        TYPE
  13          PNODE ^NODE
  14          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  15          RNG RECORD [lo BYTE hi BYTE code BYTE how BYTE]
  16        
  17        EXTERNAL
  18          fatal PROCEDURE (BYTE)
  19          isempty PROCEDURE RETURNS (BYTE)
  20          findrange PROCEDURE (BYTE BYTE) RETURNS (BYTE)
  21          newcode PROCEDURE (BYTE BYTE BYTE WORD WORD) RETURNS (PNODE)
  22          stmtcode PROCEDURE (BYTE PNODE) RETURNS (PNODE)
  23          readforms PROCEDURE (BYTE BYTE) RETURNS (PNODE)
  24          zcbyte PROCEDURE RETURNS (BYTE)
  25          zcnext PROCEDURE RETURNS (BYTE BYTE BYTE)
  26        
  27        INTERNAL
  28          sccsid ARRAY [* BYTE] := '@[$]Identify.p%T1.1 11/05/81 12:12:17 - 87wega3.2c.%00'
  29        
  30        GLOBAL
  31          ! the Z codes with a number in them: first, last, its code in templates, how the number is made !
  32          ranges ARRAY [40 RNG] := [[0 %0F %7C 0] [%10 %1F %7D 0] [%20 %20 %7F 4] [%21 %24 %69 1] [%25 %28 %68 1] [%33 %33
  33              %53 0] [%34 %34 %54 0] [%80 %90 %7F 0] [%91 %93 %4E 2] [%98 %9F %4F 1] [%A0 %A7 %50 1] [%A8 %AF %A8 3] [%B0 %B7
  34              %B0 3] [%B8 %BF %B8 3] [%C0 %C7 %C0 3] [%C8 %CF %C8 3] [%D0 %D7 %D0 3] [%D8 %DF %D8 3] [%E0 %E7 %E0 3] [%E8 %EF
  35              %E8 3] [%F0 %F7 %F0 3] [%F8 %FF %F8 3] [%FF 0 ...] [%70 %77 %70 3] [%78 %7F %78 3] [%80 %90 %3D 0] [%98 %9F %98
  36              3] [%A0 %A7 %A0 3] [%A8 %AF %A8 3] [%B0 %B7 %B0 3] [%B8 %BF %B8 3] [%C0 %C7 %C0 3] [%C8 %CF %C8 3] [%D0 %D7 %D0
  37              3] [%D8 %DF %D8 3] [%E0 %E7 %E0 3] [%E8 %EF %E8 3] [%F0 %F7 %F0 3] [%FF 0 ...] [0 ...]]
  38        
  39        INTERNAL
  40          shorts ARRAY [23 BYTE] := [%F8 %F9 2 3 0 %7A %7B %70 %74 %75 %55 0 0 0 %0E 0 0 0 %48 %45 %4B %4C 0]
  41        
  42        INTERNAL
  43        
  44          rangeval PROCEDURE (b BYTE, lo BYTE, how BYTE) RETURNS (r WORD)
  45          LOCAL
  46            v WORD
  47          ENTRY
  48   1        v := WORD (b - lo)
  49   2        IF how
  50            CASE 0 THEN
  51   3          r := v
  52            CASE 1 THEN
  53   4          r := v + 1
  54            CASE 2 THEN
  55   5          r := v * 2
  56            CASE 3 THEN
  57   6          r := WORD (b AND 7)
  58   7          IF r > 3 THEN r := r OR %FFF8 FI
  59            CASE 4 THEN
  60   9          r := %FFFF
  61            ELSE
  62  10          fatal(7)
  63            FI
  64  11      END rangeval
  65        
  66          shortcode PROCEDURE (pre BYTE, b BYTE) RETURNS (how BYTE, code BYTE, val WORD)
  67          LOCAL
  68            k BYTE
  69          ENTRY
  70   1        k := findrange(pre, b)
  71   2        IF k < %27 THEN
  72   3          code := ranges[k].code
  73   4          val := rangeval(b, ranges[k].lo, ranges[k].how)
  74   5          IF ranges[k].how
  75              CASE 0 1 2 4 THEN
  76   6            how := 1
  77              ELSE
  78   7            how := 0
  79              FI
  80            ELSE
  81   8          how := 0
  82   9          val := 0
  83  10          code := b
  84            FI
  85  11      END shortcode
  86        
  87          speccode PROCEDURE (b BYTE) RETURNS (val WORD, code BYTE)
  88          ENTRY
  89   1        IF b
  90            CASE 0 THEN
  91   2          val := %7FFF
  92            CASE 1 THEN
  93   3          val := WORD (-%8000)
  94            CASE 5 6 7 8 9 %0A %12 %13 %14 %15 THEN
  95   4          val := %8000
  96            CASE 2 3 %0E THEN
  97   5          val := 0
  98            ELSE
  99   6          fatal(8)
 100            FI
 101   7        code := shorts[b]
 102   8      END speccode
 103        
 104          plaincode PROCEDURE (b BYTE) RETURNS (val WORD, code BYTE)
 105          ENTRY
 106   1        val := 0
 107   2        code := b
 108   3      END plaincode
 109        
 110          prefixed PROCEDURE (pre BYTE, b BYTE) RETURNS (how BYTE, val WORD, code BYTE)
 111          ENTRY
 112   1        IF pre
 113            CASE %3A THEN
 114   2          how := 5
 115   3          val, code := speccode(b)
 116            CASE %3B THEN
 117   4          how := 4
 118   5          val, code := plaincode(b)
 119            ELSE
 120   6          fatal(9)
 121            FI
 122   7      END prefixed
 123        
 124        GLOBAL
 125        
 126          ! One statement: up to the end of its tree. !
 127          readtree PROCEDURE RETURNS (p PNODE, parms BYTE, last BYTE)
 128          LOCAL
 129            how BYTE
 130            pre BYTE
 131            b BYTE
 132            kind BYTE
 133            val WORD
 134            val2 WORD
 135            nres BYTE
 136          ENTRY
 137   1        parms := 0
 138   2        last := 0
 139            DO
 140   3          val := 0
 141   4          pre := 0
 142   5          val2 := 0
 143   6          kind, b, nres := zcnext
 144   7          IF kind
 145              CASE EINSTR THEN
 146   8            IF b
 147                CASE %3A %3B THEN
 148   9              how := b
 149  10              b := zcbyte
 150  11              pre, val2, b := prefixed(how, b)
 151                CASE %3E THEN
 152  12              how := b
 153  13              b := zcbyte
 154  14              pre, b, val := shortcode(how, b)
 155                ELSE
 156  15              how := %39
 157  16              pre, b, val := shortcode(how, b)
 158                FI
 159  17            p := newcode(pre, how, b, val, val2)
 160              CASE EEND THEN
 161  18            p := NIL
 162  19            last := 1
 163  20            EXIT
 164              CASE ESTMT THEN
 165  21            p := stmtcode(b, p)
 166              CASE EPARMS THEN
 167  22            p := readforms(b, nres)
 168  23            parms := 1
 169              FI
 170  24          IF isempty = 1 THEN EXIT FI
 171            OD
 172  25      END readtree
 173        
 174        END identify
