plzsys 0.00                              
   1        ! CloseFiles.p: /usr/bin/plzcg 0x0340..0x038c (PLZ/SYS), its data 0x01b4..0x0262: the names of the files, their end !
   2        
   3        closefiles MODULE
   4        
   5        CONSTANT
   6          LUZ := 4
   7          LUOBJ := 5
   8          LUTMP := 6
   9          LUERR := 7
  10          LULST := 8
  11        
  12        TYPE
  13          PB ^BYTE
  14        
  15        EXTERNAL
  16          closelu PROCEDURE (BYTE)
  17        
  18        INTERNAL
  19          sccsid ARRAY [* BYTE] := '@[$]CloseFiles.p%T1.1 11/05/81 11:39:52 - 87wega3.2c.%00'
  20          errfile ARRAY [* BYTE] := '(ErrorMessageFile) '
  21        
  22        GLOBAL
  23          ! the file names by the logical unit (ends with a blank or 0; pass 1: element 10 of 9, KNOWLEDGE.md) !
  24          files ARRAY [9 PB] := [NIL NIL NIL NIL NIL NIL NIL #errfile[0] NIL]
  25          datasize WORD  ! the sizes of the data and of the code from their RSECT records !
  26          codesize WORD
  27          namebuf ARRAY [80 BYTE]  ! the file names made by openall !
  28        
  29        GLOBAL
  30        
  31          closeall PROCEDURE
  32          ENTRY
  33   1        closelu(LUZ)
  34   2        closelu(LUOBJ)
  35   3        closelu(LUERR)
  36   4        closelu(LULST)
  37   5        closelu(LUTMP)
  38   6        files[4] := NIL
  39   7        files[5] := NIL
  40   8        files[8] := NIL
  41   9        files[6] := NIL
  42  10      END closeall
  43        
  44        END closefiles
