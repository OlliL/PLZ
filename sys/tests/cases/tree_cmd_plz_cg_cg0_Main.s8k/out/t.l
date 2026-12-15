plzsys 0.00                              
   1        ! Main.s8k.p: /usr/bin/plzcg 0x1076..0x1176 (PLZ/SYS), its data 0x0de2..0x0e84: the three passes: each overlay does
   2          its own and calls the next one !
   3        
   4        main_s8k MODULE
   5        
   6        CONSTANT
   7          LUTTY := 2
   8        
   9        TYPE
  10          PB ^BYTE
  11        
  12        EXTERNAL
  13          overlay PROCEDURE
  14          closeall PROCEDURE
  15          initio PROCEDURE
  16          putdec PROCEDURE (BYTE WORD)
  17          putstr PROCEDURE (BYTE PB)
  18          initmem PROCEDURE
  19          endmem PROCEDURE
  20          markmem PROCEDURE
  21          pass2 PROCEDURE
  22          pass3 PROCEDURE RETURNS (WORD WORD)
  23          openall PROCEDURE (PB)
  24          procdata PROCEDURE
  25          prochdr PROCEDURE
  26          procpet PROCEDURE
  27          version ARRAY [36 BYTE]
  28          optverb BYTE
  29        
  30        INTERNAL
  31          sccsid ARRAY [* BYTE] := '@[$]Main.s8k.p%T1.1 11/05/81 11:41:08 - 87wega3.2c.%00'
  32        
  33        GLOBAL
  34          passno WORD := 1
  35        
  36        INTERNAL
  37          tdata ARRAY [* BYTE] := 'Copying Data Section%R%00'
  38          tprog ARRAY [* BYTE] := 'Reading Program Section%R%00'
  39          tcode ARRAY [* BYTE] := ' code bytes produced%T%00'
  40          tdatab ARRAY [* BYTE] := ' data bytes produced%R%00%00'
  41        
  42        GLOBAL
  43        
  44          cgmain PROCEDURE (line PB)
  45          LOCAL
  46            code WORD
  47            data WORD
  48          ENTRY
  49   1        IF passno
  50            CASE 1 THEN
  51   2          openall(line)
  52   3          IF optverb = 1 THEN putstr(LUTTY, #version[0]) FI
  53   5          initio
  54   6          initmem
  55   7          prochdr
  56   8          IF optverb = 1 THEN putstr(LUTTY, #tdata[0]) FI
  57  10          procdata
  58  11          procpet
  59  12          markmem
  60  13          passno := passno + 1
  61  14          overlay
  62            CASE 2 THEN
  63  15          IF optverb = 1 THEN putstr(LUTTY, #tprog[0]) FI
  64  17          pass2
  65  18          passno := passno + 1
  66  19          overlay
  67            CASE 3 THEN
  68  20          code, data := pass3
  69  21          IF optverb = 1 THEN
  70  22            putdec(LUTTY, code)
  71  23            putstr(LUTTY, #tcode[0])
  72  24            putdec(LUTTY, data)
  73  25            putstr(LUTTY, #tdatab[0])
  74              FI
  75  26          closeall
  76  27          endmem
  77            FI
  78  28      END cgmain
  79        
  80        END main_s8k
