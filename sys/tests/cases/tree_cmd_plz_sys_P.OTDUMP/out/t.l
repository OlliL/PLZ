plzsys 0.00                              
   1        ! P.OTDUMP.p: /usr/bin/plzsys 0x6a40..0x6c32 (PLZ/SYS), its data 0x7926..0x79a6: the dump of the object table
   2          (dumping), numbers as text !
   3        
   4        otdump MODULE
   5        
   6        CONSTANT
   7          ODIM := %0B
   8        
   9        TYPE
  10          PB ^BYTE
  11          POBJ ^OBJ
  12          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  13        
  14        EXTERNAL
  15          numtext PROCEDURE (WORD PB BYTE BYTE) RETURNS (PB BYTE)
  16          put PROCEDURE (BYTE PB WORD)
  17          putchr PROCEDURE (BYTE BYTE)
  18          putstr PROCEDURE (BYTE PB WORD)
  19          puttext PROCEDURE (BYTE PB)
  20          dumping BYTE
  21          objfirst POBJ
  22          objlast POBJ
  23        
  24        INTERNAL
  25          sccsid ARRAY [* BYTE] := '@[$]P.OTDUMP.p%T1.1 11/05/81 10:39:51 - 87wega3.2c.%00'
  26        
  27        GLOBAL
  28          numwid BYTE := 4
  29          textend BYTE := '/'
  30        
  31        INTERNAL
  32          kindchar ARRAY [* BYTE] := 'GIETiFloCNLSt'  ! by the kind of an object !
  33        
  34        GLOBAL
  35          textmax WORD := %64
  36        
  37        INTERNAL
  38          numbuf ARRAY [18 BYTE]
  39          txdump ARRAY [* BYTE] := 'OBJECT TABLE DUMP%R/'
  40          txloc ARRAY [* BYTE] := 'L=/'
  41          txtyp ARRAY [* BYTE] := ' D=/'
  42          txkind ARRAY [* BYTE] := ' C=/'
  43          txval ARRAY [* BYTE] := ' A=/'
  44          txlink ARRAY [* BYTE] := ' S=/'
  45          txid ARRAY [* BYTE] := ' I=/'
  46        
  47        GLOBAL
  48        
  49          putdec PROCEDURE (lu BYTE, n PB)
  50          LOCAL
  51            p PB
  52            len BYTE
  53          ENTRY
  54   1        p, len := numtext(WORD n, #numbuf[0], %0A, numwid)
  55   2        put(lu, #numbuf[0], WORD len)
  56   3      END putdec
  57        
  58        INTERNAL
  59        
  60          puthex PROCEDURE (lu BYTE, n POBJ)
  61          LOCAL
  62            p PB
  63            len BYTE
  64          ENTRY
  65   1        p, len := numtext(WORD n, #numbuf[0], %10, numwid)
  66   2        put(lu, #numbuf[0], WORD len)
  67   3      END puthex
  68        
  69          putid PROCEDURE (lu BYTE, p PB)
  70          LOCAL
  71            n WORD
  72          ENTRY
  73   1        n := WORD p^
  74   2        putstr(lu, INC p, n)
  75   3      END putid
  76        
  77          dumptab PROCEDURE
  78          LOCAL
  79            o POBJ
  80          ENTRY
  81   1        IF dumping <> 0 THEN
  82   2          puttext(5, #txdump[0])
  83   3          o := objfirst
  84              DO
  85   4            IF o > objlast THEN EXIT FI
  86   5            puttext(5, #txloc[0])
  87   6            puthex(5, o)
  88   7            puttext(5, #txtyp[0])
  89   8            puthex(5, o^.typ)
  90   9            puttext(5, #txkind[0])
  91  10            putchr(5, kindchar[o^.kind])
  92  11            puttext(5, #txval[0])
  93  12            puthex(5, POBJ o^.val)
  94  13            puttext(5, #txlink[0])
  95  14            puthex(5, o^.link)
  96  15            IF o^.kind <> ODIM THEN
  97  16              puttext(5, #txid[0])
  98  17              IF o^.id <> NIL THEN putid(5, o^.id) FI
  99                FI
 100  19            putchr(5, %0D)
 101  20            o := INC o
 102              OD
 103            FI
 104  21      END dumptab
 105        
 106        GLOBAL
 107        
 108          addptr PROCEDURE (p PB, n WORD) RETURNS (q PB)
 109          ENTRY
 110   1        q := PB (WORD p + n)
 111   2      END addptr
 112        
 113        END otdump
