plzsys 0.00                              
   1        ! noncom.p: /bin/as 0x30e8..0x31a4 (PLZ/SYS), module noncom of the overlay of pass 1 (u8as: e.noncom (the end of the
   2          name guessed)): the alignment of the location counter (needalign, alignpc), the signature of the intermediate file
   3          (putsig) !
   4        
   5        noncom MODULE
   6        
   7        CONSTANT
   8          CR := %0D
   9          TRUE := %FF
  10          FALSE := 0
  11          UNIX := 1
  12        
  13        TYPE
  14          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  15          PSYM ^SYM
  16          PW ^WORD
  17          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  18        
  19        EXTERNAL
  20          put PROCEDURE (BYTE ^BYTE WORD) RETURNS (WORD BYTE)
  21          findbasetype PROCEDURE (WORD) RETURNS (BYTE)
  22        
  23        INTERNAL
  24          s8k2 ARRAY [* BYTE] := 's8k2,%R'
  25        
  26        GLOBAL
  27          ! Whether the type x (aliases followed) needs an even address: the kinds %74 %75 %77 (guess: WORD, LONG and a
  28            record or array of them). !
  29          needalign PROCEDURE (x WORD) RETURNS (r BYTE)
  30          LOCAL
  31            t BYTE
  32          ENTRY
  33   1        r := FALSE
  34   2        t := findbasetype(x)
  35   3        IF t
  36   4          CASE %74 %75 %77 THEN r := TRUE
  37            FI
  38   5      END needalign
  39        
  40          ! The address a made even when the type b needs it (needalign). !
  41          alignpc PROCEDURE (a WORD, b WORD) RETURNS (r WORD)
  42          ENTRY
  43   1        r := a
  44   2        IF a AND 1 <> 0 ANDIF needalign(b) <> 0 THEN r += 1 FI
  45   4      END alignpc
  46        
  47          ! Writes the signature of the intermediate file (s8k2). !
  48          putsig PROCEDURE (lu BYTE)
  49          LOCAL
  50            c WORD
  51            r BYTE
  52          ENTRY
  53   1        c, r := put(lu, #s8k2[0], SIZEOF s8k2 - 2)
  54   2      END putsig
  55        END noncom
