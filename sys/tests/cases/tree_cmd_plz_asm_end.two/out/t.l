plzsys 0.00                              
   1        ! end.two.p: /lib/as2 0x8108..0x8116 (PLZ/SYS), the last module of the overlay of pass 2 of as2 (u8as: e.end.two, the
   2          end of the name guessed), with its data 0x669a..0x6700: pass1 empty (the resident part calls it; the overlay of pass
   3          1 has the real one) and the rest of the data of as2d (two words %8E38, guess: what the data of pass 1 holds at
   4          0x59f4). !
   5        
   6        endtwo MODULE
   7        
   8        
   9        INTERNAL
  10          x669a ARRAY [2 WORD] := [%8E38 %8E38]
  11          x669e ARRAY [49 WORD]
  12        
  13        GLOBAL
  14          pass1 PROCEDURE (cmd ^BYTE)
  15          ENTRY
  16   1      END pass1
  17        END endtwo
