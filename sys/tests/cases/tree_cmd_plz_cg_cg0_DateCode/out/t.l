plzsys 0.00                              
   1        ! DateCode.p: /usr/bin/plzcg 0x038c..0x038c (PLZ/SYS), its data 0x0262..0x02ea. !
   2        
   3        datecode MODULE
   4        
   5        INTERNAL
   6          sccsid ARRAY [* BYTE] := '@[$]DateCode.p%T1.4 04/22/82 11:33:06 - 87wega3.2c.%00'
   7        
   8        GLOBAL
   9          version ARRAY [36 BYTE] := [%55 %38 %30 %30 %30 %20 %50 %4C %5A %20 %43 %6F %64 %65 %20 %47 %65 %6E %65 %72 %61 %74
  10              %6F %72 %20 %32 %2E %33 %0D 0 %38 %32 %30 %34 %32 ...]
  11          errname ARRAY [* BYTE] := '/usr/lib/plzcg.errs%00Copyright by 87wega3.2C. 1981'
  12        
  13        END datecode
