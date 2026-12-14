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
  ld r5,0 SHR 0
  ld r5,0 SHR 1
  ld r5,0 SHR 5
  ld r5,0 SHR 'A'
  ld r5,0 SHR K
  ld r5,0 SHR SIZEOF REC
  ld r5,0 SHR 33
  ld r5,0 SHR 16
  ld r5,0 SHR 32
  ld r5,1 SHR 0
  ld r5,1 SHR 1
  ld r5,1 SHR 5
  ld r5,1 SHR 'A'
  ld r5,1 SHR K
  ld r5,1 SHR SIZEOF REC
  ld r5,1 SHR 33
  ld r5,1 SHR 16
  ld r5,1 SHR 32
  ld r5,5 SHR 0
  ld r5,5 SHR 1
  ld r5,5 SHR 5
  ld r5,5 SHR 'A'
  ld r5,5 SHR K
  ld r5,5 SHR SIZEOF REC
  ld r5,5 SHR 33
  ld r5,5 SHR 16
  ld r5,5 SHR 32
  ld r5,-5 SHR 0
  ld r5,-5 SHR 1
  ld r5,-5 SHR 5
  ld r5,-5 SHR 'A'
  ld r5,-5 SHR K
  ld r5,-5 SHR SIZEOF REC
  ld r5,-5 SHR 33
  ld r5,-5 SHR 16
  ld r5,-5 SHR 32
  ld r5,%7F SHR 0
  ld r5,%7F SHR 1
  ld r5,%7F SHR 5
  ld r5,%7F SHR 'A'
  ld r5,%7F SHR K
  ld r5,%7F SHR SIZEOF REC
  ld r5,%7F SHR 33
  ld r5,%7F SHR 16
  ld r5,%7F SHR 32
  ld r5,%FF SHR 0
  ld r5,%FF SHR 1
  ld r5,%FF SHR 5
  ld r5,%FF SHR 'A'
  ld r5,%FF SHR K
  ld r5,%FF SHR SIZEOF REC
  ld r5,%FF SHR 33
  ld r5,%FF SHR 16
  ld r5,%FF SHR 32
  ld r5,%7FFF SHR 0
  ld r5,%7FFF SHR 1
  ld r5,%7FFF SHR 5
  ld r5,%7FFF SHR 'A'
  ld r5,%7FFF SHR K
  ld r5,%7FFF SHR SIZEOF REC
  ld r5,%7FFF SHR 33
  ld r5,%7FFF SHR 16
  ld r5,%7FFF SHR 32
  ld r5,%FFFF SHR 0
  ld r5,%FFFF SHR 1
  ld r5,%FFFF SHR 5
  ld r5,%FFFF SHR 'A'
  ld r5,%FFFF SHR K
  ld r5,%FFFF SHR SIZEOF REC
  ld r5,%FFFF SHR 33
  ld r5,%FFFF SHR 16
  ld r5,%FFFF SHR 32
  ld r5,%8000 SHR 0
  ld r5,%8000 SHR 1
  ld r5,%8000 SHR 5
  ld r5,%8000 SHR 'A'
  ld r5,%8000 SHR K
  ld r5,%8000 SHR SIZEOF REC
  ld r5,%8000 SHR 33
  ld r5,%8000 SHR 16
  ld r5,%8000 SHR 32
  ld r5,%12345678 SHR 0
  ld r5,%12345678 SHR 1
  ld r5,%12345678 SHR 5
  ld r5,%12345678 SHR 'A'
  ld r5,%12345678 SHR K
  ld r5,%12345678 SHR SIZEOF REC
  ld r5,%12345678 SHR 33
  ld r5,%12345678 SHR 16
  ld r5,%12345678 SHR 32
  ld r5,%FFFFFFFF SHR 0
  ld r5,%FFFFFFFF SHR 1
  ld r5,%FFFFFFFF SHR 5
  ld r5,%FFFFFFFF SHR 'A'
  ld r5,%FFFFFFFF SHR K
  ld r5,%FFFFFFFF SHR SIZEOF REC
  ld r5,%FFFFFFFF SHR 33
  ld r5,%FFFFFFFF SHR 16
  ld r5,%FFFFFFFF SHR 32
  ld r5,'A' SHR 0
  ld r5,'A' SHR 1
  ld r5,'A' SHR 5
  ld r5,'A' SHR 'A'
  ld r5,'A' SHR K
  ld r5,'A' SHR SIZEOF REC
  ld r5,'A' SHR 33
  ld r5,'A' SHR 16
  ld r5,'A' SHR 32
  ld r5,'AB' SHR 0
  ld r5,'AB' SHR 1
  ld r5,'AB' SHR 5
  ld r5,'AB' SHR 'A'
  ld r5,'AB' SHR K
  ld r5,'AB' SHR SIZEOF REC
  ld r5,'AB' SHR 33
  ld r5,'AB' SHR 16
  ld r5,'AB' SHR 32
  ld r5,K SHR 0
  ld r5,K SHR 1
  ld r5,K SHR 5
  ld r5,K SHR 'A'
  ld r5,K SHR K
  ld r5,K SHR SIZEOF REC
  ld r5,K SHR 33
  ld r5,K SHR 16
  ld r5,K SHR 32
  ld r5,KN SHR 0
  ld r5,KN SHR 1
  ld r5,KN SHR 5
  ld r5,KN SHR 'A'
  ld r5,KN SHR K
  ld r5,KN SHR SIZEOF REC
  ld r5,KN SHR 33
  ld r5,KN SHR 16
  ld r5,KN SHR 32
  ld r5,SIZEOF REC SHR 0
  ld r5,SIZEOF REC SHR 1
  ld r5,SIZEOF REC SHR 5
  ld r5,SIZEOF REC SHR 'A'
  ld r5,SIZEOF REC SHR K
  ld r5,SIZEOF REC SHR SIZEOF REC
  ld r5,SIZEOF REC SHR 33
  ld r5,SIZEOF REC SHR 16
  ld r5,SIZEOF REC SHR 32
  ld r5,back SHR 0
  ld r5,back SHR 1
  ld r5,back SHR 5
  ld r5,back SHR 'A'
  ld r5,back SHR K
  ld r5,back SHR SIZEOF REC
  ld r5,back SHR 33
  ld r5,back SHR 16
  ld r5,back SHR 32
  ld r5,fwd SHR 0
  ld r5,fwd SHR 1
  ld r5,fwd SHR 5
  ld r5,fwd SHR 'A'
  ld r5,fwd SHR K
  ld r5,fwd SHR SIZEOF REC
  ld r5,fwd SHR 33
  ld r5,fwd SHR 16
  ld r5,fwd SHR 32
  ld r5,xdat SHR 0
  ld r5,xdat SHR 1
  ld r5,xdat SHR 5
  ld r5,xdat SHR 'A'
  ld r5,xdat SHR K
  ld r5,xdat SHR SIZEOF REC
  ld r5,xdat SHR 33
  ld r5,xdat SHR 16
  ld r5,xdat SHR 32
  ld r5,other SHR 0
  ld r5,other SHR 1
  ld r5,other SHR 5
  ld r5,other SHR 'A'
  ld r5,other SHR K
  ld r5,other SHR SIZEOF REC
  ld r5,other SHR 33
  ld r5,other SHR 16
  ld r5,other SHR 32
  ld r5,33 SHR 0
  ld r5,33 SHR 1
  ld r5,33 SHR 5
  ld r5,33 SHR 'A'
  ld r5,33 SHR K
  ld r5,33 SHR SIZEOF REC
  ld r5,33 SHR 33
  ld r5,33 SHR 16
  ld r5,33 SHR 32
  ld r5,16 SHR 0
  ld r5,16 SHR 1
  ld r5,16 SHR 5
  ld r5,16 SHR 'A'
  ld r5,16 SHR K
  ld r5,16 SHR SIZEOF REC
  ld r5,16 SHR 33
  ld r5,16 SHR 16
  ld r5,16 SHR 32
  ld r5,32 SHR 0
  ld r5,32 SHR 1
  ld r5,32 SHR 5
  ld r5,32 SHR 'A'
  ld r5,32 SHR K
  ld r5,32 SHR SIZEOF REC
  ld r5,32 SHR 33
  ld r5,32 SHR 16
  ld r5,32 SHR 32
fwd:
  ret
END tproc
END t
