plzsys 0.00                              
   1        ! Augment.p: /usr/lib/plzcg2 0x2f46..0x3472 (PLZ/SYS), its data 0x61ea..0x62e6: the registers of an operand; the
   2          registers saved around a call !
   3        
   4        augment MODULE
   5        
   6        CONSTANT
   7          WREG := 0
   8          LUTTY := 2
   9          MREG := 2
  10          MIR := 3
  11          SWORD := 3
  12          MX := 5
  13          MBA := 6
  14          MBX := 7
  15          SLONG := 7
  16          IPOP := %18
  17          IPUSH := %19
  18          RHIHALF := %30
  19          RLOHALF := %40
  20        
  21        TYPE
  22          PB ^BYTE
  23          PDESC ^DESC
  24          DESC RECORD [mem BYTE mode BYTE size BYTE tag BYTE off WORD base WORD reg WORD atag BYTE val WORD next WORD]
  25          PSPEC ^SPEC
  26          SPEC RECORD [want BYTE size BYTE min BYTE byter BYTE not0 BYTE reg WORD off WORD len WORD base WORD next WORD]
  27        
  28        EXTERNAL
  29          puttb PROCEDURE (BYTE)
  30          putstr PROCEDURE (BYTE PB)
  31          gen2 PROCEDURE (BYTE BYTE PDESC PDESC)
  32          coerce PROCEDURE (PDESC PSPEC) RETURNS (PDESC)
  33          dmode PROCEDURE (PDESC) RETURNS (BYTE)
  34          dbase PROCEDURE (PDESC) RETURNS (WORD)
  35          dreg PROCEDURE (PDESC) RETURNS (WORD)
  36          dindex PROCEDURE (PDESC) RETURNS (WORD)
  37          setreg PROCEDURE (PDESC WORD)
  38          newdesc PROCEDURE (BYTE BYTE) RETURNS (PDESC)
  39          freedesc PROCEDURE (PDESC)
  40          pushregs PROCEDURE
  41          popregs PROCEDURE
  42          newregs PROCEDURE
  43          noregs PROCEDURE RETURNS (BYTE)
  44          isfreereg PROCEDURE (WORD) RETURNS (BYTE)
  45          usereg PROCEDURE (WORD BYTE)
  46          related PROCEDURE (WORD BYTE) RETURNS (WORD)
  47          newspec PROCEDURE (BYTE BYTE BYTE BYTE BYTE) RETURNS (PSPEC)
  48          freespec PROCEDURE (PSPEC)
  49          ssize PROCEDURE (PSPEC) RETURNS (BYTE)
  50          smin PROCEDURE (PSPEC) RETURNS (BYTE)
  51          sbyter PROCEDURE (PSPEC) RETURNS (BYTE)
  52          snot0 PROCEDURE (PSPEC) RETURNS (BYTE)
  53          adddepth PROCEDURE (INTEGER)
  54          segment BYTE
  55          optdebug BYTE
  56          dstack DESC
  57        
  58        INTERNAL
  59          sccsid ARRAY [* BYTE] := '@[$]Augment.p%T1.1 11/05/81 12:05:07 - 87wega3.2c.%00'
  60          tsave1 ARRAY [* BYTE] := 'SavePair calls DescC%R%00'
  61          tsave2 ARRAY [* BYTE] := 'SavePair calls DescC%R%00'
  62          tsave3 ARRAY [* BYTE] := 'SavePair calls DescC%R%00'
  63          trest1 ARRAY [* BYTE] := 'RestorePair calls DescC%R%00'
  64          trest2 ARRAY [* BYTE] := 'RestorePair calls DescC%R%00'
  65          trest3 ARRAY [* BYTE] := 'RestorePair calls DescC%R%00%00'
  66        
  67        GLOBAL
  68        
  69          putend PROCEDURE
  70          ENTRY
  71   1        puttb(%FD)
  72   2      END putend
  73        
  74          putstart PROCEDURE
  75          ENTRY
  76   1        puttb(segment)
  77   2      END putstart
  78        
  79          ! The registers of o are taken. !
  80          usedesc PROCEDURE (o PDESC)
  81          ENTRY
  82   1        IF o <> NIL THEN
  83   2          IF dmode(o)
  84              CASE MREG THEN
  85   3            usereg(dreg(o), 0)
  86              FI
  87   4          IF dmode(o)
  88              CASE MX MBX THEN
  89   5            usereg(dindex(o), 0)
  90              FI
  91   6          IF dmode(o)
  92              CASE MIR MBA MBX THEN
  93   7            usereg(dbase(o), 0)
  94              FI
  95            FI
  96   8      END usedesc
  97        
  98        INTERNAL
  99        
 100          ! PUSH of those in use. !
 101          savepair PROCEDURE (r WORD)
 102          LOCAL
 103            hi WORD
 104            lo WORD
 105            o PDESC
 106          ENTRY
 107   1        hi := related(r, RHIHALF)
 108   2        lo := related(r, RLOHALF)
 109   3        IF isfreereg(hi) + isfreereg(lo) * 2
 110            CASE 0 THEN
 111   4          IF optdebug = 1 THEN putstr(LUTTY, #tsave1[0]) FI
 112   6          o := newdesc(MREG, SLONG)
 113   7          setreg(o, r)
 114   8          gen2(IPUSH, SLONG, #dstack, o)
 115   9          adddepth(4)
 116            CASE 1 THEN
 117  10          IF optdebug = 1 THEN putstr(LUTTY, #tsave2[0]) FI
 118  12          o := newdesc(MREG, SWORD)
 119  13          setreg(o, lo)
 120  14          gen2(IPUSH, SWORD, #dstack, o)
 121  15          adddepth(2)
 122            CASE 2 THEN
 123  16          IF optdebug = 1 THEN putstr(LUTTY, #tsave3[0]) FI
 124  18          o := newdesc(MREG, SWORD)
 125  19          setreg(o, hi)
 126  20          gen2(IPUSH, SWORD, #dstack, o)
 127  21          adddepth(2)
 128            CASE 3 THEN
 129  22          o := NIL
 130            FI
 131  23        freedesc(o)
 132  24      END savepair
 133        
 134          restpair PROCEDURE (r WORD)
 135          LOCAL
 136            hi WORD
 137            lo WORD
 138            o PDESC
 139          ENTRY
 140   1        hi := related(r, RHIHALF)
 141   2        lo := related(r, RLOHALF)
 142   3        IF isfreereg(hi) + isfreereg(lo) * 2
 143            CASE 0 THEN
 144   4          IF optdebug = 1 THEN putstr(LUTTY, #trest1[0]) FI
 145   6          o := newdesc(MREG, SLONG)
 146   7          setreg(o, r)
 147   8          gen2(IPOP, SLONG, o, #dstack)
 148   9          adddepth(-4)
 149            CASE 1 THEN
 150  10          IF optdebug = 1 THEN putstr(LUTTY, #trest2[0]) FI
 151  12          o := newdesc(MREG, SWORD)
 152  13          setreg(o, lo)
 153  14          gen2(IPOP, SWORD, o, #dstack)
 154  15          adddepth(-2)
 155            CASE 2 THEN
 156  16          IF optdebug = 1 THEN putstr(LUTTY, #trest3[0]) FI
 157  18          o := newdesc(MREG, SWORD)
 158  19          setreg(o, hi)
 159  20          gen2(IPOP, SWORD, o, #dstack)
 160  21          adddepth(-2)
 161            CASE 3 THEN
 162  22          o := NIL
 163            FI
 164  23        freedesc(o)
 165  24      END restpair
 166        
 167        GLOBAL
 168        
 169          ! R0 .. R11 in use onto the stack. !
 170          saveregs PROCEDURE
 171          LOCAL
 172            r WORD
 173          ENTRY
 174   1        r := 8
 175            DO
 176   2          IF isfreereg(r) = 0 THEN
 177   3            savepair(related(r, RHIHALF))
 178   4            savepair(related(r, RLOHALF))
 179              FI
 180   5          IF r = %0208 THEN EXIT FI
 181   6          r += %0100
 182            OD
 183   7        IF segment = 0 THEN savepair(related(%0308, RHIHALF)) FI
 184   9        newregs
 185  10      END saveregs
 186        
 187          ! The result o of the call out of the way, the registers back. !
 188          restregs PROCEDURE (s PSPEC, o PDESC) RETURNS (r PDESC)
 189          LOCAL
 190            g WORD
 191            s2 PSPEC
 192          ENTRY
 193   1        popregs
 194   2        IF noregs = 1 THEN
 195   3          r := o
 196            ELSE
 197   4          s2 := newspec(WREG, ssize(s), smin(s), sbyter(s), snot0(s))
 198   5          IF dmode(o) <> MREG THEN
 199   6            pushregs
 200   7            r := coerce(o, s2)
 201   8            popregs
 202              ELSE
 203   9            r := o
 204              FI
 205  10          IF segment = 0 THEN restpair(related(%0308, RHIHALF)) FI
 206  12          g := %0208
 207              DO
 208  13            IF isfreereg(g) = 0 THEN
 209  14              restpair(related(g, RLOHALF))
 210  15              restpair(related(g, RHIHALF))
 211                FI
 212  16            IF g = 8 THEN EXIT FI
 213  17            g -= %0100
 214              OD
 215  18          freespec(s2)
 216            FI
 217  19      END restregs
 218        
 219        END augment
