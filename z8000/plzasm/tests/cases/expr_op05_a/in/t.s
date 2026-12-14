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
  ld r5,0 SHL 0
  ld r5,0 SHL 1
  ld r5,0 SHL 5
  ld r5,0 SHL 'A'
  ld r5,0 SHL K
  ld r5,0 SHL SIZEOF REC
  ld r5,0 SHL 33
  ld r5,0 SHL 16
  ld r5,0 SHL 32
  ld r5,1 SHL 0
  ld r5,1 SHL 1
  ld r5,1 SHL 5
  ld r5,1 SHL 'A'
  ld r5,1 SHL K
  ld r5,1 SHL SIZEOF REC
  ld r5,1 SHL 33
  ld r5,1 SHL 16
  ld r5,1 SHL 32
  ld r5,5 SHL 0
  ld r5,5 SHL 1
  ld r5,5 SHL 5
  ld r5,5 SHL 'A'
  ld r5,5 SHL K
  ld r5,5 SHL SIZEOF REC
  ld r5,5 SHL 33
  ld r5,5 SHL 16
  ld r5,5 SHL 32
  ld r5,-5 SHL 0
  ld r5,-5 SHL 1
  ld r5,-5 SHL 5
  ld r5,-5 SHL 'A'
  ld r5,-5 SHL K
  ld r5,-5 SHL SIZEOF REC
  ld r5,-5 SHL 33
  ld r5,-5 SHL 16
  ld r5,-5 SHL 32
  ld r5,%7F SHL 0
  ld r5,%7F SHL 1
  ld r5,%7F SHL 5
  ld r5,%7F SHL 'A'
  ld r5,%7F SHL K
  ld r5,%7F SHL SIZEOF REC
  ld r5,%7F SHL 33
  ld r5,%7F SHL 16
  ld r5,%7F SHL 32
  ld r5,%FF SHL 0
  ld r5,%FF SHL 1
  ld r5,%FF SHL 5
  ld r5,%FF SHL 'A'
  ld r5,%FF SHL K
  ld r5,%FF SHL SIZEOF REC
  ld r5,%FF SHL 33
  ld r5,%FF SHL 16
  ld r5,%FF SHL 32
  ld r5,%7FFF SHL 0
  ld r5,%7FFF SHL 1
  ld r5,%7FFF SHL 5
  ld r5,%7FFF SHL 'A'
  ld r5,%7FFF SHL K
  ld r5,%7FFF SHL SIZEOF REC
  ld r5,%7FFF SHL 33
  ld r5,%7FFF SHL 16
  ld r5,%7FFF SHL 32
  ld r5,%FFFF SHL 0
  ld r5,%FFFF SHL 1
  ld r5,%FFFF SHL 5
  ld r5,%FFFF SHL 'A'
  ld r5,%FFFF SHL K
  ld r5,%FFFF SHL SIZEOF REC
  ld r5,%FFFF SHL 33
  ld r5,%FFFF SHL 16
  ld r5,%FFFF SHL 32
  ld r5,%8000 SHL 0
  ld r5,%8000 SHL 1
  ld r5,%8000 SHL 5
  ld r5,%8000 SHL 'A'
  ld r5,%8000 SHL K
  ld r5,%8000 SHL SIZEOF REC
  ld r5,%8000 SHL 33
  ld r5,%8000 SHL 16
  ld r5,%8000 SHL 32
  ld r5,%12345678 SHL 0
  ld r5,%12345678 SHL 1
  ld r5,%12345678 SHL 5
  ld r5,%12345678 SHL 'A'
  ld r5,%12345678 SHL K
  ld r5,%12345678 SHL SIZEOF REC
  ld r5,%12345678 SHL 33
  ld r5,%12345678 SHL 16
  ld r5,%12345678 SHL 32
  ld r5,%FFFFFFFF SHL 0
  ld r5,%FFFFFFFF SHL 1
  ld r5,%FFFFFFFF SHL 5
  ld r5,%FFFFFFFF SHL 'A'
  ld r5,%FFFFFFFF SHL K
  ld r5,%FFFFFFFF SHL SIZEOF REC
  ld r5,%FFFFFFFF SHL 33
  ld r5,%FFFFFFFF SHL 16
  ld r5,%FFFFFFFF SHL 32
  ld r5,'A' SHL 0
  ld r5,'A' SHL 1
  ld r5,'A' SHL 5
  ld r5,'A' SHL 'A'
  ld r5,'A' SHL K
  ld r5,'A' SHL SIZEOF REC
  ld r5,'A' SHL 33
  ld r5,'A' SHL 16
  ld r5,'A' SHL 32
  ld r5,'AB' SHL 0
  ld r5,'AB' SHL 1
  ld r5,'AB' SHL 5
  ld r5,'AB' SHL 'A'
  ld r5,'AB' SHL K
  ld r5,'AB' SHL SIZEOF REC
  ld r5,'AB' SHL 33
  ld r5,'AB' SHL 16
  ld r5,'AB' SHL 32
  ld r5,K SHL 0
  ld r5,K SHL 1
  ld r5,K SHL 5
  ld r5,K SHL 'A'
  ld r5,K SHL K
  ld r5,K SHL SIZEOF REC
  ld r5,K SHL 33
  ld r5,K SHL 16
  ld r5,K SHL 32
  ld r5,KN SHL 0
  ld r5,KN SHL 1
  ld r5,KN SHL 5
  ld r5,KN SHL 'A'
  ld r5,KN SHL K
  ld r5,KN SHL SIZEOF REC
  ld r5,KN SHL 33
  ld r5,KN SHL 16
  ld r5,KN SHL 32
  ld r5,SIZEOF REC SHL 0
  ld r5,SIZEOF REC SHL 1
  ld r5,SIZEOF REC SHL 5
  ld r5,SIZEOF REC SHL 'A'
  ld r5,SIZEOF REC SHL K
  ld r5,SIZEOF REC SHL SIZEOF REC
  ld r5,SIZEOF REC SHL 33
  ld r5,SIZEOF REC SHL 16
  ld r5,SIZEOF REC SHL 32
  ld r5,back SHL 0
  ld r5,back SHL 1
  ld r5,back SHL 5
  ld r5,back SHL 'A'
  ld r5,back SHL K
  ld r5,back SHL SIZEOF REC
  ld r5,back SHL 33
  ld r5,back SHL 16
  ld r5,back SHL 32
  ld r5,fwd SHL 0
  ld r5,fwd SHL 1
  ld r5,fwd SHL 5
  ld r5,fwd SHL 'A'
  ld r5,fwd SHL K
  ld r5,fwd SHL SIZEOF REC
  ld r5,fwd SHL 33
  ld r5,fwd SHL 16
  ld r5,fwd SHL 32
  ld r5,xdat SHL 0
  ld r5,xdat SHL 1
  ld r5,xdat SHL 5
  ld r5,xdat SHL 'A'
  ld r5,xdat SHL K
  ld r5,xdat SHL SIZEOF REC
  ld r5,xdat SHL 33
  ld r5,xdat SHL 16
  ld r5,xdat SHL 32
  ld r5,other SHL 0
  ld r5,other SHL 1
  ld r5,other SHL 5
  ld r5,other SHL 'A'
  ld r5,other SHL K
  ld r5,other SHL SIZEOF REC
  ld r5,other SHL 33
  ld r5,other SHL 16
  ld r5,other SHL 32
  ld r5,33 SHL 0
  ld r5,33 SHL 1
  ld r5,33 SHL 5
  ld r5,33 SHL 'A'
  ld r5,33 SHL K
  ld r5,33 SHL SIZEOF REC
  ld r5,33 SHL 33
  ld r5,33 SHL 16
  ld r5,33 SHL 32
  ld r5,16 SHL 0
  ld r5,16 SHL 1
  ld r5,16 SHL 5
  ld r5,16 SHL 'A'
  ld r5,16 SHL K
  ld r5,16 SHL SIZEOF REC
  ld r5,16 SHL 33
  ld r5,16 SHL 16
  ld r5,16 SHL 32
  ld r5,32 SHL 0
  ld r5,32 SHL 1
  ld r5,32 SHL 5
  ld r5,32 SHL 'A'
  ld r5,32 SHL K
  ld r5,32 SHL SIZEOF REC
  ld r5,32 SHL 33
  ld r5,32 SHL 16
  ld r5,32 SHL 32
fwd:
  ret
END tproc
END t
