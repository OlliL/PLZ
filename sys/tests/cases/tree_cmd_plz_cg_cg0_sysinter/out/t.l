plzsys 0.00                              
   1        ! sysinter.p: /usr/bin/plzcg 0x1b32..0x1be4 (PLZ/SYS), its data 0x10e2..0x5f36: the memory, the end; what another
   2          system would need is empty !
   3        
   4        sysinter MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8        
   9        EXTERNAL
  10          Exit PROCEDURE (WORD)
  11        
  12        INTERNAL
  13          sccsid ARRAY [* BYTE] := '@[$]sysinter.p%T1.1 11/05/81 11:45:33 - 87wega3.2c.%00'
  14          heap ARRAY [20001 BYTE]
  15        
  16        INTERNAL
  17        
  18          quit PROCEDURE
  19          ENTRY
  20   1        Exit(1)
  21   2      END quit
  22        
  23        GLOBAL
  24        
  25          stop PROCEDURE
  26          ENTRY
  27   1        quit
  28   2      END stop
  29        
  30          checkesc PROCEDURE
  31          ENTRY
  32   1      END checkesc
  33        
  34        INTERNAL
  35        
  36          sysnul1 PROCEDURE RETURNS (rc BYTE)
  37          ENTRY
  38   1        rc := %80
  39   2      END sysnul1
  40        
  41          sysnul2 PROCEDURE RETURNS (rc BYTE)
  42          ENTRY
  43   1        rc := %80
  44   2      END sysnul2
  45        
  46          sysnul3 PROCEDURE RETURNS (rc BYTE)
  47          ENTRY
  48   1        rc := %80
  49   2      END sysnul3
  50        
  51        GLOBAL
  52        
  53          getmem PROCEDURE RETURNS (p PB, n WORD)
  54          ENTRY
  55   1        p := #heap[0]
  56   2        n := %4E20
  57   3      END getmem
  58        
  59          freemem PROCEDURE
  60          ENTRY
  61   1      END freemem
  62        
  63        END sysinter
