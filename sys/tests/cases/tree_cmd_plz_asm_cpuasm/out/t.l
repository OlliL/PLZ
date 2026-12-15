plzsys 0.00                              
   1        ! cpuasm.p: /lib/as2 and /lib/asz2 0x8044..0x8108 (as2) (PLZ/SYS), module cpuasm of the overlay of pass 2 (u8as:
   2          e.cpuasm), with its data: small procedures the other modules call (some empty here) !
   3        
   4        cpuasm MODULE
   5        
   6        CONSTANT
   7          TRUE := %FF
   8          FALSE := 0
   9        
  10        EXTERNAL
  11          saverror PROCEDURE (BYTE)
  12          collectopcode PROCEDURE (WORD BYTE)
  13          oputldword PROCEDURE (BYTE BYTE WORD)
  14          putlistword PROCEDURE (BYTE WORD)
  15          instrerrflg BYTE
  16          initlimit BYTE
  17          bitcount BYTE
  18        
  19        GLOBAL
  20          sectioncheck PROCEDURE
  21          ENTRY
  22   1      END sectioncheck
  23        
  24          secwarntest PROCEDURE
  25          ENTRY
  26   1      END secwarntest
  27        
  28          p805c PROCEDURE (a BYTE, b BYTE)
  29          ENTRY
  30   1      END p805c
  31        
  32          getnonabsolutebyte PROCEDURE (q WORD)
  33          ENTRY
  34   1        instrerrflg := TRUE
  35   2        saverror(%5D)
  36   3        collectopcode(0, 1)
  37   4      END getnonabsolutebyte
  38        
  39          outputcheck PROCEDURE (v WORD) RETURNS (r WORD)
  40          ENTRY
  41   1        r := v
  42   2        IF bitcount = TRUE THEN
  43   3          oputldword(%34, 0, v)
  44   4          putlistword(%34, v)
  45   5          bitcount := %0F
  46   6          r := 0
  47            FI
  48   7      END outputcheck
  49        
  50          outputsec PROCEDURE
  51          ENTRY
  52   1      END outputsec
  53        
  54          listinit PROCEDURE
  55          ENTRY
  56   1        initlimit := %0F
  57   2      END listinit
  58        END cpuasm
