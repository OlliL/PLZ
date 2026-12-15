plzsys 0.00                              
   1        ! ProcessPET.p: /usr/bin/plzcg 0x3490..0x3534 (PLZ/SYS), its data 0x625a..0x6290: the table of the procedures !
   2        
   3        processpet MODULE
   4        
   5        CONSTANT
   6          SLONG := 7
   7        
   8        TYPE
   9          PAIR RECORD [val WORD adr WORD]
  10          PTAB ARRAY [64 PAIR]
  11          PPTAB ^PTAB
  12        
  13        EXTERNAL
  14          getzb PROCEDURE RETURNS (BYTE)
  15          getzw PROCEDURE RETURNS (WORD)
  16          alloc PROCEDURE (WORD BYTE) RETURNS (PPTAB)
  17          hasprocs WORD
  18          procs PPTAB
  19          nprocs BYTE
  20        
  21        INTERNAL
  22          sccsid ARRAY [* BYTE] := '@[$]ProcessPET.p%T1.1 11/05/81 11:58:20 - 87wega3.2c.%00'
  23        
  24        GLOBAL
  25        
  26          procpet PROCEDURE
  27          LOCAL
  28            b BYTE
  29            k BYTE
  30          ENTRY
  31   1        IF hasprocs = 0 THEN
  32   2          procs := NIL
  33   3          nprocs := 0
  34            ELSE
  35   4          b := getzb
  36   5          nprocs := getzb
  37   6          b := getzb
  38   7          procs := alloc(WORD nprocs * 4, SLONG)
  39   8          k := 0
  40              DO
  41   9            IF k >= nprocs THEN EXIT FI
  42  10            procs^[k].val := getzw
  43  11            procs^[k].adr := %FFFF
  44  12            k += 1
  45              OD
  46            FI
  47  13      END procpet
  48        
  49        END processpet
