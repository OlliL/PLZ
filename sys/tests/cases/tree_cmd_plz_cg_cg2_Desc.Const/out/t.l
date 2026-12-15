plzsys 0.00                              
   1        ! Desc.Const.p: /usr/lib/plzcg2 0x59d2..0x5ab0 (PLZ/SYS), its data 0x660c..0x67c2: descriptors used everywhere !
   2        
   3        desc_const MODULE
   4        
   5        TYPE
   6          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
   7        
   8        EXTERNAL
   9          regsize PROCEDURE (WORD) RETURNS (BYTE)
  10          segment BYTE
  11          regfp WORD
  12          regsp WORD
  13          regspo WORD
  14        
  15        INTERNAL
  16          sccsid ARRAY [* BYTE] := '@[$]Desc.Const.p%T1.1 11/05/81 12:08:34 - 87wega3.2c.%00'
  17          dtos DESC := [1 3 0 ...]  ! the value on top of the stack: @SP !
  18        
  19        GLOBAL
  20          dframe DESC := [1 8 0 ...]  ! mode MSTK with the frame pointer as its base !
  21          dsaved DESC := [0 2 0 ...]  ! R8, the first register saved in the frame !
  22          dspoff DESC := [0 2 3 0 ...]  ! the offset half of the stack pointer !
  23          dstack DESC := [1 8 0 ...]  ! the operand of PUSH and POP !
  24          dsp DESC := [0 2 0 ...]  ! the stack pointer !
  25          dresult DESC := [1 8 0 ...]  ! a result on the stack !
  26          dconst DESC := [0 1 0 0 0 0 0 1 0 ...]  ! a constant; its value is set before use !
  27          dzero DESC := [0 1 0 0 0 0 0 1 0 ...]
  28          dimm1 DESC := [0 1 0 0 0 0 0 1 1 0]
  29          dimm2 DESC := [0 1 0 0 0 0 0 1 2 0]
  30          dimm3 DESC := [0 1 0 0 0 0 0 1 3 0]
  31          dimm4 DESC := [0 1 0 0 0 0 0 1 4 0]
  32          dimm6 DESC := [0 1 0 0 0 0 0 1 6 0]
  33          dimm7 DESC := [0 1 0 0 0 0 0 1 7 0]
  34          dimm8 DESC := [0 1 0 0 0 0 0 1 8 0]
  35          dimm15 DESC := [0 1 0 0 0 0 0 1 %0F 0]
  36          dcceq DESC := [0 %0C 0 0 0 0 0 1 6 0]
  37          dccne DESC := [0 %0C 0 0 0 0 0 1 %0E 0]
  38          dcctrue DESC := [0 %0C 0 0 0 0 0 1 8 0]
  39          dccult DESC := [0 %0C 0 0 0 0 0 1 7 0]
  40          dccmi DESC := [0 %0C 0 0 0 0 0 1 5 0]
  41          dcc DESC := [0 %0C 0 0 0 0 0 1 0 ...]  ! a condition; set before use !
  42          dlabel DESC := [0 9 0 0 0 0 0 5 0 ...]  ! a label; set before use !
  43        
  44        GLOBAL
  45        
  46          initconst PROCEDURE
  47          ENTRY
  48   1        IF segment = 1 THEN
  49   2          dtos.base := regsp
  50   3          dtos.size := regsize(regsp)
  51   4          dframe.base := regfp
  52   5          dframe.size := regsize(regfp)
  53   6          dstack.base := regsp
  54   7          dstack.size := regsize(regsp)
  55   8          dsp.reg := regsp
  56   9          dsp.size := regsize(regsp)
  57  10          dspoff.reg := regspo
  58  11          dresult.base := regsp
  59            ELSE
  60  12          dtos.base := regsp
  61  13          dtos.size := regsize(regsp)
  62  14          dframe.base := regfp
  63  15          dframe.size := regsize(regfp)
  64  16          dstack.base := regsp
  65  17          dstack.size := regsize(regsp)
  66  18          dsp.reg := regsp
  67  19          dsp.size := regsize(regsp)
  68  20          dspoff.reg := regsp
  69  21          dresult.base := dspoff.reg
  70            FI
  71  22      END initconst
  72        
  73        END desc_const
