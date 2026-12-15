plzsys 0.00                              
   1        ! OperandSor.p: /usr/lib/plzcg2 0xcece..0xcf7a (PLZ/SYS), its data 0x99a8..0x99de: constants 0 and 1 !
   2        
   3        operandsor MODULE
   4        
   5        CONSTANT
   6          ZLDC := 0
   7        
   8        TYPE
   9          PNODE ^NODE
  10          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
  11        
  12        EXTERNAL
  13          nodeop PROCEDURE (PNODE) RETURNS (BYTE)
  14          nodeval PROCEDURE (PNODE) RETURNS (WORD)
  15        
  16        INTERNAL
  17          sccsid ARRAY [* BYTE] := '@[$]OperandSor.p%T1.1 11/05/81 12:15:37 - 87wega3.2c.%00'
  18        
  19        GLOBAL
  20        
  21          isconst PROCEDURE (p PNODE) RETURNS (yes BYTE)
  22          ENTRY
  23   1        IF nodeop(p) = ZLDC THEN
  24   2          yes := 1
  25            ELSE
  26   3          yes := 0
  27            FI
  28   4      END isconst
  29        
  30          iszero PROCEDURE (p PNODE) RETURNS (yes BYTE)
  31          ENTRY
  32   1        IF isconst(p) = 1 ANDIF nodeval(p) = 0 THEN
  33   2          yes := 1
  34            ELSE
  35   3          yes := 0
  36            FI
  37   4      END iszero
  38        
  39          isone PROCEDURE (p PNODE) RETURNS (yes BYTE)
  40          ENTRY
  41   1        IF isconst(p) = 1 ANDIF nodeval(p) = 1 THEN
  42   2          yes := 1
  43            ELSE
  44   3          yes := 0
  45            FI
  46   4      END isone
  47        
  48        END operandsor
