plzsys 0.00                              
   1        ! MemManager.p: /usr/bin/plzcg 0x1176..0x126a (PLZ/SYS), its data 0x0e84..0x0ec8: the memory of the records: taken in
   2          order, given back as a whole (memmark) !
   3        
   4        memmanager MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          PAIR RECORD [val WORD adr WORD]
   9          PTAB ARRAY [64 PAIR]
  10          PPTAB ^PTAB
  11        
  12        EXTERNAL
  13          addptr PROCEDURE (PB WORD) RETURNS (PB)
  14          subptr PROCEDURE (PB WORD) RETURNS (PB)
  15          wraps PROCEDURE (PB WORD) RETURNS (BYTE)
  16          maxptr PROCEDURE (PB) RETURNS (PB)
  17          align PROCEDURE (WORD BYTE) RETURNS (PB)
  18          fatal PROCEDURE (BYTE)
  19          getmem PROCEDURE RETURNS (PB WORD)
  20          freemem PROCEDURE
  21        
  22        INTERNAL
  23          sccsid ARRAY [* BYTE] := '@[$]MemManager.p%T1.1 11/05/81 11:41:22 - 87wega3.2c.%00'
  24        
  25        GLOBAL
  26          procs PPTAB  ! the procedures: number in the Z code (val) and address (adr, pass 3) !
  27          nprocs BYTE
  28        
  29        INTERNAL
  30          y0EBD ARRAY [5 BYTE]
  31          memptr PB
  32          memmark PB
  33          memend PB
  34        
  35        GLOBAL
  36        
  37          initmem PROCEDURE
  38          LOCAL
  39            n WORD
  40          ENTRY
  41   1        memptr, n := getmem
  42   2        IF wraps(memptr, n) = 1 THEN
  43   3          memend := maxptr(memptr)
  44            ELSE
  45   4          memend := addptr(memptr, n)
  46            FI
  47   5      END initmem
  48        
  49          endmem PROCEDURE
  50          ENTRY
  51   1        freemem
  52   2      END endmem
  53        
  54          alloc PROCEDURE (n WORD, mask BYTE) RETURNS (p PPTAB)
  55          ENTRY
  56   1        memptr := align(WORD memptr, mask)
  57   2        p := PPTAB memptr
  58   3        IF subptr(memend, n) < memptr ORIF memptr = NIL THEN fatal(5) FI
  59   5        memptr := addptr(memptr, n)
  60   6      END alloc
  61        
  62          markmem PROCEDURE
  63          ENTRY
  64   1        memmark := memptr
  65   2      END markmem
  66        
  67          ! Everything taken since markmem is free. !
  68          resetmem PROCEDURE
  69          ENTRY
  70   1        memptr := memmark
  71   2      END resetmem
  72        
  73        END memmanager
