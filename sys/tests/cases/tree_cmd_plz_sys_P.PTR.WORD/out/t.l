plzsys 0.00                              
   1        ! P.PTR.WORD.p: /usr/bin/plzsys 0x6c32..0x6c80 (PLZ/SYS), its data 0x79a6..0x79dc: pointers as words !
   2        
   3        ptr_word MODULE
   4        
   5        TYPE
   6          PB ^BYTE
   7          POBJ ^OBJ
   8          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
   9        
  10        EXTERNAL
  11          wrword PROCEDURE (WORD) RETURNS (BYTE)
  12        
  13        INTERNAL
  14          sccsid ARRAY [* BYTE] := '@[$]P.PTR.WORD.p%T1.1 11/05/81 10:40:11 - 87wega3.2c.%00'
  15        
  16        GLOBAL
  17        
  18          subptr PROCEDURE (p PB, q PB) RETURNS (r WORD)
  19          ENTRY
  20   1        r := WORD p - WORD q
  21   2      END subptr
  22        
  23          wrptr PROCEDURE (p POBJ) RETURNS (r BYTE)
  24          ENTRY
  25   1        r := wrword(WORD p)
  26   2      END wrptr
  27        
  28        END ptr_word
