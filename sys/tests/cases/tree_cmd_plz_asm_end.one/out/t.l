plzsys 0.00                              
   1        ! end.one.p: /bin/as 0xb552..0xb56a (PLZ/SYS), module endone of the overlay of pass 1 (u8as: e.end.on (the end of the
   2          name guessed)), with its data 0x6472..0x6d00: p2main and finishobj empty (the resident part calls them; in the
   3          overlays of pass 2 they do the work), the rest of the data !
   4        
   5        endone MODULE
   6        
   7        
   8        INTERNAL
   9          pad1 ARRAY [1001 WORD]
  10          mark ARRAY [2 WORD] := [%AAAA %5555]
  11          pad2 ARRAY [92 WORD]
  12        
  13        GLOBAL
  14          ! Empty in pass 1 (the resident part calls it; the overlay of pass 2 has the real one). !
  15          p2main PROCEDURE
  16          ENTRY
  17   1      END p2main
  18        
  19          ! Empty in pass 1. !
  20          finishobj PROCEDURE
  21          ENTRY
  22   1      END finishobj
  23        END endone
