plzsys 0.00                              
   1        ! main.p: /bin/as 0x2bf2..0x2c36 (PLZ/SYS): asmain, called by main with the command line: pass 1 (the
   2          overlay of /bin/as), then the loader of pass 2; in the overlay (inovl set) pass 2. flushobj: the end of an overlay. !
   3        
   4        main MODULE
   5        
   6        CONSTANT
   7          TRUE := %FF
   8        
   9        EXTERNAL
  10          overlay PROCEDURE
  11          pass1 PROCEDURE (^BYTE)
  12          p2main PROCEDURE
  13          finishobj PROCEDURE
  14          inovl BYTE
  15        
  16        GLOBAL
  17        
  18          ! pass1 in the resident part with its overlay, then the overlay of pass 2 loaded (overlay) and p2main. !
  19          asmain PROCEDURE (cmd ^BYTE)
  20          ENTRY
  21   1        IF inovl = 0 THEN
  22   2          pass1(cmd)
  23   3          inovl := TRUE
  24   4          overlay
  25            FI
  26   5        p2main
  27   6      END asmain
  28        
  29          ! The end of the overlay of pass 2 (finishobj), when it is loaded. !
  30          flushobj PROCEDURE
  31          ENTRY
  32   1        IF inovl <> 0 THEN finishobj FI
  33   3      END flushobj
  34        END main
