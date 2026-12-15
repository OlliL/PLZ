plzsys 0.00                              
   1        ! p2vars.p: /lib/as2 and /lib/asz2 (data only) (PLZ/SYS), module p2vars of the overlay of pass 2 (u8as: e.p2vars),
   2          with its data 0x5a16..0x5b8c: the global data of pass 2 !
   3        
   4        p2vars MODULE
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
  15          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  16          REC RECORD [kind b1 BYTE f2 f4 WORD b6 b7 BYTE f8 fa WORD bc bd BYTE]
  17          PREC ^REC
  18        
  19        GLOBAL
  20          objbuffer ARRAY [128 BYTE]
  21          currentsection BYTE := 1
  22          currentarea BYTE := 1
  23          secwarn WORD
  24          objcount WORD
  25          errorbuffer ARRAY [20 BYTE]
  26          errpcbuffer ARRAY [20 WORD]
  27          errcount BYTE
  28          instrerrflg BYTE
  29          errflg BYTE
  30          experr BYTE
  31          endseg BYTE
  32          endofile BYTE
  33          locntr WORD
  34          list ARRAY [4 BYTE] := [%FF 0 0 %4F]
  35          initcount BYTE
  36          initlimit BYTE
  37          x5ae6 WORD
  38          listcol BYTE
  39          x5ae9 BYTE
  40          newline BYTE := TRUE
  41          x5aeb BYTE
  42          stmtnum WORD := 1
  43          stmtcol BYTE := %13
  44          bitcount BYTE := %0F
  45          sequencecount BYTE := 1
  46          ttyflag BYTE
  47          listflag BYTE := TRUE
  48          bexflag BYTE
  49          onelineflag BYTE
  50          onelncount BYTE
  51          pageflag BYTE
  52          repflag BYTE
  53          lastline BYTE
  54          readiline BYTE
  55          offsetpart ARRAY [10 REC]
  56          operandtype ARRAY [6 BYTE]
  57        END p2vars
