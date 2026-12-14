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
  wval 0 SHR 1
  wval 0 SHR 5
  wval 0 SHR K
  wval 0 SHR SIZEOF REC
  wval 0 SHR 16
  wval 1 SHR 1
  wval 1 SHR 5
  wval 1 SHR K
  wval 1 SHR SIZEOF REC
  wval 1 SHR 16
  wval 5 SHR 1
  wval 5 SHR 5
  wval 5 SHR K
  wval 5 SHR SIZEOF REC
  wval 5 SHR 16
  wval -5 SHR 1
  wval -5 SHR 5
  wval -5 SHR K
  wval -5 SHR SIZEOF REC
  wval -5 SHR 16
  wval %7F SHR 1
  wval %7F SHR 5
  wval %7F SHR K
  wval %7F SHR SIZEOF REC
  wval %7F SHR 16
  wval %FF SHR 1
  wval %FF SHR 5
  wval %FF SHR K
  wval %FF SHR SIZEOF REC
  wval %FF SHR 16
  wval %7FFF SHR 1
  wval %7FFF SHR 5
  wval %7FFF SHR K
  wval %7FFF SHR SIZEOF REC
  wval %7FFF SHR 16
  wval %FFFF SHR 1
  wval %FFFF SHR 5
  wval %FFFF SHR K
  wval %FFFF SHR SIZEOF REC
  wval %FFFF SHR 16
  wval %8000 SHR 1
  wval %8000 SHR 5
  wval %8000 SHR K
  wval %8000 SHR SIZEOF REC
  wval %8000 SHR 16
  wval %12345678 SHR 1
  wval %12345678 SHR 5
  wval %12345678 SHR K
  wval %12345678 SHR SIZEOF REC
  wval %12345678 SHR 16
  wval %FFFFFFFF SHR 1
  wval %FFFFFFFF SHR 5
  wval %FFFFFFFF SHR K
  wval %FFFFFFFF SHR SIZEOF REC
  wval %FFFFFFFF SHR 16
  wval 'A' SHR 1
  wval 'A' SHR 5
  wval 'A' SHR K
  wval 'A' SHR SIZEOF REC
  wval 'A' SHR 16
  wval 'AB' SHR 1
  wval 'AB' SHR 5
  wval 'AB' SHR K
  wval 'AB' SHR SIZEOF REC
  wval 'AB' SHR 16
  wval K SHR 1
  wval K SHR 5
  wval K SHR K
  wval K SHR SIZEOF REC
  wval K SHR 16
  wval KN SHR 1
  wval KN SHR 5
  wval KN SHR K
  wval KN SHR SIZEOF REC
  wval KN SHR 16
  wval SIZEOF REC SHR 1
  wval SIZEOF REC SHR 5
  wval SIZEOF REC SHR K
  wval SIZEOF REC SHR SIZEOF REC
  wval SIZEOF REC SHR 16
  wval back SHR 1
  wval back SHR 5
  wval back SHR K
  wval back SHR SIZEOF REC
  wval back SHR 16
  wval fwd SHR 1
  wval fwd SHR 5
  wval fwd SHR K
  wval fwd SHR SIZEOF REC
  wval fwd SHR 16
  wval xdat SHR 1
  wval xdat SHR 5
  wval xdat SHR K
  wval xdat SHR SIZEOF REC
  wval xdat SHR 16
  wval other SHR 1
  wval other SHR 5
  wval other SHR K
  wval other SHR SIZEOF REC
  wval other SHR 16
  wval 33 SHR 1
  wval 33 SHR 5
  wval 33 SHR K
  wval 33 SHR SIZEOF REC
  wval 33 SHR 16
  wval 16 SHR 1
  wval 16 SHR 5
  wval 16 SHR K
  wval 16 SHR SIZEOF REC
  wval 16 SHR 16
  wval 32 SHR 1
  wval 32 SHR 5
  wval 32 SHR K
  wval 32 SHR SIZEOF REC
  wval 32 SHR 16
fwd:
  ret
END tproc
END t
