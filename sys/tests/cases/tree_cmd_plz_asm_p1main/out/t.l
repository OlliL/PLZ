plzsys 0.00                              
   1        ! p1main.p: /bin/as 0x2c6a..0x2cdc (PLZ/SYS), module p1main of the overlay of pass 1 (u8as: s.p1main, there in
   2          PLZ/ASM), with its data 0x59f4..0x5a06: the order of pass 1 (pass1) !
   3        
   4        p1main MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8          TRUE := %FF
   9          FALSE := 0
  10          UNIX := 1
  11        
  12        TYPE
  13          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  14          PSYM ^SYM
  15          PW ^WORD
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17        
  18        EXTERNAL
  19          scan ^BYTE
  20          cmdline PROCEDURE
  21          stpage PROCEDURE
  22          pbody PROCEDURE
  23          jumpall PROCEDURE
  24          iputbyte PROCEDURE (BYTE)
  25          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  26          PUTSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  27          ifilebuf ARRAY [256 BYTE]
  28          ifilecount WORD
  29          RET_BYTE WORD
  30          RCODE BYTE
  31          verbose BYTE
  32        
  33        GLOBAL
  34          ovbase WORD := %8E38
  35          p1msg ARRAY [* BYTE] := 'Pass 1 complete%R'
  36        
  37        GLOBAL
  38          ! The order of pass 1: the command line, the memory, the body of the source (pbody), jumpall, record 3 (the end)
  39            and the rest of ifilebuf to the intermediate file, "Pass 1 complete" with -v. !
  40          pass1 PROCEDURE (cmd ^BYTE)
  41          ENTRY
  42   1        scan := cmd
  43   2        cmdline
  44   3        stpage
  45   4        pbody
  46   5        jumpall
  47   6        iputbyte(3)
  48   7        RET_BYTE, RCODE := put(7, #ifilebuf[0], ifilecount)
  49   8        IF verbose = TRUE THEN RET_BYTE, RCODE := PUTSEQ(2, #p1msg[0], 16) FI
  50  10      END pass1
  51        END p1main
