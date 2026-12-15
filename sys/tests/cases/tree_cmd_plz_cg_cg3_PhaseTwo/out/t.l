plzsys 0.00                              
   1        ! PhaseTwo.p: /usr/lib/plzcg3 0x731e..0x7518 (PLZ/SYS), its data 0x727e..0x72d0: the third pass: procedure by
   2          procedure from the temporary file to the object file !
   3        
   4        phasetwo MODULE
   5        
   6        CONSTANT
   7          SNONE := 0
   8          LUTTY := 2
   9          RENTER := 3
  10          LUOBJ := 5
  11          LUTMP := 6
  12          LULST := 8
  13          INOP := %16
  14        
  15        TYPE
  16          PB ^BYTE
  17          PAIR RECORD [val WORD adr WORD]
  18          PTAB ARRAY [64 PAIR]
  19          PINST ^INST
  20          POPND ^OPND
  21          OPND RECORD [kind BYTE]
  22          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  23          PPTAB ^PTAB
  24        
  25        EXTERNAL
  26          rewind PROCEDURE (BYTE)
  27          flush PROCEDURE (BYTE)
  28          gettb PROCEDURE RETURNS (BYTE)
  29          putob PROCEDURE (BYTE)
  30          putch PROCEDURE (BYTE BYTE)
  31          putdec PROCEDURE (BYTE WORD)
  32          putstr PROCEDURE (BYTE PB)
  33          resetmem PROCEDURE
  34          checkesc PROCEDURE
  35          initcases PROCEDURE
  36          gencases PROCEDURE (WORD) RETURNS (WORD)
  37          puttables PROCEDURE
  38          initfix PROCEDURE
  39          fixjumps PROCEDURE RETURNS (WORD)
  40          collect PROCEDURE (PINST WORD) RETURNS (WORD)
  41          putcode PROCEDURE (PINST)
  42          newinst PROCEDURE (BYTE BYTE) RETURNS (PINST)
  43          nextinst PROCEDURE (PINST) RETURNS (PINST)
  44          linkinst PROCEDURE (PINST PINST)
  45          lstproc PROCEDURE (PINST WORD)
  46          lsthead PROCEDURE
  47          lstpname PROCEDURE (BYTE)
  48          lstend PROCEDURE
  49          peephole PROCEDURE (PINST)
  50          readproc PROCEDURE RETURNS (PINST)
  51          stmtadrs PROCEDURE (PINST WORD)
  52          initstmts PROCEDURE
  53          putglobs PROCEDURE
  54          putlines PROCEDURE
  55          putsizes PROCEDURE (WORD WORD) RETURNS (WORD)
  56          datasize WORD
  57          optlist BYTE
  58          optverb BYTE
  59          procs PPTAB
  60          nprocs BYTE
  61        
  62        INTERNAL
  63          sccsid ARRAY [* BYTE] := '@[$]PhaseTwo.p%T1.1 11/05/81 12:44:13 - 87wega3.2c.%00'
  64          first PINST
  65          chain PINST
  66        
  67        GLOBAL
  68          curproc BYTE
  69        
  70        INTERNAL
  71          procadr WORD
  72          tproc3 ARRAY [* BYTE] := 'Outputting procedure%00%00'
  73        
  74        GLOBAL
  75        
  76          pass3 PROCEDURE RETURNS (code WORD, data WORD)
  77          ENTRY
  78   1        code := 0
  79   2        data := datasize
  80   3        flush(LUTMP)
  81   4        rewind(LUTMP)
  82   5        curproc := gettb
  83   6        IF optlist = 1 THEN lsthead FI
  84   8        IF optverb = 1 THEN putch(LUTTY, %0D) FI
  85  10        IF nprocs > 0 ANDIF optverb = 1 THEN putstr(LUTTY, #tproc3[0]) FI
  86  12        initstmts
  87  13        curproc := 0
  88            DO
  89  14          IF curproc >= nprocs THEN EXIT FI
  90  15          IF optverb = 1 THEN
  91  16            putch(LUTTY, ' ')
  92  17            putdec(LUTTY, WORD curproc)
  93              FI
  94  18          initfix
  95  19          initcases
  96  20          procadr := code
  97  21          procs^[curproc].adr := procadr
  98  22          resetmem
  99  23          first := newinst(INOP, SNONE)
 100  24          checkesc
 101  25          chain := readproc
 102  26          IF chain = NIL THEN EXIT FI
 103  27          linkinst(first, chain)
 104  28          peephole(nextinst(first))
 105  29          code := collect(nextinst(first), code)
 106  30          code -= fixjumps
 107  31          data := gencases(data)
 108  32          IF optlist = 1 THEN
 109  33            lstpname(curproc)
 110  34            lstproc(nextinst(first), procadr)
 111              FI
 112  35          stmtadrs(nextinst(first), procadr)
 113  36          checkesc
 114  37          putcode(nextinst(first))
 115  38          puttables
 116  39          curproc += 1
 117            OD
 118  40        IF optlist = 1 THEN lstend FI
 119  42        flush(LULST)
 120  43        putob(RENTER)
 121  44        flush(LUOBJ)
 122  45        putglobs
 123  46        putlines
 124  47        data := putsizes(code, data)
 125  48        IF nprocs > 0 ANDIF optverb = 1 THEN putch(LUTTY, %0D) FI
 126  50      END pass3
 127        
 128        END phasetwo
