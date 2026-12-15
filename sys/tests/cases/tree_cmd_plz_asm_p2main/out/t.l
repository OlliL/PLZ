plzsys 0.00                              
   1        ! p2main.p: /lib/as2 and /lib/asz2 0x2c6a..0x2d5e (PLZ/SYS), module p2main of the overlay of pass 2 (u8as: e.p2main),
   2          with its data 0x59f4..0x5a16: the order of pass 2 and the summary of the errors (p2main), the rest of the object
   3          buffer (finishobj) !
   4        
   5        p2main MODULE
   6        
   7        CONSTANT
   8          CR := %0D
   9          TRUE := %FF
  10          FALSE := 0
  11          UNIX := 1
  12        
  13        TYPE
  14          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  15          PSYM ^SYM
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17          REC RECORD [kind b1 BYTE f2 f4 WORD b6 b7 BYTE f8 fa WORD bc bd BYTE]
  18          PREC ^REC
  19        
  20        EXTERNAL
  21          PUTSEQ PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  22          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  23          putdec3 PROCEDURE (WORD ^BYTE)
  24          quit PROCEDURE (WORD)
  25          closeall PROCEDURE
  26          inip2f PROCEDURE
  27          listinit PROCEDURE
  28          listerrors PROCEDURE
  29          pass2 PROCEDURE
  30          ERRCNT WORD
  31          mlist BYTE
  32          ovfflag WORD
  33          RCODE BYTE
  34          RET_BYTE WORD
  35          verbose BYTE
  36          objbuffer ARRAY [128 BYTE]
  37          objcount WORD
  38        
  39        GLOBAL
  40          ovbase WORD := %8E38
  41          x59f6 ARRAY [* BYTE] := 'Assembly complete%R'
  42          x5a08 ARRAY [* BYTE] := '%R'
  43          x5a09 ARRAY [* BYTE] := '   0 error'
  44          x5a13 ARRAY [* BYTE] := 's%R%00'
  45        
  46        GLOBAL
  47          p2main PROCEDURE
  48          ENTRY
  49   1        inip2f
  50   2        listinit
  51   3        pass2
  52   4        listerrors
  53   5        putdec3(ERRCNT, #x5a09[0])
  54   6        IF ERRCNT = 1 THEN x5a13[0] := ' ' FI
  55   8        IF verbose <> 0 ORIF ERRCNT <> 0 THEN RET_BYTE, RCODE := PUTSEQ(2, #x5a08[0], 13) FI
  56  10        IF verbose <> 0 THEN RET_BYTE, RCODE := PUTSEQ(2, #x59f6[0], 18) FI
  57  12        IF mlist <> 0 THEN
  58  13          RET_BYTE, RCODE := PUTSEQ(5, #x5a08[0], 13)
  59  14          RET_BYTE, RCODE := PUTSEQ(5, #x59f6[0], 18)
  60            FI
  61  15        closeall
  62  16        quit(ERRCNT)
  63  17      END p2main
  64        
  65          finishobj PROCEDURE
  66          ENTRY
  67   1        IF UNIX <> 0 ORIF ovfflag <> 0 THEN RET_BYTE, RCODE := put(6, #objbuffer[0], objcount) FI
  68   3      END finishobj
  69        END p2main
