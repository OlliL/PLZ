plzsys 0.00                              
   1        ! Dummy.p: /usr/lib/plzcg2 0x29b6..0x29f2 (PLZ/SYS), its data 0x60c0..0x60f0: the entries of the other passes !
   2        
   3        dummy MODULE
   4        
   5        INTERNAL
   6          sccsid ARRAY [* BYTE] := '@[$]Dummy.p%T1.1 11/05/81 12:10:10 - 87wega3.2c.%00'
   7        
   8        GLOBAL
   9        
  10          openall PROCEDURE
  11          ENTRY
  12   1      END openall
  13        
  14          prochdr PROCEDURE
  15          ENTRY
  16   1      END prochdr
  17        
  18          procdata PROCEDURE
  19          ENTRY
  20   1      END procdata
  21        
  22          procpet PROCEDURE
  23          ENTRY
  24   1      END procpet
  25        
  26          pass3 PROCEDURE
  27          ENTRY
  28   1      END pass3
  29        
  30        END dummy
