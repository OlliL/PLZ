plzsys 0.00                              
   1        ! P.firstmod.p: /usr/bin/plzsys 0x4c86..0x4cc6 (PLZ/SYS), its data 0x071e..0x6514: the object table and, from its
   2          other end, the characters of the names !
   3        
   4        firstmod MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8          POBJ ^OBJ
   9          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  10        
  11        EXTERNAL
  12          objfirst POBJ
  13          strlow PB
  14        
  15        INTERNAL
  16          sccsid ARRAY [* BYTE] := '@[$]P.firstmod.p%T1.1 11/05/81 10:41:32 - 87wega3.2c.%00'
  17          objtab ARRAY [12000 WORD]  ! objects from the start up, names from the end down !
  18        
  19        GLOBAL
  20        
  21          ! Empty; called before a file is opened and at a line end. !
  22          empty1 PROCEDURE
  23          ENTRY
  24   1      END empty1
  25        
  26          ! The bounds of the table. !
  27          settab PROCEDURE
  28          ENTRY
  29   1        objfirst := POBJ #objtab[0]
  30   2        strlow := PB #objtab[%5DC0 / 2]
  31   3      END settab
  32        
  33        END firstmod
