plzsys 0.00                              
   1        ! P.VERSIONU.p: /usr/bin/plzsys 0x7422..0x743a (PLZ/SYS), its data 0x7de2..0x7e4c: the version !
   2        
   3        versionu MODULE
   4        
   5        TYPE
   6          PB ^BYTE
   7        
   8        INTERNAL
   9          sccsid ARRAY [* BYTE] := '@[$]P.VERSIONU.p%T1.3 04/22/82 11:42:16 - 87wega3.2c.%00'
  10          y7E17 ARRAY [7 BYTE] := [%70 %6C %7A %73 %79 %73 %20]
  11          version ARRAY [* BYTE] := '4.2  820422 (U) COPYRIGHT by 87wega3.2. 1982'
  12        
  13        GLOBAL
  14          versionp PB := #version[0]
  15        
  16        GLOBAL
  17        
  18          ! Empty. !
  19          trace6 PROCEDURE (p PB, a WORD, b WORD, c WORD, q PB, d WORD)
  20          ENTRY
  21   1      END trace6
  22        
  23        END versionu
