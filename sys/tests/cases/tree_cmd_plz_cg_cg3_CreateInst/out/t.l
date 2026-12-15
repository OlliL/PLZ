plzsys 0.00                              
   1        ! CreateInst.p: /usr/lib/plzcg3 0x3462..0x396c (PLZ/SYS), its data 0x6194..0x61ca: instructions from their operands !
   2        
   3        createinst MODULE
   4        
   5        CONSTANT
   6          MIMM := 1
   7          TABS := 1
   8          TDATA := 2
   9          MIR := 3
  10          MDA := 4
  11          MX := 5
  12          TPROG := 6
  13          MRA := %0A
  14          MCC := %0C
  15        
  16        TYPE
  17          PINST ^INST
  18          POPND ^OPND
  19          OPND RECORD [kind BYTE]
  20          PREGO ^REGO
  21          REGO RECORD [kind BYTE reg BYTE]
  22          PADRO ^ADRO
  23          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  24          INST RECORD [op BYTE size BYTE len BYTE next PINST none WORD prev PINST opnds ARRAY [4 POPND]]
  25        
  26        EXTERNAL
  27          newinst PROCEDURE (BYTE BYTE) RETURNS (PINST)
  28          setopnd PROCEDURE (PINST BYTE POPND)
  29          regopnd PROCEDURE (BYTE) RETURNS (PREGO)
  30          newopnd PROCEDURE (BYTE) RETURNS (PREGO)
  31          setopreg PROCEDURE (PREGO BYTE)
  32          setoprel PROCEDURE (PADRO BYTE WORD)
  33          setopabs PROCEDURE (PADRO BYTE WORD)
  34        
  35        INTERNAL
  36          sccsid ARRAY [* BYTE] := '@[$]CreateInst.p%T1.1 11/05/81 12:41:01 - 87wega3.2c.%00'
  37        
  38        GLOBAL
  39        
  40          ! op reg,#val !
  41          instri PROCEDURE (op BYTE, size BYTE, reg BYTE, val WORD) RETURNS (r PINST)
  42          LOCAL
  43            o1 PREGO
  44            o2 PREGO
  45          ENTRY
  46   1        r := newinst(op, size)
  47   2        o1 := regopnd(reg)
  48   3        o2 := newopnd(MIMM)
  49   4        setopabs(PADRO o2, TABS, val)
  50   5        setopnd(r, 1, POPND o1)
  51   6        setopnd(r, 2, POPND o2)
  52   7      END instri
  53        
  54          ! op reg,@reg2 !
  55          instrir PROCEDURE (op BYTE, size BYTE, reg BYTE, reg2 BYTE) RETURNS (r PINST)
  56          LOCAL
  57            o1 PREGO
  58            o2 PREGO
  59          ENTRY
  60   1        r := newinst(op, size)
  61   2        o1 := regopnd(reg)
  62   3        o2 := newopnd(MIR)
  63   4        setopreg(o2, reg2)
  64   5        setopnd(r, 1, POPND o1)
  65   6        setopnd(r, 2, POPND o2)
  66   7      END instrir
  67        
  68          ! op reg,$+dist !
  69          instrra PROCEDURE (op BYTE, size BYTE, reg BYTE, dist WORD) RETURNS (r PINST)
  70          LOCAL
  71            o1 PREGO
  72            o2 PREGO
  73          ENTRY
  74   1        r := newinst(op, size)
  75   2        o1 := regopnd(reg)
  76   3        o2 := newopnd(MRA)
  77   4        setopabs(PADRO o2, TABS, dist)
  78   5        setopnd(r, 1, POPND o1)
  79   6        setopnd(r, 2, POPND o2)
  80   7      END instrra
  81        
  82        INTERNAL
  83        
  84          ! op reg,address in the code !
  85          instrpr PROCEDURE (op BYTE, size BYTE, reg BYTE, adr WORD) RETURNS (r PINST)
  86          LOCAL
  87            o1 PREGO
  88            o2 PREGO
  89          ENTRY
  90   1        r := newinst(op, size)
  91   2        o1 := regopnd(reg)
  92   3        o2 := newopnd(MDA)
  93   4        setoprel(PADRO o2, TPROG, adr)
  94   5        setopnd(r, 1, POPND o1)
  95   6        setopnd(r, 2, POPND o2)
  96   7      END instrpr
  97        
  98        GLOBAL
  99        
 100          ! op reg,address in the data !
 101          instrda PROCEDURE (op BYTE, size BYTE, reg BYTE, adr WORD) RETURNS (r PINST)
 102          LOCAL
 103            o1 PREGO
 104            o2 PREGO
 105          ENTRY
 106   1        r := newinst(op, size)
 107   2        o1 := regopnd(reg)
 108   3        o2 := newopnd(MDA)
 109   4        setoprel(PADRO o2, TDATA, adr)
 110   5        setopnd(r, 1, POPND o1)
 111   6        setopnd(r, 2, POPND o2)
 112   7      END instrda
 113        
 114          instcpir PROCEDURE (op BYTE, size BYTE, reg BYTE, radr BYTE, rcnt BYTE, cc WORD) RETURNS (r PINST)
 115          LOCAL
 116            o1 PREGO
 117            o2 PREGO
 118            o3 PREGO
 119            o4 PREGO
 120          ENTRY
 121   1        r := newinst(op, size)
 122   2        o1 := regopnd(reg)
 123   3        o2 := newopnd(MIR)
 124   4        setopreg(o2, radr)
 125   5        o3 := regopnd(rcnt)
 126   6        o4 := newopnd(MCC)
 127   7        setopabs(PADRO o4, TABS, cc)
 128   8        setopnd(r, 1, POPND o1)
 129   9        setopnd(r, 2, POPND o2)
 130  10        setopnd(r, 3, POPND o3)
 131  11        setopnd(r, 4, POPND o4)
 132  12      END instcpir
 133        
 134        INTERNAL
 135        
 136          instrpx PROCEDURE (op BYTE, size BYTE, reg BYTE, adr WORD, ireg BYTE) RETURNS (r PINST)
 137          LOCAL
 138            o1 PREGO
 139            o2 PREGO
 140          ENTRY
 141   1        r := newinst(op, size)
 142   2        o1 := regopnd(reg)
 143   3        o2 := newopnd(MX)
 144   4        setopreg(o2, ireg)
 145   5        setoprel(PADRO o2, TPROG, adr)
 146   6        setopnd(r, 1, POPND o1)
 147   7        setopnd(r, 2, POPND o2)
 148   8      END instrpx
 149        
 150        GLOBAL
 151        
 152          ! op reg,address(ireg) !
 153          instrdx PROCEDURE (op BYTE, size BYTE, reg BYTE, adr WORD, ireg BYTE) RETURNS (r PINST)
 154          LOCAL
 155            o1 PREGO
 156            o2 PREGO
 157          ENTRY
 158   1        r := newinst(op, size)
 159   2        o1 := regopnd(reg)
 160   3        o2 := newopnd(MX)
 161   4        setopreg(o2, ireg)
 162   5        setoprel(PADRO o2, TDATA, adr)
 163   6        setopnd(r, 1, POPND o1)
 164   7        setopnd(r, 2, POPND o2)
 165   8      END instrdx
 166        
 167          ! op cc,@reg !
 168          instjp PROCEDURE (op BYTE, size BYTE, cc WORD, reg BYTE) RETURNS (r PINST)
 169          LOCAL
 170            o1 PREGO
 171            o2 PREGO
 172          ENTRY
 173   1        r := newinst(op, size)
 174   2        o1 := newopnd(MCC)
 175   3        setopabs(PADRO o1, TABS, cc)
 176   4        o2 := newopnd(MIR)
 177   5        setopreg(o2, reg)
 178   6        setopnd(r, 1, POPND o1)
 179   7        setopnd(r, 2, POPND o2)
 180   8      END instjp
 181        
 182          instjr PROCEDURE (op BYTE, size BYTE, cc WORD, dist WORD) RETURNS (r PINST)
 183          LOCAL
 184            o1 PREGO
 185            o2 PREGO
 186          ENTRY
 187   1        r := newinst(op, size)
 188   2        o1 := newopnd(MCC)
 189   3        setopabs(PADRO o1, TABS, cc)
 190   4        o2 := newopnd(MRA)
 191   5        setopabs(PADRO o2, TABS, dist)
 192   6        setopnd(r, 1, POPND o1)
 193   7        setopnd(r, 2, POPND o2)
 194   8      END instjr
 195        
 196        END createinst
