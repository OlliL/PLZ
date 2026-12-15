plzsys 0.00                              
   1        ! Apply.p: /usr/lib/plzcg2 0x29f2..0x2f46 (PLZ/SYS), its data 0x60f0..0x61ea: an instruction into the temporary file;
   2          what it does to the notes of the registers !
   3        
   4        apply MODULE
   5        
   6        CONSTANT
   7          IADD := 0
   8          TNONE := 0
   9          IAND := 1
  10          MIMM := 1
  11          SBYTE := 1
  12          TABS := 1
  13          IBIT := 2
  14          MREG := 2
  15          ICALL := 3
  16          MIR := 3
  17          ICLR := 4
  18          MDA := 4
  19          ICOM := 5
  20          MX := 5
  21          TLAB := 5
  22          ICP := 6
  23          MBA := 6
  24          ICPI := 7
  25          MBX := 7
  26          IDEC := 8
  27          MSTK := 8
  28          IDIV := 9
  29          MLAB := 9
  30          IEXTS := %0A
  31          IINC := %0B
  32          IJP := %0C
  33          MCC := %0C
  34          IJR := %0D
  35          ILD := %0E
  36          ILDA := %0F
  37          ILDRI := %10
  38          ILDI := %11
  39          ILDK := %12
  40          ILDM := %13
  41          IMULT := %14
  42          INEG := %15
  43          INOP := %16
  44          IOR := %17
  45          IPOP := %18
  46          IPUSH := %19
  47          IPUSHI := %1A
  48          IRET := %1B
  49          ISLA := %1C
  50          ISLL := %1D
  51          ISRA := %1E
  52          ISRL := %1F
  53          IST := %20
  54          ISTI := %21
  55          ISTM := %22
  56          ISUB := %23
  57          ITEST := %24
  58          IXOR := %25
  59          ICPIR := %26
  60          ISJP := %27
  61          ICASE := %28
  62          ILABEL := %29
  63          IDJNZ := %2A
  64          ILDIR := %2B
  65          ICPSIR := %2C
  66          ISTMT := %2D
  67          ISTMS := %33
  68          ILDMS := %34
  69        
  70        TYPE
  71          PDESC ^DESC
  72          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  73        
  74        EXTERNAL
  75          puttb PROCEDURE (BYTE)
  76          puttw PROCEDURE (WORD)
  77          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  78          dtag PROCEDURE (PDESC) RETURNS (BYTE)
  79          doff PROCEDURE (PDESC) RETURNS (WORD)
  80          dbase PROCEDURE (PDESC) RETURNS (WORD)
  81          dreg PROCEDURE (PDESC) RETURNS (WORD)
  82          dindex PROCEDURE (PDESC) RETURNS (WORD)
  83          datag PROCEDURE (PDESC) RETURNS (BYTE)
  84          dval PROCEDURE (PDESC) RETURNS (WORD)
  85          fixbx PROCEDURE (PDESC)
  86          markproc PROCEDURE (WORD)
  87          regnum PROCEDURE (WORD) RETURNS (BYTE)
  88          forgetall PROCEDURE
  89          remember PROCEDURE (WORD PDESC)
  90          forgetreg PROCEDURE (WORD)
  91          forgetvar PROCEDURE (PDESC)
  92        
  93        INTERNAL
  94          sccsid ARRAY [* BYTE] := '@[$]Apply.p%T1.1 11/05/81 12:04:27 - 87wega3.2c.%00'
  95        
  96        INTERNAL
  97        
  98          ! After the instruction: which registers no longer hold what is noted. !
  99          effects PROCEDURE (op BYTE, o1 PDESC, o2 PDESC, o3 PDESC, o4 PDESC)
 100          ENTRY
 101   1        IF op
 102            CASE IADD IAND IDIV IMULT IOR ISUB IXOR IEXTS ISLA ISLL ISRA ISRL THEN
 103   2          forgetreg(dreg(o1))
 104            CASE ICLR ICOM IDEC IINC INEG ITEST THEN
 105   3          IF dmode(o1) = MREG THEN
 106   4            forgetreg(dreg(o1))
 107              ELSE
 108   5            forgetvar(o1)
 109              FI
 110            CASE ILABEL ICALL IRET THEN
 111   6          forgetall
 112            CASE IBIT ICP ICPI IJP IJR INOP ICASE ISTMT THEN
 113            CASE ILD THEN
 114   7          forgetreg(dreg(o1))
 115   8          remember(dreg(o1), o2)
 116            CASE ILDA ILDRI ILDI ILDK THEN
 117   9          forgetreg(dreg(o1))
 118            CASE ISTI THEN
 119  10          forgetvar(o1)
 120            CASE ILDM THEN
 121  11          forgetall
 122            CASE ISTM THEN
 123  12          forgetall
 124            CASE IPOP THEN
 125  13          forgetreg(dreg(o1))
 126            CASE IPUSH IPUSHI THEN
 127            CASE IST THEN
 128  14          forgetvar(o1)
 129  15          remember(dreg(o2), o1)
 130            CASE ICPIR THEN
 131  16          forgetreg(dbase(o2))
 132  17          forgetreg(dreg(o3))
 133            CASE ISJP THEN
 134  18          forgetreg(dreg(o1))
 135  19          forgetreg(dbase(o2))
 136  20          forgetreg(dreg(o3))
 137            CASE IDJNZ THEN
 138  21          forgetreg(dreg(o1))
 139            CASE ILDIR ICPSIR THEN
 140  22          forgetreg(dbase(o1))
 141  23          forgetreg(dbase(o2))
 142  24          forgetreg(dreg(o3))
 143            ELSE
 144  25          forgetall
 145            FI
 146  26      END effects
 147        
 148          putvalue PROCEDURE (o PDESC)
 149          LOCAL
 150            tag BYTE
 151            base WORD
 152          ENTRY
 153   1        tag := dtag(o)
 154   2        puttb(tag)
 155   3        IF tag <> TNONE THEN puttw(doff(o)) FI
 156   5        base := 0
 157   6        IF datag(o)
 158            CASE TABS THEN
 159   7          puttb(1)
 160   8          puttw(dval(o) + base)
 161            CASE TLAB THEN
 162   9          puttb(5)
 163  10          puttw(dval(o))
 164            ELSE
 165  11          IF base <> 0 THEN
 166  12            puttb(1)
 167  13            puttw(base)
 168              ELSE
 169  14            puttb(0)
 170              FI
 171            FI
 172  15      END putvalue
 173        
 174          putopnd PROCEDURE (o PDESC)
 175          LOCAL
 176            mode BYTE
 177          ENTRY
 178   1        IF o <> NIL THEN
 179   2          mode := dmode(o)
 180   3          IF mode = MSTK THEN mode := MIR FI
 181   5          puttb(mode)
 182   6          IF mode
 183              CASE MIR MBA MBX THEN
 184   7            puttb(regnum(dbase(o)))
 185              FI
 186   8          IF mode
 187              CASE MREG THEN
 188   9            puttb(regnum(dreg(o)))
 189              FI
 190  10          IF mode
 191              CASE MX MBX THEN
 192  11            puttb(regnum(dindex(o)))
 193              FI
 194  12          IF mode
 195              CASE MIMM MDA MX MBA MLAB MCC THEN
 196  13            putvalue(o)
 197              FI
 198            FI
 199  14      END putopnd
 200        
 201          ! R8 .. R15 changed: the procedure saves them. !
 202          markused PROCEDURE (op BYTE, o PDESC, size BYTE)
 203          ENTRY
 204   1        IF op <> ISTMS ANDIF op <> ILDMS ANDIF dmode(o) = MREG ANDIF size <> SBYTE THEN markproc(dreg(o)) FI
 205   3      END markused
 206        
 207        GLOBAL
 208        
 209          ! The instruction op.size o1,o2. !
 210          gen2 PROCEDURE (op BYTE, size BYTE, o1 PDESC, o2 PDESC)
 211          ENTRY
 212   1        fixbx(o1)
 213   2        markused(op, o1, size)
 214   3        fixbx(o2)
 215   4        puttb(BYTE %FF)
 216   5        puttb(op)
 217   6        puttb(size)
 218   7        putopnd(o1)
 219   8        putopnd(o2)
 220   9        effects(op, o1, o2, NIL, NIL)
 221  10      END gen2
 222        
 223          gen4 PROCEDURE (op BYTE, size BYTE, o1 PDESC, o2 PDESC, o3 PDESC, o4 PDESC)
 224          ENTRY
 225   1        fixbx(o1)
 226   2        markused(op, o1, size)
 227   3        fixbx(o2)
 228   4        fixbx(o3)
 229   5        fixbx(o4)
 230   6        puttb(BYTE %FF)
 231   7        puttb(op)
 232   8        puttb(size)
 233   9        putopnd(o1)
 234  10        putopnd(o2)
 235  11        putopnd(o3)
 236  12        putopnd(o4)
 237  13        effects(op, o1, o2, o3, o4)
 238  14      END gen4
 239        
 240          ! Without a change of the notes (entry, parameters). !
 241          gen2raw PROCEDURE (op BYTE, size BYTE, o1 PDESC, o2 PDESC)
 242          ENTRY
 243   1        fixbx(o1)
 244   2        markused(op, o1, size)
 245   3        fixbx(o2)
 246   4        puttb(BYTE %FF)
 247   5        puttb(op)
 248   6        puttb(size)
 249   7        putopnd(o1)
 250   8        putopnd(o2)
 251   9      END gen2raw
 252        
 253          gen4raw PROCEDURE (op BYTE, size BYTE, o1 PDESC, o2 PDESC, o3 PDESC, o4 PDESC)
 254          ENTRY
 255   1        fixbx(o1)
 256   2        markused(op, o1, size)
 257   3        fixbx(o2)
 258   4        fixbx(o3)
 259   5        fixbx(o4)
 260   6        puttb(BYTE %FF)
 261   7        puttb(op)
 262   8        puttb(size)
 263   9        putopnd(o1)
 264  10        putopnd(o2)
 265  11        putopnd(o3)
 266  12        putopnd(o4)
 267  13      END gen4raw
 268        
 269        END apply
