plzsys 0.00                              
   1        ! P.LASTMOD.p: /usr/bin/plzsys 0x59a2..0x59a2 (PLZ/SYS), its data 0x7184..0x760c: the buffers for the code (data only)
   2          !
   3        
   4        lastmod MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8        
   9        INTERNAL
  10          sccsid ARRAY [* BYTE] := '@[$]P.LASTMOD.p%T1.1 11/05/81 10:37:56 - 87wega3.2c.%00'
  11          y71B8 ARRAY [2 BYTE]
  12        
  13        GLOBAL
  14          codeptr PB  ! the next place in codebuf; afterwards (P.PARD5.p, P.PARD6.p) in the list of initial values !
  15          casestk PB  ! the stack of the CASE values, from the end of codebuf down !
  16          lhsbuf ARRAY [99 BYTE]  ! the code of the left side of an assignment !
  17        
  18        INTERNAL
  19          lhslast BYTE
  20        
  21        GLOBAL
  22          codebuf ARRAY [1000 BYTE]  ! the code of a procedure from 1 !
  23          codeend BYTE
  24        
  25        END lastmod
