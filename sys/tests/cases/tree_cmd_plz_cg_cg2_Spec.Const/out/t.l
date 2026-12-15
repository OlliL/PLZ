plzsys 0.00                              
   1        ! Spec.Const.p: /usr/lib/plzcg2 0xedce..0xedce (PLZ/SYS), its data 0x9edc..0x9f82: specifications used everywhere !
   2        
   3        spec_const MODULE
   4        
   5        TYPE
   6          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
   7        
   8        INTERNAL
   9          sccsid ARRAY [* BYTE] := '@[$]Spec.Const.p%T1.1 11/05/81 12:19:29 - 87wega3.2c.%00'
  10        
  11        GLOBAL
  12          sindex SPEC := [0 3 3 0 1 %FFFF %FFFF %FFFF %FFFF 0]  ! an index: a word register, not R0 !
  13          spush SPEC := [6 0 3 0 0 %FFFF %FFFF %FFFF %FFFF 0]
  14          slong SPEC := [0 7 0 0 0 %FFFF %FFFF %FFFF %FFFF 0]
  15          sword SPEC := [0 3 0 0 0 %FFFF %FFFF %FFFF %FFFF 0]
  16          sbyte SPEC := [0 1 3 1 0 %FFFF %FFFF %FFFF %FFFF 0]
  17          sregparm SPEC := [8 0 0 1 0 %FFFF %FFFF %FFFF %FFFF 0]
  18          sstkparm SPEC := [9 0 0 0 0 %FFFF %FFFF %FFFF %FFFF 0]
  19        
  20        END spec_const
