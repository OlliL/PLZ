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
  wval 0 SHL 1
  wval 0 SHL 5
  wval 0 SHL K
  wval 0 SHL SIZEOF REC
  wval 0 SHL 16
  wval 1 SHL 1
  wval 1 SHL 5
  wval 1 SHL K
  wval 1 SHL SIZEOF REC
  wval 1 SHL 16
  wval 5 SHL 1
  wval 5 SHL 5
  wval 5 SHL K
  wval 5 SHL SIZEOF REC
  wval 5 SHL 16
  wval -5 SHL 1
  wval -5 SHL 5
  wval -5 SHL K
  wval -5 SHL SIZEOF REC
  wval -5 SHL 16
  wval %7F SHL 1
  wval %7F SHL 5
  wval %7F SHL K
  wval %7F SHL SIZEOF REC
  wval %7F SHL 16
  wval %FF SHL 1
  wval %FF SHL 5
  wval %FF SHL K
  wval %FF SHL SIZEOF REC
  wval %FF SHL 16
  wval %7FFF SHL 1
  wval %7FFF SHL 5
  wval %7FFF SHL K
  wval %7FFF SHL SIZEOF REC
  wval %7FFF SHL 16
  wval %FFFF SHL 1
  wval %FFFF SHL 5
  wval %FFFF SHL K
  wval %FFFF SHL SIZEOF REC
  wval %FFFF SHL 16
  wval %8000 SHL 1
  wval %8000 SHL 5
  wval %8000 SHL K
  wval %8000 SHL SIZEOF REC
  wval %8000 SHL 16
  wval %12345678 SHL 1
  wval %12345678 SHL 5
  wval %12345678 SHL K
  wval %12345678 SHL SIZEOF REC
  wval %12345678 SHL 16
  wval %FFFFFFFF SHL 1
  wval %FFFFFFFF SHL 5
  wval %FFFFFFFF SHL K
  wval %FFFFFFFF SHL SIZEOF REC
  wval %FFFFFFFF SHL 16
  wval 'A' SHL 1
  wval 'A' SHL 5
  wval 'A' SHL K
  wval 'A' SHL SIZEOF REC
  wval 'A' SHL 16
  wval 'AB' SHL 1
  wval 'AB' SHL 5
  wval 'AB' SHL K
  wval 'AB' SHL SIZEOF REC
  wval 'AB' SHL 16
  wval K SHL 1
  wval K SHL 5
  wval K SHL K
  wval K SHL SIZEOF REC
  wval K SHL 16
  wval KN SHL 1
  wval KN SHL 5
  wval KN SHL K
  wval KN SHL SIZEOF REC
  wval KN SHL 16
  wval SIZEOF REC SHL 1
  wval SIZEOF REC SHL 5
  wval SIZEOF REC SHL K
  wval SIZEOF REC SHL SIZEOF REC
  wval SIZEOF REC SHL 16
  wval back SHL 1
  wval back SHL 5
  wval back SHL K
  wval back SHL SIZEOF REC
  wval back SHL 16
  wval fwd SHL 1
  wval fwd SHL 5
  wval fwd SHL K
  wval fwd SHL SIZEOF REC
  wval fwd SHL 16
  wval xdat SHL 1
  wval xdat SHL 5
  wval xdat SHL K
  wval xdat SHL SIZEOF REC
  wval xdat SHL 16
  wval other SHL 1
  wval other SHL 5
  wval other SHL K
  wval other SHL SIZEOF REC
  wval other SHL 16
  wval 33 SHL 1
  wval 33 SHL 5
  wval 33 SHL K
  wval 33 SHL SIZEOF REC
  wval 33 SHL 16
  wval 16 SHL 1
  wval 16 SHL 5
  wval 16 SHL K
  wval 16 SHL SIZEOF REC
  wval 16 SHL 16
  wval 32 SHL 1
  wval 32 SHL 5
  wval 32 SHL K
  wval 32 SHL SIZEOF REC
  wval 32 SHL 16
fwd:
  ret
END tproc
END t
