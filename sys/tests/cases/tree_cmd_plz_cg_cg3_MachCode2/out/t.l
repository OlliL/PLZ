plzsys 0.00                              
   1        ! MachCode2.p: /usr/lib/plzcg3 0x633a..0x6692 (PLZ/SYS), its data 0x6d04..0x6ea0: the register and the words behind
   2          the instruction !
   3        
   4        machcode2 MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          TNONE := 0
   9          MIMM := 1
  10          SBYTE := 1
  11          TABS := 1
  12          MREG := 2
  13          TDATA := 2
  14          MIR := 3
  15          SWORD := 3
  16          TEXT := 3
  17          MDA := 4
  18          TFRAME := 4
  19          MX := 5
  20          MBA := 6
  21          TPROG := 6
  22          MBX := 7
  23          SLONG := 7
  24          MIMMS := %0B
  25          MCC := %0C
  26          MSX := %0D
  27        
  28        TYPE
  29          PB ^BYTE
  30          PREGO ^REGO
  31          REGO RECORD [kind BYTE reg BYTE]
  32          PADRO ^ADRO
  33          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  34          PRXO ^RXO
  35          RXO RECORD [kind BYTE base BYTE index BYTE]
  36        
  37        EXTERNAL
  38          badform PROCEDURE (PB)
  39          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  40          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  41          opbase PROCEDURE (PRXO) RETURNS (BYTE)
  42          oprel PROCEDURE (PADRO) RETURNS (BYTE WORD)
  43          opabs PROCEDURE (PADRO) RETURNS (BYTE WORD)
  44          putcw PROCEDURE (WORD)
  45          putadr PROCEDURE (WORD WORD BYTE)
  46          putsadr PROCEDURE (WORD WORD BYTE)
  47          putext PROCEDURE (WORD WORD)
  48        
  49        INTERNAL
  50          sccsid ARRAY [* BYTE] := '@[$]MachCode2.p%T1.1 11/05/81 12:43:15 - 87wega3.2c.%00'
  51          tmode ARRAY [* BYTE] := 'RegA:unknown mode%00'
  52          timrel ARRAY [* BYTE] := 'AddrFin:IM:invalid reltag%00'
  53          timabs ARRAY [* BYTE] := 'AddrFin:IM:invalid abstag%00'
  54          tsize ARRAY [* BYTE] := 'AddrFin:bad size%00'
  55          tdarel ARRAY [* BYTE] := 'AddrFin:DA:invalid reltag%00'
  56          txrel ARRAY [* BYTE] := 'AddrFin:X:invalid reltag%00'
  57          tsxrel ARRAY [* BYTE] := 'AddrFin:SX:invalid reltag%00'
  58          tbarel ARRAY [* BYTE] := 'AddrFin:BA:invalid reltag%00'
  59          tunknown ARRAY [* BYTE] := 'AddrFin:unknown mode%00%00'
  60        
  61        GLOBAL
  62        
  63          regbits PROCEDURE (o PREGO) RETURNS (r WORD)
  64          ENTRY
  65   1        IF opkind(PADRO o)
  66            CASE MREG THEN
  67   2          r := WORD opreg(o)
  68            CASE MIR THEN
  69   3          r := WORD opreg(o)
  70            CASE MIMM MIMMS MCC MDA THEN
  71   4          r := 0
  72            CASE MX MSX THEN
  73   5          r := WORD opreg(o)
  74            CASE MBX MBA THEN
  75   6          r := WORD opbase(PRXO o)
  76            ELSE
  77   7          badform(#tmode[0])
  78            FI
  79   8      END regbits
  80        
  81          ! The address or the immediate value of an operand. !
  82          addrfin PROCEDURE (size BYTE, o PREGO)
  83          LOCAL
  84            n WORD
  85            tag BYTE
  86            off WORD
  87            atag BYTE
  88            val WORD
  89          ENTRY
  90   1        IF opkind(PADRO o)
  91            CASE MREG MIR THEN
  92            CASE MIMM MIMMS MCC THEN
  93   2          tag, off := oprel(PADRO o)
  94   3          IF tag
  95              CASE TNONE TFRAME THEN
  96              ELSE
  97   4            badform(#timrel[0])
  98              FI
  99   5          atag, val := opabs(PADRO o)
 100   6          IF atag
 101              CASE TNONE TABS THEN
 102              ELSE
 103   7            badform(#timabs[0])
 104              FI
 105   8          n := val + off
 106   9          IF size
 107              CASE SNONE SWORD THEN
 108  10            putcw(n)
 109              CASE SBYTE THEN
 110  11            putcw(n * %0100 + n)
 111              CASE SLONG THEN
 112  12            putcw(0)
 113  13            putcw(n)
 114              ELSE
 115  14            badform(#tsize[0])
 116              FI
 117            CASE MDA THEN
 118  15          tag, off := oprel(PADRO o)
 119  16          atag, val := opabs(PADRO o)
 120  17          IF tag
 121              CASE TDATA THEN
 122  18            putadr(val, off, 0)
 123              CASE TEXT THEN
 124  19            putext(val, off)
 125              CASE TPROG THEN
 126  20            putadr(val, off, 1)
 127              ELSE
 128  21            badform(#tdarel[0])
 129              FI
 130            CASE MX THEN
 131  22          tag, off := oprel(PADRO o)
 132  23          atag, val := opabs(PADRO o)
 133  24          IF tag
 134              CASE TDATA THEN
 135  25            putadr(val, off, 0)
 136              CASE TEXT THEN
 137  26            putext(val, off)
 138              CASE TFRAME THEN
 139  27            putadr(val, off, 2)
 140              CASE TPROG THEN
 141  28            putadr(val, off, 1)
 142              ELSE
 143  29            badform(#txrel[0])
 144              FI
 145            CASE MSX THEN
 146  30          tag, off := oprel(PADRO o)
 147  31          atag, val := opabs(PADRO o)
 148  32          IF tag
 149              CASE TFRAME THEN
 150  33            putsadr(val, off, 2)
 151              ELSE
 152  34            badform(#tsxrel[0])
 153              FI
 154            CASE MBA THEN
 155  35          tag, off := oprel(PADRO o)
 156  36          atag, val := opabs(PADRO o)
 157  37          IF tag
 158              CASE TNONE TFRAME THEN
 159  38            putcw(val + off)
 160              ELSE
 161  39            badform(#tbarel[0])
 162              FI
 163            CASE MBX THEN
 164  40          putcw(WORD opreg(o) * %0100)
 165            ELSE
 166  41          badform(#tunknown[0])
 167            FI
 168  42      END addrfin
 169        
 170        END machcode2
