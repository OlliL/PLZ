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
  ld r5,0 LXOR 0
  ld r5,0 LXOR 1
  ld r5,0 LXOR 5
  ld r5,0 LXOR -5
  ld r5,0 LXOR %7F
  ld r5,0 LXOR %FF
  ld r5,0 LXOR %7FFF
  ld r5,0 LXOR %FFFF
  ld r5,0 LXOR %8000
  ld r5,0 LXOR %12345678
  ld r5,0 LXOR %FFFFFFFF
  ld r5,0 LXOR 'A'
  ld r5,0 LXOR 'AB'
  ld r5,0 LXOR K
  ld r5,0 LXOR KN
  ld r5,0 LXOR SIZEOF REC
  ld r5,0 LXOR back
  ld r5,0 LXOR fwd
  ld r5,0 LXOR xdat
  ld r5,0 LXOR other
  ld r5,0 LXOR 33
  ld r5,0 LXOR 16
  ld r5,0 LXOR 32
  ld r5,1 LXOR 0
  ld r5,1 LXOR 1
  ld r5,1 LXOR 5
  ld r5,1 LXOR -5
  ld r5,1 LXOR %7F
  ld r5,1 LXOR %FF
  ld r5,1 LXOR %7FFF
  ld r5,1 LXOR %FFFF
  ld r5,1 LXOR %8000
  ld r5,1 LXOR %12345678
  ld r5,1 LXOR %FFFFFFFF
  ld r5,1 LXOR 'A'
  ld r5,1 LXOR 'AB'
  ld r5,1 LXOR K
  ld r5,1 LXOR KN
  ld r5,1 LXOR SIZEOF REC
  ld r5,1 LXOR back
  ld r5,1 LXOR fwd
  ld r5,1 LXOR xdat
  ld r5,1 LXOR other
  ld r5,1 LXOR 33
  ld r5,1 LXOR 16
  ld r5,1 LXOR 32
  ld r5,5 LXOR 0
  ld r5,5 LXOR 1
  ld r5,5 LXOR 5
  ld r5,5 LXOR -5
  ld r5,5 LXOR %7F
  ld r5,5 LXOR %FF
  ld r5,5 LXOR %7FFF
  ld r5,5 LXOR %FFFF
  ld r5,5 LXOR %8000
  ld r5,5 LXOR %12345678
  ld r5,5 LXOR %FFFFFFFF
  ld r5,5 LXOR 'A'
  ld r5,5 LXOR 'AB'
  ld r5,5 LXOR K
  ld r5,5 LXOR KN
  ld r5,5 LXOR SIZEOF REC
  ld r5,5 LXOR back
  ld r5,5 LXOR fwd
  ld r5,5 LXOR xdat
  ld r5,5 LXOR other
  ld r5,5 LXOR 33
  ld r5,5 LXOR 16
  ld r5,5 LXOR 32
  ld r5,-5 LXOR 0
  ld r5,-5 LXOR 1
  ld r5,-5 LXOR 5
  ld r5,-5 LXOR -5
  ld r5,-5 LXOR %7F
  ld r5,-5 LXOR %FF
  ld r5,-5 LXOR %7FFF
  ld r5,-5 LXOR %FFFF
  ld r5,-5 LXOR %8000
  ld r5,-5 LXOR %12345678
  ld r5,-5 LXOR %FFFFFFFF
  ld r5,-5 LXOR 'A'
  ld r5,-5 LXOR 'AB'
  ld r5,-5 LXOR K
  ld r5,-5 LXOR KN
  ld r5,-5 LXOR SIZEOF REC
  ld r5,-5 LXOR back
  ld r5,-5 LXOR fwd
  ld r5,-5 LXOR xdat
  ld r5,-5 LXOR other
  ld r5,-5 LXOR 33
  ld r5,-5 LXOR 16
  ld r5,-5 LXOR 32
  ld r5,%7F LXOR 0
  ld r5,%7F LXOR 1
  ld r5,%7F LXOR 5
  ld r5,%7F LXOR -5
  ld r5,%7F LXOR %7F
  ld r5,%7F LXOR %FF
  ld r5,%7F LXOR %7FFF
  ld r5,%7F LXOR %FFFF
  ld r5,%7F LXOR %8000
  ld r5,%7F LXOR %12345678
  ld r5,%7F LXOR %FFFFFFFF
  ld r5,%7F LXOR 'A'
  ld r5,%7F LXOR 'AB'
  ld r5,%7F LXOR K
  ld r5,%7F LXOR KN
  ld r5,%7F LXOR SIZEOF REC
  ld r5,%7F LXOR back
  ld r5,%7F LXOR fwd
  ld r5,%7F LXOR xdat
  ld r5,%7F LXOR other
  ld r5,%7F LXOR 33
  ld r5,%7F LXOR 16
  ld r5,%7F LXOR 32
  ld r5,%FF LXOR 0
  ld r5,%FF LXOR 1
  ld r5,%FF LXOR 5
  ld r5,%FF LXOR -5
  ld r5,%FF LXOR %7F
  ld r5,%FF LXOR %FF
  ld r5,%FF LXOR %7FFF
  ld r5,%FF LXOR %FFFF
  ld r5,%FF LXOR %8000
  ld r5,%FF LXOR %12345678
  ld r5,%FF LXOR %FFFFFFFF
  ld r5,%FF LXOR 'A'
  ld r5,%FF LXOR 'AB'
  ld r5,%FF LXOR K
  ld r5,%FF LXOR KN
  ld r5,%FF LXOR SIZEOF REC
  ld r5,%FF LXOR back
  ld r5,%FF LXOR fwd
  ld r5,%FF LXOR xdat
  ld r5,%FF LXOR other
  ld r5,%FF LXOR 33
  ld r5,%FF LXOR 16
  ld r5,%FF LXOR 32
  ld r5,%7FFF LXOR 0
  ld r5,%7FFF LXOR 1
  ld r5,%7FFF LXOR 5
  ld r5,%7FFF LXOR -5
  ld r5,%7FFF LXOR %7F
  ld r5,%7FFF LXOR %FF
  ld r5,%7FFF LXOR %7FFF
  ld r5,%7FFF LXOR %FFFF
  ld r5,%7FFF LXOR %8000
  ld r5,%7FFF LXOR %12345678
  ld r5,%7FFF LXOR %FFFFFFFF
  ld r5,%7FFF LXOR 'A'
  ld r5,%7FFF LXOR 'AB'
  ld r5,%7FFF LXOR K
  ld r5,%7FFF LXOR KN
  ld r5,%7FFF LXOR SIZEOF REC
  ld r5,%7FFF LXOR back
  ld r5,%7FFF LXOR fwd
  ld r5,%7FFF LXOR xdat
  ld r5,%7FFF LXOR other
  ld r5,%7FFF LXOR 33
  ld r5,%7FFF LXOR 16
  ld r5,%7FFF LXOR 32
  ld r5,%FFFF LXOR 0
  ld r5,%FFFF LXOR 1
  ld r5,%FFFF LXOR 5
  ld r5,%FFFF LXOR -5
  ld r5,%FFFF LXOR %7F
  ld r5,%FFFF LXOR %FF
  ld r5,%FFFF LXOR %7FFF
  ld r5,%FFFF LXOR %FFFF
  ld r5,%FFFF LXOR %8000
  ld r5,%FFFF LXOR %12345678
  ld r5,%FFFF LXOR %FFFFFFFF
  ld r5,%FFFF LXOR 'A'
  ld r5,%FFFF LXOR 'AB'
  ld r5,%FFFF LXOR K
  ld r5,%FFFF LXOR KN
  ld r5,%FFFF LXOR SIZEOF REC
  ld r5,%FFFF LXOR back
  ld r5,%FFFF LXOR fwd
  ld r5,%FFFF LXOR xdat
  ld r5,%FFFF LXOR other
  ld r5,%FFFF LXOR 33
  ld r5,%FFFF LXOR 16
  ld r5,%FFFF LXOR 32
  ld r5,%8000 LXOR 0
  ld r5,%8000 LXOR 1
  ld r5,%8000 LXOR 5
  ld r5,%8000 LXOR -5
  ld r5,%8000 LXOR %7F
  ld r5,%8000 LXOR %FF
  ld r5,%8000 LXOR %7FFF
  ld r5,%8000 LXOR %FFFF
  ld r5,%8000 LXOR %8000
  ld r5,%8000 LXOR %12345678
  ld r5,%8000 LXOR %FFFFFFFF
  ld r5,%8000 LXOR 'A'
  ld r5,%8000 LXOR 'AB'
  ld r5,%8000 LXOR K
  ld r5,%8000 LXOR KN
  ld r5,%8000 LXOR SIZEOF REC
  ld r5,%8000 LXOR back
  ld r5,%8000 LXOR fwd
  ld r5,%8000 LXOR xdat
  ld r5,%8000 LXOR other
  ld r5,%8000 LXOR 33
  ld r5,%8000 LXOR 16
  ld r5,%8000 LXOR 32
  ld r5,%12345678 LXOR 0
  ld r5,%12345678 LXOR 1
  ld r5,%12345678 LXOR 5
  ld r5,%12345678 LXOR -5
  ld r5,%12345678 LXOR %7F
  ld r5,%12345678 LXOR %FF
  ld r5,%12345678 LXOR %7FFF
  ld r5,%12345678 LXOR %FFFF
  ld r5,%12345678 LXOR %8000
  ld r5,%12345678 LXOR %12345678
  ld r5,%12345678 LXOR %FFFFFFFF
  ld r5,%12345678 LXOR 'A'
  ld r5,%12345678 LXOR 'AB'
  ld r5,%12345678 LXOR K
  ld r5,%12345678 LXOR KN
  ld r5,%12345678 LXOR SIZEOF REC
  ld r5,%12345678 LXOR back
  ld r5,%12345678 LXOR fwd
  ld r5,%12345678 LXOR xdat
  ld r5,%12345678 LXOR other
  ld r5,%12345678 LXOR 33
  ld r5,%12345678 LXOR 16
  ld r5,%12345678 LXOR 32
  ld r5,%FFFFFFFF LXOR 0
  ld r5,%FFFFFFFF LXOR 1
  ld r5,%FFFFFFFF LXOR 5
  ld r5,%FFFFFFFF LXOR -5
  ld r5,%FFFFFFFF LXOR %7F
  ld r5,%FFFFFFFF LXOR %FF
  ld r5,%FFFFFFFF LXOR %7FFF
  ld r5,%FFFFFFFF LXOR %FFFF
  ld r5,%FFFFFFFF LXOR %8000
  ld r5,%FFFFFFFF LXOR %12345678
  ld r5,%FFFFFFFF LXOR %FFFFFFFF
  ld r5,%FFFFFFFF LXOR 'A'
  ld r5,%FFFFFFFF LXOR 'AB'
  ld r5,%FFFFFFFF LXOR K
  ld r5,%FFFFFFFF LXOR KN
  ld r5,%FFFFFFFF LXOR SIZEOF REC
  ld r5,%FFFFFFFF LXOR back
  ld r5,%FFFFFFFF LXOR fwd
  ld r5,%FFFFFFFF LXOR xdat
  ld r5,%FFFFFFFF LXOR other
  ld r5,%FFFFFFFF LXOR 33
  ld r5,%FFFFFFFF LXOR 16
  ld r5,%FFFFFFFF LXOR 32
  ld r5,'A' LXOR 0
  ld r5,'A' LXOR 1
  ld r5,'A' LXOR 5
  ld r5,'A' LXOR -5
  ld r5,'A' LXOR %7F
  ld r5,'A' LXOR %FF
  ld r5,'A' LXOR %7FFF
  ld r5,'A' LXOR %FFFF
  ld r5,'A' LXOR %8000
  ld r5,'A' LXOR %12345678
  ld r5,'A' LXOR %FFFFFFFF
  ld r5,'A' LXOR 'A'
  ld r5,'A' LXOR 'AB'
  ld r5,'A' LXOR K
  ld r5,'A' LXOR KN
  ld r5,'A' LXOR SIZEOF REC
  ld r5,'A' LXOR back
  ld r5,'A' LXOR fwd
  ld r5,'A' LXOR xdat
  ld r5,'A' LXOR other
  ld r5,'A' LXOR 33
  ld r5,'A' LXOR 16
  ld r5,'A' LXOR 32
  ld r5,'AB' LXOR 0
  ld r5,'AB' LXOR 1
  ld r5,'AB' LXOR 5
  ld r5,'AB' LXOR -5
  ld r5,'AB' LXOR %7F
  ld r5,'AB' LXOR %FF
  ld r5,'AB' LXOR %7FFF
  ld r5,'AB' LXOR %FFFF
  ld r5,'AB' LXOR %8000
  ld r5,'AB' LXOR %12345678
  ld r5,'AB' LXOR %FFFFFFFF
  ld r5,'AB' LXOR 'A'
  ld r5,'AB' LXOR 'AB'
  ld r5,'AB' LXOR K
  ld r5,'AB' LXOR KN
  ld r5,'AB' LXOR SIZEOF REC
  ld r5,'AB' LXOR back
  ld r5,'AB' LXOR fwd
  ld r5,'AB' LXOR xdat
  ld r5,'AB' LXOR other
  ld r5,'AB' LXOR 33
  ld r5,'AB' LXOR 16
  ld r5,'AB' LXOR 32
  ld r5,K LXOR 0
  ld r5,K LXOR 1
  ld r5,K LXOR 5
  ld r5,K LXOR -5
  ld r5,K LXOR %7F
  ld r5,K LXOR %FF
  ld r5,K LXOR %7FFF
  ld r5,K LXOR %FFFF
  ld r5,K LXOR %8000
  ld r5,K LXOR %12345678
  ld r5,K LXOR %FFFFFFFF
  ld r5,K LXOR 'A'
  ld r5,K LXOR 'AB'
  ld r5,K LXOR K
  ld r5,K LXOR KN
  ld r5,K LXOR SIZEOF REC
  ld r5,K LXOR back
  ld r5,K LXOR fwd
  ld r5,K LXOR xdat
  ld r5,K LXOR other
  ld r5,K LXOR 33
  ld r5,K LXOR 16
  ld r5,K LXOR 32
  ld r5,KN LXOR 0
  ld r5,KN LXOR 1
  ld r5,KN LXOR 5
  ld r5,KN LXOR -5
  ld r5,KN LXOR %7F
  ld r5,KN LXOR %FF
  ld r5,KN LXOR %7FFF
  ld r5,KN LXOR %FFFF
  ld r5,KN LXOR %8000
  ld r5,KN LXOR %12345678
  ld r5,KN LXOR %FFFFFFFF
  ld r5,KN LXOR 'A'
  ld r5,KN LXOR 'AB'
  ld r5,KN LXOR K
  ld r5,KN LXOR KN
  ld r5,KN LXOR SIZEOF REC
  ld r5,KN LXOR back
  ld r5,KN LXOR fwd
  ld r5,KN LXOR xdat
  ld r5,KN LXOR other
  ld r5,KN LXOR 33
  ld r5,KN LXOR 16
  ld r5,KN LXOR 32
  ld r5,SIZEOF REC LXOR 0
  ld r5,SIZEOF REC LXOR 1
  ld r5,SIZEOF REC LXOR 5
  ld r5,SIZEOF REC LXOR -5
  ld r5,SIZEOF REC LXOR %7F
  ld r5,SIZEOF REC LXOR %FF
  ld r5,SIZEOF REC LXOR %7FFF
  ld r5,SIZEOF REC LXOR %FFFF
  ld r5,SIZEOF REC LXOR %8000
  ld r5,SIZEOF REC LXOR %12345678
  ld r5,SIZEOF REC LXOR %FFFFFFFF
  ld r5,SIZEOF REC LXOR 'A'
  ld r5,SIZEOF REC LXOR 'AB'
  ld r5,SIZEOF REC LXOR K
  ld r5,SIZEOF REC LXOR KN
  ld r5,SIZEOF REC LXOR SIZEOF REC
  ld r5,SIZEOF REC LXOR back
  ld r5,SIZEOF REC LXOR fwd
  ld r5,SIZEOF REC LXOR xdat
  ld r5,SIZEOF REC LXOR other
  ld r5,SIZEOF REC LXOR 33
  ld r5,SIZEOF REC LXOR 16
  ld r5,SIZEOF REC LXOR 32
  ld r5,back LXOR 0
  ld r5,back LXOR 1
  ld r5,back LXOR 5
  ld r5,back LXOR -5
  ld r5,back LXOR %7F
  ld r5,back LXOR %FF
  ld r5,back LXOR %7FFF
  ld r5,back LXOR %FFFF
  ld r5,back LXOR %8000
  ld r5,back LXOR %12345678
  ld r5,back LXOR %FFFFFFFF
  ld r5,back LXOR 'A'
  ld r5,back LXOR 'AB'
  ld r5,back LXOR K
  ld r5,back LXOR KN
  ld r5,back LXOR SIZEOF REC
  ld r5,back LXOR back
  ld r5,back LXOR fwd
  ld r5,back LXOR xdat
  ld r5,back LXOR other
  ld r5,back LXOR 33
  ld r5,back LXOR 16
  ld r5,back LXOR 32
  ld r5,fwd LXOR 0
  ld r5,fwd LXOR 1
  ld r5,fwd LXOR 5
  ld r5,fwd LXOR -5
  ld r5,fwd LXOR %7F
  ld r5,fwd LXOR %FF
  ld r5,fwd LXOR %7FFF
  ld r5,fwd LXOR %FFFF
  ld r5,fwd LXOR %8000
  ld r5,fwd LXOR %12345678
  ld r5,fwd LXOR %FFFFFFFF
  ld r5,fwd LXOR 'A'
  ld r5,fwd LXOR 'AB'
  ld r5,fwd LXOR K
  ld r5,fwd LXOR KN
  ld r5,fwd LXOR SIZEOF REC
  ld r5,fwd LXOR back
  ld r5,fwd LXOR fwd
  ld r5,fwd LXOR xdat
  ld r5,fwd LXOR other
  ld r5,fwd LXOR 33
  ld r5,fwd LXOR 16
  ld r5,fwd LXOR 32
  ld r5,xdat LXOR 0
  ld r5,xdat LXOR 1
  ld r5,xdat LXOR 5
  ld r5,xdat LXOR -5
  ld r5,xdat LXOR %7F
  ld r5,xdat LXOR %FF
  ld r5,xdat LXOR %7FFF
  ld r5,xdat LXOR %FFFF
  ld r5,xdat LXOR %8000
  ld r5,xdat LXOR %12345678
  ld r5,xdat LXOR %FFFFFFFF
  ld r5,xdat LXOR 'A'
  ld r5,xdat LXOR 'AB'
  ld r5,xdat LXOR K
  ld r5,xdat LXOR KN
  ld r5,xdat LXOR SIZEOF REC
  ld r5,xdat LXOR back
  ld r5,xdat LXOR fwd
  ld r5,xdat LXOR xdat
  ld r5,xdat LXOR other
  ld r5,xdat LXOR 33
  ld r5,xdat LXOR 16
  ld r5,xdat LXOR 32
  ld r5,other LXOR 0
  ld r5,other LXOR 1
  ld r5,other LXOR 5
  ld r5,other LXOR -5
  ld r5,other LXOR %7F
  ld r5,other LXOR %FF
  ld r5,other LXOR %7FFF
  ld r5,other LXOR %FFFF
  ld r5,other LXOR %8000
  ld r5,other LXOR %12345678
  ld r5,other LXOR %FFFFFFFF
  ld r5,other LXOR 'A'
  ld r5,other LXOR 'AB'
  ld r5,other LXOR K
  ld r5,other LXOR KN
  ld r5,other LXOR SIZEOF REC
  ld r5,other LXOR back
  ld r5,other LXOR fwd
  ld r5,other LXOR xdat
  ld r5,other LXOR other
  ld r5,other LXOR 33
  ld r5,other LXOR 16
  ld r5,other LXOR 32
  ld r5,33 LXOR 0
  ld r5,33 LXOR 1
  ld r5,33 LXOR 5
  ld r5,33 LXOR -5
  ld r5,33 LXOR %7F
  ld r5,33 LXOR %FF
  ld r5,33 LXOR %7FFF
  ld r5,33 LXOR %FFFF
  ld r5,33 LXOR %8000
  ld r5,33 LXOR %12345678
  ld r5,33 LXOR %FFFFFFFF
  ld r5,33 LXOR 'A'
  ld r5,33 LXOR 'AB'
  ld r5,33 LXOR K
  ld r5,33 LXOR KN
  ld r5,33 LXOR SIZEOF REC
  ld r5,33 LXOR back
  ld r5,33 LXOR fwd
  ld r5,33 LXOR xdat
  ld r5,33 LXOR other
  ld r5,33 LXOR 33
  ld r5,33 LXOR 16
  ld r5,33 LXOR 32
  ld r5,16 LXOR 0
  ld r5,16 LXOR 1
  ld r5,16 LXOR 5
  ld r5,16 LXOR -5
  ld r5,16 LXOR %7F
  ld r5,16 LXOR %FF
  ld r5,16 LXOR %7FFF
  ld r5,16 LXOR %FFFF
  ld r5,16 LXOR %8000
  ld r5,16 LXOR %12345678
  ld r5,16 LXOR %FFFFFFFF
  ld r5,16 LXOR 'A'
  ld r5,16 LXOR 'AB'
  ld r5,16 LXOR K
  ld r5,16 LXOR KN
  ld r5,16 LXOR SIZEOF REC
  ld r5,16 LXOR back
  ld r5,16 LXOR fwd
  ld r5,16 LXOR xdat
  ld r5,16 LXOR other
  ld r5,16 LXOR 33
  ld r5,16 LXOR 16
  ld r5,16 LXOR 32
  ld r5,32 LXOR 0
  ld r5,32 LXOR 1
  ld r5,32 LXOR 5
  ld r5,32 LXOR -5
  ld r5,32 LXOR %7F
  ld r5,32 LXOR %FF
  ld r5,32 LXOR %7FFF
  ld r5,32 LXOR %FFFF
  ld r5,32 LXOR %8000
  ld r5,32 LXOR %12345678
  ld r5,32 LXOR %FFFFFFFF
  ld r5,32 LXOR 'A'
  ld r5,32 LXOR 'AB'
  ld r5,32 LXOR K
  ld r5,32 LXOR KN
  ld r5,32 LXOR SIZEOF REC
  ld r5,32 LXOR back
  ld r5,32 LXOR fwd
  ld r5,32 LXOR xdat
  ld r5,32 LXOR other
  ld r5,32 LXOR 33
  ld r5,32 LXOR 16
  ld r5,32 LXOR 32
fwd:
  ret
END tproc
END t
