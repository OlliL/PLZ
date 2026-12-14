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
  ld r5,0 <> 0
  ld r5,0 <> 1
  ld r5,0 <> 5
  ld r5,0 <> -5
  ld r5,0 <> %7F
  ld r5,0 <> %FF
  ld r5,0 <> %7FFF
  ld r5,0 <> %FFFF
  ld r5,0 <> %8000
  ld r5,0 <> %12345678
  ld r5,0 <> %FFFFFFFF
  ld r5,0 <> 'A'
  ld r5,0 <> 'AB'
  ld r5,0 <> K
  ld r5,0 <> KN
  ld r5,0 <> SIZEOF REC
  ld r5,0 <> back
  ld r5,0 <> fwd
  ld r5,0 <> xdat
  ld r5,0 <> other
  ld r5,0 <> 33
  ld r5,0 <> 16
  ld r5,0 <> 32
  ld r5,1 <> 0
  ld r5,1 <> 1
  ld r5,1 <> 5
  ld r5,1 <> -5
  ld r5,1 <> %7F
  ld r5,1 <> %FF
  ld r5,1 <> %7FFF
  ld r5,1 <> %FFFF
  ld r5,1 <> %8000
  ld r5,1 <> %12345678
  ld r5,1 <> %FFFFFFFF
  ld r5,1 <> 'A'
  ld r5,1 <> 'AB'
  ld r5,1 <> K
  ld r5,1 <> KN
  ld r5,1 <> SIZEOF REC
  ld r5,1 <> back
  ld r5,1 <> fwd
  ld r5,1 <> xdat
  ld r5,1 <> other
  ld r5,1 <> 33
  ld r5,1 <> 16
  ld r5,1 <> 32
  ld r5,5 <> 0
  ld r5,5 <> 1
  ld r5,5 <> 5
  ld r5,5 <> -5
  ld r5,5 <> %7F
  ld r5,5 <> %FF
  ld r5,5 <> %7FFF
  ld r5,5 <> %FFFF
  ld r5,5 <> %8000
  ld r5,5 <> %12345678
  ld r5,5 <> %FFFFFFFF
  ld r5,5 <> 'A'
  ld r5,5 <> 'AB'
  ld r5,5 <> K
  ld r5,5 <> KN
  ld r5,5 <> SIZEOF REC
  ld r5,5 <> back
  ld r5,5 <> fwd
  ld r5,5 <> xdat
  ld r5,5 <> other
  ld r5,5 <> 33
  ld r5,5 <> 16
  ld r5,5 <> 32
  ld r5,-5 <> 0
  ld r5,-5 <> 1
  ld r5,-5 <> 5
  ld r5,-5 <> -5
  ld r5,-5 <> %7F
  ld r5,-5 <> %FF
  ld r5,-5 <> %7FFF
  ld r5,-5 <> %FFFF
  ld r5,-5 <> %8000
  ld r5,-5 <> %12345678
  ld r5,-5 <> %FFFFFFFF
  ld r5,-5 <> 'A'
  ld r5,-5 <> 'AB'
  ld r5,-5 <> K
  ld r5,-5 <> KN
  ld r5,-5 <> SIZEOF REC
  ld r5,-5 <> back
  ld r5,-5 <> fwd
  ld r5,-5 <> xdat
  ld r5,-5 <> other
  ld r5,-5 <> 33
  ld r5,-5 <> 16
  ld r5,-5 <> 32
  ld r5,%7F <> 0
  ld r5,%7F <> 1
  ld r5,%7F <> 5
  ld r5,%7F <> -5
  ld r5,%7F <> %7F
  ld r5,%7F <> %FF
  ld r5,%7F <> %7FFF
  ld r5,%7F <> %FFFF
  ld r5,%7F <> %8000
  ld r5,%7F <> %12345678
  ld r5,%7F <> %FFFFFFFF
  ld r5,%7F <> 'A'
  ld r5,%7F <> 'AB'
  ld r5,%7F <> K
  ld r5,%7F <> KN
  ld r5,%7F <> SIZEOF REC
  ld r5,%7F <> back
  ld r5,%7F <> fwd
  ld r5,%7F <> xdat
  ld r5,%7F <> other
  ld r5,%7F <> 33
  ld r5,%7F <> 16
  ld r5,%7F <> 32
  ld r5,%FF <> 0
  ld r5,%FF <> 1
  ld r5,%FF <> 5
  ld r5,%FF <> -5
  ld r5,%FF <> %7F
  ld r5,%FF <> %FF
  ld r5,%FF <> %7FFF
  ld r5,%FF <> %FFFF
  ld r5,%FF <> %8000
  ld r5,%FF <> %12345678
  ld r5,%FF <> %FFFFFFFF
  ld r5,%FF <> 'A'
  ld r5,%FF <> 'AB'
  ld r5,%FF <> K
  ld r5,%FF <> KN
  ld r5,%FF <> SIZEOF REC
  ld r5,%FF <> back
  ld r5,%FF <> fwd
  ld r5,%FF <> xdat
  ld r5,%FF <> other
  ld r5,%FF <> 33
  ld r5,%FF <> 16
  ld r5,%FF <> 32
  ld r5,%7FFF <> 0
  ld r5,%7FFF <> 1
  ld r5,%7FFF <> 5
  ld r5,%7FFF <> -5
  ld r5,%7FFF <> %7F
  ld r5,%7FFF <> %FF
  ld r5,%7FFF <> %7FFF
  ld r5,%7FFF <> %FFFF
  ld r5,%7FFF <> %8000
  ld r5,%7FFF <> %12345678
  ld r5,%7FFF <> %FFFFFFFF
  ld r5,%7FFF <> 'A'
  ld r5,%7FFF <> 'AB'
  ld r5,%7FFF <> K
  ld r5,%7FFF <> KN
  ld r5,%7FFF <> SIZEOF REC
  ld r5,%7FFF <> back
  ld r5,%7FFF <> fwd
  ld r5,%7FFF <> xdat
  ld r5,%7FFF <> other
  ld r5,%7FFF <> 33
  ld r5,%7FFF <> 16
  ld r5,%7FFF <> 32
  ld r5,%FFFF <> 0
  ld r5,%FFFF <> 1
  ld r5,%FFFF <> 5
  ld r5,%FFFF <> -5
  ld r5,%FFFF <> %7F
  ld r5,%FFFF <> %FF
  ld r5,%FFFF <> %7FFF
  ld r5,%FFFF <> %FFFF
  ld r5,%FFFF <> %8000
  ld r5,%FFFF <> %12345678
  ld r5,%FFFF <> %FFFFFFFF
  ld r5,%FFFF <> 'A'
  ld r5,%FFFF <> 'AB'
  ld r5,%FFFF <> K
  ld r5,%FFFF <> KN
  ld r5,%FFFF <> SIZEOF REC
  ld r5,%FFFF <> back
  ld r5,%FFFF <> fwd
  ld r5,%FFFF <> xdat
  ld r5,%FFFF <> other
  ld r5,%FFFF <> 33
  ld r5,%FFFF <> 16
  ld r5,%FFFF <> 32
  ld r5,%8000 <> 0
  ld r5,%8000 <> 1
  ld r5,%8000 <> 5
  ld r5,%8000 <> -5
  ld r5,%8000 <> %7F
  ld r5,%8000 <> %FF
  ld r5,%8000 <> %7FFF
  ld r5,%8000 <> %FFFF
  ld r5,%8000 <> %8000
  ld r5,%8000 <> %12345678
  ld r5,%8000 <> %FFFFFFFF
  ld r5,%8000 <> 'A'
  ld r5,%8000 <> 'AB'
  ld r5,%8000 <> K
  ld r5,%8000 <> KN
  ld r5,%8000 <> SIZEOF REC
  ld r5,%8000 <> back
  ld r5,%8000 <> fwd
  ld r5,%8000 <> xdat
  ld r5,%8000 <> other
  ld r5,%8000 <> 33
  ld r5,%8000 <> 16
  ld r5,%8000 <> 32
  ld r5,%12345678 <> 0
  ld r5,%12345678 <> 1
  ld r5,%12345678 <> 5
  ld r5,%12345678 <> -5
  ld r5,%12345678 <> %7F
  ld r5,%12345678 <> %FF
  ld r5,%12345678 <> %7FFF
  ld r5,%12345678 <> %FFFF
  ld r5,%12345678 <> %8000
  ld r5,%12345678 <> %12345678
  ld r5,%12345678 <> %FFFFFFFF
  ld r5,%12345678 <> 'A'
  ld r5,%12345678 <> 'AB'
  ld r5,%12345678 <> K
  ld r5,%12345678 <> KN
  ld r5,%12345678 <> SIZEOF REC
  ld r5,%12345678 <> back
  ld r5,%12345678 <> fwd
  ld r5,%12345678 <> xdat
  ld r5,%12345678 <> other
  ld r5,%12345678 <> 33
  ld r5,%12345678 <> 16
  ld r5,%12345678 <> 32
  ld r5,%FFFFFFFF <> 0
  ld r5,%FFFFFFFF <> 1
  ld r5,%FFFFFFFF <> 5
  ld r5,%FFFFFFFF <> -5
  ld r5,%FFFFFFFF <> %7F
  ld r5,%FFFFFFFF <> %FF
  ld r5,%FFFFFFFF <> %7FFF
  ld r5,%FFFFFFFF <> %FFFF
  ld r5,%FFFFFFFF <> %8000
  ld r5,%FFFFFFFF <> %12345678
  ld r5,%FFFFFFFF <> %FFFFFFFF
  ld r5,%FFFFFFFF <> 'A'
  ld r5,%FFFFFFFF <> 'AB'
  ld r5,%FFFFFFFF <> K
  ld r5,%FFFFFFFF <> KN
  ld r5,%FFFFFFFF <> SIZEOF REC
  ld r5,%FFFFFFFF <> back
  ld r5,%FFFFFFFF <> fwd
  ld r5,%FFFFFFFF <> xdat
  ld r5,%FFFFFFFF <> other
  ld r5,%FFFFFFFF <> 33
  ld r5,%FFFFFFFF <> 16
  ld r5,%FFFFFFFF <> 32
  ld r5,'A' <> 0
  ld r5,'A' <> 1
  ld r5,'A' <> 5
  ld r5,'A' <> -5
  ld r5,'A' <> %7F
  ld r5,'A' <> %FF
  ld r5,'A' <> %7FFF
  ld r5,'A' <> %FFFF
  ld r5,'A' <> %8000
  ld r5,'A' <> %12345678
  ld r5,'A' <> %FFFFFFFF
  ld r5,'A' <> 'A'
  ld r5,'A' <> 'AB'
  ld r5,'A' <> K
  ld r5,'A' <> KN
  ld r5,'A' <> SIZEOF REC
  ld r5,'A' <> back
  ld r5,'A' <> fwd
  ld r5,'A' <> xdat
  ld r5,'A' <> other
  ld r5,'A' <> 33
  ld r5,'A' <> 16
  ld r5,'A' <> 32
  ld r5,'AB' <> 0
  ld r5,'AB' <> 1
  ld r5,'AB' <> 5
  ld r5,'AB' <> -5
  ld r5,'AB' <> %7F
  ld r5,'AB' <> %FF
  ld r5,'AB' <> %7FFF
  ld r5,'AB' <> %FFFF
  ld r5,'AB' <> %8000
  ld r5,'AB' <> %12345678
  ld r5,'AB' <> %FFFFFFFF
  ld r5,'AB' <> 'A'
  ld r5,'AB' <> 'AB'
  ld r5,'AB' <> K
  ld r5,'AB' <> KN
  ld r5,'AB' <> SIZEOF REC
  ld r5,'AB' <> back
  ld r5,'AB' <> fwd
  ld r5,'AB' <> xdat
  ld r5,'AB' <> other
  ld r5,'AB' <> 33
  ld r5,'AB' <> 16
  ld r5,'AB' <> 32
  ld r5,K <> 0
  ld r5,K <> 1
  ld r5,K <> 5
  ld r5,K <> -5
  ld r5,K <> %7F
  ld r5,K <> %FF
  ld r5,K <> %7FFF
  ld r5,K <> %FFFF
  ld r5,K <> %8000
  ld r5,K <> %12345678
  ld r5,K <> %FFFFFFFF
  ld r5,K <> 'A'
  ld r5,K <> 'AB'
  ld r5,K <> K
  ld r5,K <> KN
  ld r5,K <> SIZEOF REC
  ld r5,K <> back
  ld r5,K <> fwd
  ld r5,K <> xdat
  ld r5,K <> other
  ld r5,K <> 33
  ld r5,K <> 16
  ld r5,K <> 32
  ld r5,KN <> 0
  ld r5,KN <> 1
  ld r5,KN <> 5
  ld r5,KN <> -5
  ld r5,KN <> %7F
  ld r5,KN <> %FF
  ld r5,KN <> %7FFF
  ld r5,KN <> %FFFF
  ld r5,KN <> %8000
  ld r5,KN <> %12345678
  ld r5,KN <> %FFFFFFFF
  ld r5,KN <> 'A'
  ld r5,KN <> 'AB'
  ld r5,KN <> K
  ld r5,KN <> KN
  ld r5,KN <> SIZEOF REC
  ld r5,KN <> back
  ld r5,KN <> fwd
  ld r5,KN <> xdat
  ld r5,KN <> other
  ld r5,KN <> 33
  ld r5,KN <> 16
  ld r5,KN <> 32
  ld r5,SIZEOF REC <> 0
  ld r5,SIZEOF REC <> 1
  ld r5,SIZEOF REC <> 5
  ld r5,SIZEOF REC <> -5
  ld r5,SIZEOF REC <> %7F
  ld r5,SIZEOF REC <> %FF
  ld r5,SIZEOF REC <> %7FFF
  ld r5,SIZEOF REC <> %FFFF
  ld r5,SIZEOF REC <> %8000
  ld r5,SIZEOF REC <> %12345678
  ld r5,SIZEOF REC <> %FFFFFFFF
  ld r5,SIZEOF REC <> 'A'
  ld r5,SIZEOF REC <> 'AB'
  ld r5,SIZEOF REC <> K
  ld r5,SIZEOF REC <> KN
  ld r5,SIZEOF REC <> SIZEOF REC
  ld r5,SIZEOF REC <> back
  ld r5,SIZEOF REC <> fwd
  ld r5,SIZEOF REC <> xdat
  ld r5,SIZEOF REC <> other
  ld r5,SIZEOF REC <> 33
  ld r5,SIZEOF REC <> 16
  ld r5,SIZEOF REC <> 32
  ld r5,back <> 0
  ld r5,back <> 1
  ld r5,back <> 5
  ld r5,back <> -5
  ld r5,back <> %7F
  ld r5,back <> %FF
  ld r5,back <> %7FFF
  ld r5,back <> %FFFF
  ld r5,back <> %8000
  ld r5,back <> %12345678
  ld r5,back <> %FFFFFFFF
  ld r5,back <> 'A'
  ld r5,back <> 'AB'
  ld r5,back <> K
  ld r5,back <> KN
  ld r5,back <> SIZEOF REC
  ld r5,back <> back
  ld r5,back <> fwd
  ld r5,back <> xdat
  ld r5,back <> other
  ld r5,back <> 33
  ld r5,back <> 16
  ld r5,back <> 32
  ld r5,fwd <> 0
  ld r5,fwd <> 1
  ld r5,fwd <> 5
  ld r5,fwd <> -5
  ld r5,fwd <> %7F
  ld r5,fwd <> %FF
  ld r5,fwd <> %7FFF
  ld r5,fwd <> %FFFF
  ld r5,fwd <> %8000
  ld r5,fwd <> %12345678
  ld r5,fwd <> %FFFFFFFF
  ld r5,fwd <> 'A'
  ld r5,fwd <> 'AB'
  ld r5,fwd <> K
  ld r5,fwd <> KN
  ld r5,fwd <> SIZEOF REC
  ld r5,fwd <> back
  ld r5,fwd <> fwd
  ld r5,fwd <> xdat
  ld r5,fwd <> other
  ld r5,fwd <> 33
  ld r5,fwd <> 16
  ld r5,fwd <> 32
  ld r5,xdat <> 0
  ld r5,xdat <> 1
  ld r5,xdat <> 5
  ld r5,xdat <> -5
  ld r5,xdat <> %7F
  ld r5,xdat <> %FF
  ld r5,xdat <> %7FFF
  ld r5,xdat <> %FFFF
  ld r5,xdat <> %8000
  ld r5,xdat <> %12345678
  ld r5,xdat <> %FFFFFFFF
  ld r5,xdat <> 'A'
  ld r5,xdat <> 'AB'
  ld r5,xdat <> K
  ld r5,xdat <> KN
  ld r5,xdat <> SIZEOF REC
  ld r5,xdat <> back
  ld r5,xdat <> fwd
  ld r5,xdat <> xdat
  ld r5,xdat <> other
  ld r5,xdat <> 33
  ld r5,xdat <> 16
  ld r5,xdat <> 32
  ld r5,other <> 0
  ld r5,other <> 1
  ld r5,other <> 5
  ld r5,other <> -5
  ld r5,other <> %7F
  ld r5,other <> %FF
  ld r5,other <> %7FFF
  ld r5,other <> %FFFF
  ld r5,other <> %8000
  ld r5,other <> %12345678
  ld r5,other <> %FFFFFFFF
  ld r5,other <> 'A'
  ld r5,other <> 'AB'
  ld r5,other <> K
  ld r5,other <> KN
  ld r5,other <> SIZEOF REC
  ld r5,other <> back
  ld r5,other <> fwd
  ld r5,other <> xdat
  ld r5,other <> other
  ld r5,other <> 33
  ld r5,other <> 16
  ld r5,other <> 32
  ld r5,33 <> 0
  ld r5,33 <> 1
  ld r5,33 <> 5
  ld r5,33 <> -5
  ld r5,33 <> %7F
  ld r5,33 <> %FF
  ld r5,33 <> %7FFF
  ld r5,33 <> %FFFF
  ld r5,33 <> %8000
  ld r5,33 <> %12345678
  ld r5,33 <> %FFFFFFFF
  ld r5,33 <> 'A'
  ld r5,33 <> 'AB'
  ld r5,33 <> K
  ld r5,33 <> KN
  ld r5,33 <> SIZEOF REC
  ld r5,33 <> back
  ld r5,33 <> fwd
  ld r5,33 <> xdat
  ld r5,33 <> other
  ld r5,33 <> 33
  ld r5,33 <> 16
  ld r5,33 <> 32
  ld r5,16 <> 0
  ld r5,16 <> 1
  ld r5,16 <> 5
  ld r5,16 <> -5
  ld r5,16 <> %7F
  ld r5,16 <> %FF
  ld r5,16 <> %7FFF
  ld r5,16 <> %FFFF
  ld r5,16 <> %8000
  ld r5,16 <> %12345678
  ld r5,16 <> %FFFFFFFF
  ld r5,16 <> 'A'
  ld r5,16 <> 'AB'
  ld r5,16 <> K
  ld r5,16 <> KN
  ld r5,16 <> SIZEOF REC
  ld r5,16 <> back
  ld r5,16 <> fwd
  ld r5,16 <> xdat
  ld r5,16 <> other
  ld r5,16 <> 33
  ld r5,16 <> 16
  ld r5,16 <> 32
  ld r5,32 <> 0
  ld r5,32 <> 1
  ld r5,32 <> 5
  ld r5,32 <> -5
  ld r5,32 <> %7F
  ld r5,32 <> %FF
  ld r5,32 <> %7FFF
  ld r5,32 <> %FFFF
  ld r5,32 <> %8000
  ld r5,32 <> %12345678
  ld r5,32 <> %FFFFFFFF
  ld r5,32 <> 'A'
  ld r5,32 <> 'AB'
  ld r5,32 <> K
  ld r5,32 <> KN
  ld r5,32 <> SIZEOF REC
  ld r5,32 <> back
  ld r5,32 <> fwd
  ld r5,32 <> xdat
  ld r5,32 <> other
  ld r5,32 <> 33
  ld r5,32 <> 16
  ld r5,32 <> 32
fwd:
  ret
END tproc
END t
