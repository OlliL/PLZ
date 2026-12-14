t MODULE
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
GLOBAL
tproc PROCEDURE
ENTRY
back:
  ld r5,0 MOD 0
  ld r5,0 MOD 1
  ld r5,0 MOD 5
  ld r5,0 MOD -5
  ld r5,0 MOD %7F
  ld r5,0 MOD %FF
  ld r5,0 MOD %7FFF
  ld r5,0 MOD %FFFF
  ld r5,0 MOD %8000
  ld r5,0 MOD %12345678
  ld r5,0 MOD %FFFFFFFF
  ld r5,0 MOD 'A'
  ld r5,0 MOD 'AB'
  ld r5,0 MOD K
  ld r5,0 MOD KN
  ld r5,0 MOD SIZEOF REC
  ld r5,0 MOD back
  ld r5,0 MOD fwd
  ld r5,0 MOD xdat
  ld r5,0 MOD other
  ld r5,0 MOD 33
  ld r5,0 MOD 16
  ld r5,0 MOD 32
  ld r5,1 MOD 0
  ld r5,1 MOD 1
  ld r5,1 MOD 5
  ld r5,1 MOD -5
  ld r5,1 MOD %7F
  ld r5,1 MOD %FF
  ld r5,1 MOD %7FFF
  ld r5,1 MOD %FFFF
  ld r5,1 MOD %8000
  ld r5,1 MOD %12345678
  ld r5,1 MOD %FFFFFFFF
  ld r5,1 MOD 'A'
  ld r5,1 MOD 'AB'
  ld r5,1 MOD K
  ld r5,1 MOD KN
  ld r5,1 MOD SIZEOF REC
  ld r5,1 MOD back
  ld r5,1 MOD fwd
  ld r5,1 MOD xdat
  ld r5,1 MOD other
  ld r5,1 MOD 33
  ld r5,1 MOD 16
  ld r5,1 MOD 32
  ld r5,5 MOD 0
  ld r5,5 MOD 1
  ld r5,5 MOD 5
  ld r5,5 MOD -5
  ld r5,5 MOD %7F
  ld r5,5 MOD %FF
  ld r5,5 MOD %7FFF
  ld r5,5 MOD %FFFF
  ld r5,5 MOD %8000
  ld r5,5 MOD %12345678
  ld r5,5 MOD %FFFFFFFF
  ld r5,5 MOD 'A'
  ld r5,5 MOD 'AB'
  ld r5,5 MOD K
  ld r5,5 MOD KN
  ld r5,5 MOD SIZEOF REC
  ld r5,5 MOD back
  ld r5,5 MOD fwd
  ld r5,5 MOD xdat
  ld r5,5 MOD other
  ld r5,5 MOD 33
  ld r5,5 MOD 16
  ld r5,5 MOD 32
  ld r5,-5 MOD 0
  ld r5,-5 MOD 1
  ld r5,-5 MOD 5
  ld r5,-5 MOD -5
  ld r5,-5 MOD %7F
  ld r5,-5 MOD %FF
  ld r5,-5 MOD %7FFF
  ld r5,-5 MOD %FFFF
  ld r5,-5 MOD %8000
  ld r5,-5 MOD %12345678
  ld r5,-5 MOD %FFFFFFFF
  ld r5,-5 MOD 'A'
  ld r5,-5 MOD 'AB'
  ld r5,-5 MOD K
  ld r5,-5 MOD KN
  ld r5,-5 MOD SIZEOF REC
  ld r5,-5 MOD back
  ld r5,-5 MOD fwd
  ld r5,-5 MOD xdat
  ld r5,-5 MOD other
  ld r5,-5 MOD 33
  ld r5,-5 MOD 16
  ld r5,-5 MOD 32
  ld r5,%7F MOD 0
  ld r5,%7F MOD 1
  ld r5,%7F MOD 5
  ld r5,%7F MOD -5
  ld r5,%7F MOD %7F
  ld r5,%7F MOD %FF
  ld r5,%7F MOD %7FFF
  ld r5,%7F MOD %FFFF
  ld r5,%7F MOD %8000
  ld r5,%7F MOD %12345678
  ld r5,%7F MOD %FFFFFFFF
  ld r5,%7F MOD 'A'
  ld r5,%7F MOD 'AB'
  ld r5,%7F MOD K
  ld r5,%7F MOD KN
  ld r5,%7F MOD SIZEOF REC
  ld r5,%7F MOD back
  ld r5,%7F MOD fwd
  ld r5,%7F MOD xdat
  ld r5,%7F MOD other
  ld r5,%7F MOD 33
  ld r5,%7F MOD 16
  ld r5,%7F MOD 32
  ld r5,%FF MOD 0
  ld r5,%FF MOD 1
  ld r5,%FF MOD 5
  ld r5,%FF MOD -5
  ld r5,%FF MOD %7F
  ld r5,%FF MOD %FF
  ld r5,%FF MOD %7FFF
  ld r5,%FF MOD %FFFF
  ld r5,%FF MOD %8000
  ld r5,%FF MOD %12345678
  ld r5,%FF MOD %FFFFFFFF
  ld r5,%FF MOD 'A'
  ld r5,%FF MOD 'AB'
  ld r5,%FF MOD K
  ld r5,%FF MOD KN
  ld r5,%FF MOD SIZEOF REC
  ld r5,%FF MOD back
  ld r5,%FF MOD fwd
  ld r5,%FF MOD xdat
  ld r5,%FF MOD other
  ld r5,%FF MOD 33
  ld r5,%FF MOD 16
  ld r5,%FF MOD 32
  ld r5,%7FFF MOD 0
  ld r5,%7FFF MOD 1
  ld r5,%7FFF MOD 5
  ld r5,%7FFF MOD -5
  ld r5,%7FFF MOD %7F
  ld r5,%7FFF MOD %FF
  ld r5,%7FFF MOD %7FFF
  ld r5,%7FFF MOD %FFFF
  ld r5,%7FFF MOD %8000
  ld r5,%7FFF MOD %12345678
  ld r5,%7FFF MOD %FFFFFFFF
  ld r5,%7FFF MOD 'A'
  ld r5,%7FFF MOD 'AB'
  ld r5,%7FFF MOD K
  ld r5,%7FFF MOD KN
  ld r5,%7FFF MOD SIZEOF REC
  ld r5,%7FFF MOD back
  ld r5,%7FFF MOD fwd
  ld r5,%7FFF MOD xdat
  ld r5,%7FFF MOD other
  ld r5,%7FFF MOD 33
  ld r5,%7FFF MOD 16
  ld r5,%7FFF MOD 32
  ld r5,%FFFF MOD 0
  ld r5,%FFFF MOD 1
  ld r5,%FFFF MOD 5
  ld r5,%FFFF MOD -5
  ld r5,%FFFF MOD %7F
  ld r5,%FFFF MOD %FF
  ld r5,%FFFF MOD %7FFF
  ld r5,%FFFF MOD %FFFF
  ld r5,%FFFF MOD %8000
  ld r5,%FFFF MOD %12345678
  ld r5,%FFFF MOD %FFFFFFFF
  ld r5,%FFFF MOD 'A'
  ld r5,%FFFF MOD 'AB'
  ld r5,%FFFF MOD K
  ld r5,%FFFF MOD KN
  ld r5,%FFFF MOD SIZEOF REC
  ld r5,%FFFF MOD back
  ld r5,%FFFF MOD fwd
  ld r5,%FFFF MOD xdat
  ld r5,%FFFF MOD other
  ld r5,%FFFF MOD 33
  ld r5,%FFFF MOD 16
  ld r5,%FFFF MOD 32
  ld r5,%8000 MOD 0
  ld r5,%8000 MOD 1
  ld r5,%8000 MOD 5
  ld r5,%8000 MOD -5
  ld r5,%8000 MOD %7F
  ld r5,%8000 MOD %FF
  ld r5,%8000 MOD %7FFF
  ld r5,%8000 MOD %FFFF
  ld r5,%8000 MOD %8000
  ld r5,%8000 MOD %12345678
  ld r5,%8000 MOD %FFFFFFFF
  ld r5,%8000 MOD 'A'
  ld r5,%8000 MOD 'AB'
  ld r5,%8000 MOD K
  ld r5,%8000 MOD KN
  ld r5,%8000 MOD SIZEOF REC
  ld r5,%8000 MOD back
  ld r5,%8000 MOD fwd
  ld r5,%8000 MOD xdat
  ld r5,%8000 MOD other
  ld r5,%8000 MOD 33
  ld r5,%8000 MOD 16
  ld r5,%8000 MOD 32
  ld r5,%12345678 MOD 0
  ld r5,%12345678 MOD 1
  ld r5,%12345678 MOD 5
  ld r5,%12345678 MOD -5
  ld r5,%12345678 MOD %7F
  ld r5,%12345678 MOD %FF
  ld r5,%12345678 MOD %7FFF
  ld r5,%12345678 MOD %FFFF
  ld r5,%12345678 MOD %8000
  ld r5,%12345678 MOD %12345678
  ld r5,%12345678 MOD %FFFFFFFF
  ld r5,%12345678 MOD 'A'
  ld r5,%12345678 MOD 'AB'
  ld r5,%12345678 MOD K
  ld r5,%12345678 MOD KN
  ld r5,%12345678 MOD SIZEOF REC
  ld r5,%12345678 MOD back
  ld r5,%12345678 MOD fwd
  ld r5,%12345678 MOD xdat
  ld r5,%12345678 MOD other
  ld r5,%12345678 MOD 33
  ld r5,%12345678 MOD 16
  ld r5,%12345678 MOD 32
  ld r5,%FFFFFFFF MOD 0
  ld r5,%FFFFFFFF MOD 1
  ld r5,%FFFFFFFF MOD 5
  ld r5,%FFFFFFFF MOD -5
  ld r5,%FFFFFFFF MOD %7F
  ld r5,%FFFFFFFF MOD %FF
  ld r5,%FFFFFFFF MOD %7FFF
  ld r5,%FFFFFFFF MOD %FFFF
  ld r5,%FFFFFFFF MOD %8000
  ld r5,%FFFFFFFF MOD %12345678
  ld r5,%FFFFFFFF MOD %FFFFFFFF
  ld r5,%FFFFFFFF MOD 'A'
  ld r5,%FFFFFFFF MOD 'AB'
  ld r5,%FFFFFFFF MOD K
  ld r5,%FFFFFFFF MOD KN
  ld r5,%FFFFFFFF MOD SIZEOF REC
  ld r5,%FFFFFFFF MOD back
  ld r5,%FFFFFFFF MOD fwd
  ld r5,%FFFFFFFF MOD xdat
  ld r5,%FFFFFFFF MOD other
  ld r5,%FFFFFFFF MOD 33
  ld r5,%FFFFFFFF MOD 16
  ld r5,%FFFFFFFF MOD 32
  ld r5,'A' MOD 0
  ld r5,'A' MOD 1
  ld r5,'A' MOD 5
  ld r5,'A' MOD -5
  ld r5,'A' MOD %7F
  ld r5,'A' MOD %FF
  ld r5,'A' MOD %7FFF
  ld r5,'A' MOD %FFFF
  ld r5,'A' MOD %8000
  ld r5,'A' MOD %12345678
  ld r5,'A' MOD %FFFFFFFF
  ld r5,'A' MOD 'A'
  ld r5,'A' MOD 'AB'
  ld r5,'A' MOD K
  ld r5,'A' MOD KN
  ld r5,'A' MOD SIZEOF REC
  ld r5,'A' MOD back
  ld r5,'A' MOD fwd
  ld r5,'A' MOD xdat
  ld r5,'A' MOD other
  ld r5,'A' MOD 33
  ld r5,'A' MOD 16
  ld r5,'A' MOD 32
  ld r5,'AB' MOD 0
  ld r5,'AB' MOD 1
  ld r5,'AB' MOD 5
  ld r5,'AB' MOD -5
  ld r5,'AB' MOD %7F
  ld r5,'AB' MOD %FF
  ld r5,'AB' MOD %7FFF
  ld r5,'AB' MOD %FFFF
  ld r5,'AB' MOD %8000
  ld r5,'AB' MOD %12345678
  ld r5,'AB' MOD %FFFFFFFF
  ld r5,'AB' MOD 'A'
  ld r5,'AB' MOD 'AB'
  ld r5,'AB' MOD K
  ld r5,'AB' MOD KN
  ld r5,'AB' MOD SIZEOF REC
  ld r5,'AB' MOD back
  ld r5,'AB' MOD fwd
  ld r5,'AB' MOD xdat
  ld r5,'AB' MOD other
  ld r5,'AB' MOD 33
  ld r5,'AB' MOD 16
  ld r5,'AB' MOD 32
  ld r5,K MOD 0
  ld r5,K MOD 1
  ld r5,K MOD 5
  ld r5,K MOD -5
  ld r5,K MOD %7F
  ld r5,K MOD %FF
  ld r5,K MOD %7FFF
  ld r5,K MOD %FFFF
  ld r5,K MOD %8000
  ld r5,K MOD %12345678
  ld r5,K MOD %FFFFFFFF
  ld r5,K MOD 'A'
  ld r5,K MOD 'AB'
  ld r5,K MOD K
  ld r5,K MOD KN
  ld r5,K MOD SIZEOF REC
  ld r5,K MOD back
  ld r5,K MOD fwd
  ld r5,K MOD xdat
  ld r5,K MOD other
  ld r5,K MOD 33
  ld r5,K MOD 16
  ld r5,K MOD 32
  ld r5,KN MOD 0
  ld r5,KN MOD 1
  ld r5,KN MOD 5
  ld r5,KN MOD -5
  ld r5,KN MOD %7F
  ld r5,KN MOD %FF
  ld r5,KN MOD %7FFF
  ld r5,KN MOD %FFFF
  ld r5,KN MOD %8000
  ld r5,KN MOD %12345678
  ld r5,KN MOD %FFFFFFFF
  ld r5,KN MOD 'A'
  ld r5,KN MOD 'AB'
  ld r5,KN MOD K
  ld r5,KN MOD KN
  ld r5,KN MOD SIZEOF REC
  ld r5,KN MOD back
  ld r5,KN MOD fwd
  ld r5,KN MOD xdat
  ld r5,KN MOD other
  ld r5,KN MOD 33
  ld r5,KN MOD 16
  ld r5,KN MOD 32
  ld r5,SIZEOF REC MOD 0
  ld r5,SIZEOF REC MOD 1
  ld r5,SIZEOF REC MOD 5
  ld r5,SIZEOF REC MOD -5
  ld r5,SIZEOF REC MOD %7F
  ld r5,SIZEOF REC MOD %FF
  ld r5,SIZEOF REC MOD %7FFF
  ld r5,SIZEOF REC MOD %FFFF
  ld r5,SIZEOF REC MOD %8000
  ld r5,SIZEOF REC MOD %12345678
  ld r5,SIZEOF REC MOD %FFFFFFFF
  ld r5,SIZEOF REC MOD 'A'
  ld r5,SIZEOF REC MOD 'AB'
  ld r5,SIZEOF REC MOD K
  ld r5,SIZEOF REC MOD KN
  ld r5,SIZEOF REC MOD SIZEOF REC
  ld r5,SIZEOF REC MOD back
  ld r5,SIZEOF REC MOD fwd
  ld r5,SIZEOF REC MOD xdat
  ld r5,SIZEOF REC MOD other
  ld r5,SIZEOF REC MOD 33
  ld r5,SIZEOF REC MOD 16
  ld r5,SIZEOF REC MOD 32
  ld r5,back MOD 0
  ld r5,back MOD 1
  ld r5,back MOD 5
  ld r5,back MOD -5
  ld r5,back MOD %7F
  ld r5,back MOD %FF
  ld r5,back MOD %7FFF
  ld r5,back MOD %FFFF
  ld r5,back MOD %8000
  ld r5,back MOD %12345678
  ld r5,back MOD %FFFFFFFF
  ld r5,back MOD 'A'
  ld r5,back MOD 'AB'
  ld r5,back MOD K
  ld r5,back MOD KN
  ld r5,back MOD SIZEOF REC
  ld r5,back MOD back
  ld r5,back MOD fwd
  ld r5,back MOD xdat
  ld r5,back MOD other
  ld r5,back MOD 33
  ld r5,back MOD 16
  ld r5,back MOD 32
  ld r5,fwd MOD 0
  ld r5,fwd MOD 1
  ld r5,fwd MOD 5
  ld r5,fwd MOD -5
  ld r5,fwd MOD %7F
  ld r5,fwd MOD %FF
  ld r5,fwd MOD %7FFF
  ld r5,fwd MOD %FFFF
  ld r5,fwd MOD %8000
  ld r5,fwd MOD %12345678
  ld r5,fwd MOD %FFFFFFFF
  ld r5,fwd MOD 'A'
  ld r5,fwd MOD 'AB'
  ld r5,fwd MOD K
  ld r5,fwd MOD KN
  ld r5,fwd MOD SIZEOF REC
  ld r5,fwd MOD back
  ld r5,fwd MOD fwd
  ld r5,fwd MOD xdat
  ld r5,fwd MOD other
  ld r5,fwd MOD 33
  ld r5,fwd MOD 16
  ld r5,fwd MOD 32
  ld r5,xdat MOD 0
  ld r5,xdat MOD 1
  ld r5,xdat MOD 5
  ld r5,xdat MOD -5
  ld r5,xdat MOD %7F
  ld r5,xdat MOD %FF
  ld r5,xdat MOD %7FFF
  ld r5,xdat MOD %FFFF
  ld r5,xdat MOD %8000
  ld r5,xdat MOD %12345678
  ld r5,xdat MOD %FFFFFFFF
  ld r5,xdat MOD 'A'
  ld r5,xdat MOD 'AB'
  ld r5,xdat MOD K
  ld r5,xdat MOD KN
  ld r5,xdat MOD SIZEOF REC
  ld r5,xdat MOD back
  ld r5,xdat MOD fwd
  ld r5,xdat MOD xdat
  ld r5,xdat MOD other
  ld r5,xdat MOD 33
  ld r5,xdat MOD 16
  ld r5,xdat MOD 32
  ld r5,other MOD 0
  ld r5,other MOD 1
  ld r5,other MOD 5
  ld r5,other MOD -5
  ld r5,other MOD %7F
  ld r5,other MOD %FF
  ld r5,other MOD %7FFF
  ld r5,other MOD %FFFF
  ld r5,other MOD %8000
  ld r5,other MOD %12345678
  ld r5,other MOD %FFFFFFFF
  ld r5,other MOD 'A'
  ld r5,other MOD 'AB'
  ld r5,other MOD K
  ld r5,other MOD KN
  ld r5,other MOD SIZEOF REC
  ld r5,other MOD back
  ld r5,other MOD fwd
  ld r5,other MOD xdat
  ld r5,other MOD other
  ld r5,other MOD 33
  ld r5,other MOD 16
  ld r5,other MOD 32
  ld r5,33 MOD 0
  ld r5,33 MOD 1
  ld r5,33 MOD 5
  ld r5,33 MOD -5
  ld r5,33 MOD %7F
  ld r5,33 MOD %FF
  ld r5,33 MOD %7FFF
  ld r5,33 MOD %FFFF
  ld r5,33 MOD %8000
  ld r5,33 MOD %12345678
  ld r5,33 MOD %FFFFFFFF
  ld r5,33 MOD 'A'
  ld r5,33 MOD 'AB'
  ld r5,33 MOD K
  ld r5,33 MOD KN
  ld r5,33 MOD SIZEOF REC
  ld r5,33 MOD back
  ld r5,33 MOD fwd
  ld r5,33 MOD xdat
  ld r5,33 MOD other
  ld r5,33 MOD 33
  ld r5,33 MOD 16
  ld r5,33 MOD 32
  ld r5,16 MOD 0
  ld r5,16 MOD 1
  ld r5,16 MOD 5
  ld r5,16 MOD -5
  ld r5,16 MOD %7F
  ld r5,16 MOD %FF
  ld r5,16 MOD %7FFF
  ld r5,16 MOD %FFFF
  ld r5,16 MOD %8000
  ld r5,16 MOD %12345678
  ld r5,16 MOD %FFFFFFFF
  ld r5,16 MOD 'A'
  ld r5,16 MOD 'AB'
  ld r5,16 MOD K
  ld r5,16 MOD KN
  ld r5,16 MOD SIZEOF REC
  ld r5,16 MOD back
  ld r5,16 MOD fwd
  ld r5,16 MOD xdat
  ld r5,16 MOD other
  ld r5,16 MOD 33
  ld r5,16 MOD 16
  ld r5,16 MOD 32
  ld r5,32 MOD 0
  ld r5,32 MOD 1
  ld r5,32 MOD 5
  ld r5,32 MOD -5
  ld r5,32 MOD %7F
  ld r5,32 MOD %FF
  ld r5,32 MOD %7FFF
  ld r5,32 MOD %FFFF
  ld r5,32 MOD %8000
  ld r5,32 MOD %12345678
  ld r5,32 MOD %FFFFFFFF
  ld r5,32 MOD 'A'
  ld r5,32 MOD 'AB'
  ld r5,32 MOD K
  ld r5,32 MOD KN
  ld r5,32 MOD SIZEOF REC
  ld r5,32 MOD back
  ld r5,32 MOD fwd
  ld r5,32 MOD xdat
  ld r5,32 MOD other
  ld r5,32 MOD 33
  ld r5,32 MOD 16
  ld r5,32 MOD 32
fwd:
  ret
END tproc
END t
