plzsys 0.00                              
   1        ! Flags.p: /usr/bin/plzcg 0x044a..0x053c (PLZ/SYS), its data 0x0382..0x04ea: the options and what depends on the
   2          processor !
   3        
   4        flags MODULE
   5        
   6        CONSTANT
   7          SWORD := 3
   8          SLONG := 7
   9        
  10        TYPE
  11          PB ^BYTE
  12          PLNK ^LNK
  13          LNK RECORD [pos WORD next PLNK]
  14          PAIR RECORD [val WORD adr WORD]
  15          PTAB ARRAY [64 PAIR]
  16          PLTAB ^LTAB
  17          LTAB RECORD [pos WORD next PLTAB n BYTE tab PTAB]
  18        
  19        INTERNAL
  20          sccsid ARRAY [* BYTE] := '@[$]Flags.p%T1.1 11/05/81 11:40:27 - 87wega3.2c.%00'
  21        
  22        GLOBAL
  23          segment BYTE  ! 1: code for the Z8001 (segmented), 0: Z8002 !
  24          adrsize BYTE  ! the size of an address: SWORD or SLONG !
  25          idxsize BYTE  ! the size of an index !
  26          memmask BYTE  ! the alignment of the records of pass 3 !
  27          adrlen BYTE  ! the bytes of an address in an instruction: 2 or 4 !
  28        
  29        INTERNAL
  30          wordlen BYTE
  31        
  32        GLOBAL
  33          parmbase WORD  ! the offset of the first parameter on the stack behind the saved frame pointer !
  34          regfp WORD  ! the frame pointer RR12 or R14, as the register codes of RegMap.p !
  35          regfpo WORD  ! its offset half: R13 or R14 !
  36          regsp WORD  ! the stack pointer RR14 or R15 !
  37          regspo WORD  ! its offset half R15 !
  38        
  39        INTERNAL
  40          numfp BYTE
  41          numfpo BYTE
  42          numsp BYTE
  43          numspo BYTE
  44        
  45        GLOBAL
  46          hasprocs WORD  ! 0: a module without procedures !
  47          modbyte BYTE
  48          modhead PB  ! the rest of the head of the module !
  49          optlist BYTE  ! -l: the listing !
  50          opttree BYTE  ! -t: the trees into the listing !
  51          optshare BYTE  ! -s: shared !
  52          optverb BYTE  ! -v: messages !
  53          optdebug BYTE  ! -d: the debug file !
  54          closing BYTE  ! 1: errors of the files are ignored !
  55          newz BYTE  ! 1: Z code of plzsys 4 !
  56          datapos WORD  ! the places of the two RSECT records in the object file !
  57          codepos WORD
  58          linetabs PLTAB  ! the tables of the statement numbers (record RCASE, types %52 and %62) !
  59          globprocs PLNK  ! the places of the RGLOB records of procedures: their addresses come in pass 3 !
  60          regsused ARRAY [256 BYTE]  ! by procedure: 1: it changes a register of the groups 2 and 3, so these are saved !
  61          procno BYTE
  62        
  63        GLOBAL
  64        
  65          ! seg: 1 for the Z8001. !
  66          setproc PROCEDURE (seg BYTE)
  67          ENTRY
  68   1        segment := seg
  69   2        IF segment = 1 THEN
  70   3          adrsize := SLONG
  71   4          idxsize := SWORD
  72   5          adrlen := 4
  73   6          wordlen := 2
  74   7          parmbase := 8
  75   8          regfp := %0304
  76   9          regfpo := %0306
  77  10          regsp := %030C
  78  11          regspo := %030E
  79  12          numfp := %0C
  80  13          numfpo := %0D
  81  14          numsp := %0E
  82  15          numspo := %0F
  83            ELSE
  84  16          adrsize := SWORD
  85  17          idxsize := SWORD
  86  18          adrlen := 2
  87  19          wordlen := 2
  88  20          parmbase := 4
  89  21          regfp := %030A
  90  22          regfpo := %030A
  91  23          regsp := %030E
  92  24          regspo := %030E
  93  25          numfp := %0E
  94  26          numfpo := %0E
  95  27          numsp := %0F
  96  28          numspo := %0F
  97            FI
  98  29        closing := 0
  99  30        IF 2
 100            CASE 2 THEN
 101  31          memmask := 3
 102            CASE 4 THEN
 103  32          memmask := 7
 104            FI
 105  33      END setproc
 106        
 107        END flags
