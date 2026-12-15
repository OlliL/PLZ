plzsys 0.00                              
   1        ! MachCode1.p: /usr/lib/plzcg3 0x58fe..0x633a (PLZ/SYS), its data 0x6a5e..0x6d04: the words of an instruction by its
   2          form !
   3        
   4        machcode1 MODULE
   5        
   6        CONSTANT
   7          MIMM := 1
   8          SBYTE := 1
   9          MREG := 2
  10          MIR := 3
  11          MDA := 4
  12          MX := 5
  13          MBA := 6
  14          MBX := 7
  15          MSX := %0D
  16          ISLA := %1C
  17          ISLL := %1D
  18          ISTMT := %2D
  19        
  20        TYPE
  21          PB ^BYTE
  22          POPND ^OPND
  23          OPND RECORD [kind BYTE]
  24          PREGO ^REGO
  25          REGO RECORD [kind BYTE reg BYTE]
  26          PADRO ^ADRO
  27          ADRO RECORD [kind BYTE tag BYTE off WORD atag BYTE val WORD]
  28        
  29        EXTERNAL
  30          badform PROCEDURE (PB)
  31          opkind PROCEDURE (PADRO) RETURNS (BYTE)
  32          opreg PROCEDURE (PREGO) RETURNS (BYTE)
  33          oprelof PROCEDURE (PADRO) RETURNS (WORD)
  34          opabsval PROCEDURE (PADRO) RETURNS (WORD)
  35          checkmax PROCEDURE (WORD WORD PB)
  36          regbits PROCEDURE (PREGO) RETURNS (WORD)
  37          addrfin PROCEDURE (BYTE PREGO)
  38          getbin PROCEDURE (BYTE BYTE) RETURNS (BYTE WORD)
  39          modeof PROCEDURE (PREGO PB) RETURNS (WORD)
  40          putcw PROCEDURE (WORD)
  41        
  42        INTERNAL
  43          sccsid ARRAY [* BYTE] := '@[$]MachCode1.p%T1.1 11/05/81 12:42:54 - 87wega3.2c.%00'
  44          tf1 ARRAY [* BYTE] := 'Fmt1:invalid mode%00'
  45          tf2 ARRAY [* BYTE] := 'Fmt2:invalid mode%00'
  46          tf3 ARRAY [* BYTE] := 'Fmt3:val>16%00'
  47          tf3b ARRAY [* BYTE] := 'Fmt3:invalid mode%00'
  48          tf5 ARRAY [* BYTE] := 'Fmt5: val>15%00'
  49          tf5b ARRAY [* BYTE] := 'Fmt5:invalid mode%00'
  50          tf6 ARRAY [* BYTE] := 'Fmt6:invalid mode%00'
  51          tf7 ARRAY [* BYTE] := 'Fmt7:invalid mode%00'
  52          tf8 ARRAY [* BYTE] := 'Fmt8:RA>256%00'
  53          tf10 ARRAY [* BYTE] := 'Fmt10:invalid mode%00'
  54          tf11 ARRAY [* BYTE] := 'Fmt11:invalid mode%00'
  55          tf12 ARRAY [* BYTE] := 'Fmt12:eek%00'
  56          tf12b ARRAY [* BYTE] := 'Fmt12:opr2 illegal mode%00'
  57          tform1 ARRAY [* BYTE] := 'FormCode:illegal instruction%00'
  58          tf13 ARRAY [* BYTE] := 'Fmt13:eek%00'
  59          tf13b ARRAY [* BYTE] := 'Fmt13:opr1 illegal mode%00'
  60          tf14 ARRAY [* BYTE] := 'Fmt14%00'
  61          tf14b ARRAY [* BYTE] := 'Fmt24:Val>255%00'
  62          tf17 ARRAY [* BYTE] := 'Fmt17:Val>15%00'
  63          tf18 ARRAY [* BYTE] := 'Fmt18:bad mode%00'
  64          tf19 ARRAY [* BYTE] := 'Fmt19:bad mode%00'
  65          tf19b ARRAY [* BYTE] := 'Fmt19:bad mode%00'
  66          tf20 ARRAY [* BYTE] := 'Fmt20:bad mode%00'
  67          tf24 ARRAY [* BYTE] := 'Fmt24:bad mode%00'
  68          tf24b ARRAY [* BYTE] := 'Fmt24:Val>255%00'
  69          tform2 ARRAY [* BYTE] := 'FormCode:illegal instruction%00'
  70          tform3 ARRAY [* BYTE] := 'FormCode:illegal instruction%00'
  71        
  72        GLOBAL
  73        
  74          forms1 PROCEDURE (op BYTE, form BYTE, size BYTE, code WORD, o1 PREGO, o2 PADRO, o3 POPND, o4 POPND)
  75          LOCAL
  76            r BYTE
  77            u1 BYTE
  78            f2 BYTE
  79            n WORD
  80            bits WORD
  81          ENTRY
  82   1        IF form
  83            CASE 1 THEN
  84   2          bits := modeof(PREGO o2, #tf1[0])
  85   3          putcw(WORD opreg(o1) OR code OR regbits(PREGO o2) * %10 OR bits)
  86   4          addrfin(size, PREGO o2)
  87            CASE 2 THEN
  88   5          bits := modeof(o1, #tf2[0])
  89   6          putcw(regbits(o1) * %10 OR code OR bits)
  90   7          addrfin(size, o1)
  91            CASE 3 THEN
  92   8          n := opabsval(o2) + oprelof(o2)
  93   9          IF n > %10 THEN badform(#tf3[0]) FI
  94  11          bits := modeof(o1, #tf3b[0])
  95  12          putcw(regbits(o1) * %10 OR code OR bits OR (n - 1))
  96  13          addrfin(size, o1)
  97            CASE 4 THEN
  98  14          putcw(WORD (opreg(o1) * %10) OR code)
  99  15          IF op = ISLL ORIF op = ISLA THEN
 100  16            putcw(opabsval(o2))
 101              ELSE
 102  17            putcw(-opabsval(o2))
 103              FI
 104            CASE 5 THEN
 105  18          checkmax(opabsval(o2), %0F, #tf5[0])
 106  19          bits := modeof(o1, #tf5b[0])
 107  20          putcw(regbits(o1) * %10 OR code OR opabsval(o2) OR bits)
 108  21          addrfin(size, o1)
 109            CASE 6 THEN
 110  22          bits := modeof(o1, #tf6[0])
 111  23          putcw(regbits(o1) * %10 OR code OR bits)
 112  24          addrfin(size, o1)
 113            CASE 7 THEN
 114  25          bits := modeof(PREGO o2, #tf7[0])
 115  26          putcw(regbits(PREGO o2) * %10 OR code OR opabsval(PADRO o1) OR bits)
 116  27          addrfin(size, PREGO o2)
 117            CASE 8 THEN
 118  28          checkmax(opabsval(o2), %0100, #tf8[0])
 119  29          putcw(opabsval(PADRO o1) * %0100 OR code OR opabsval(o2))
 120            CASE 9 THEN
 121  30          putcw(opabsval(PADRO o1) OR code)
 122            CASE %0A THEN
 123  31          bits := modeof(PREGO o2, #tf10[0])
 124  32          r := opreg(o1)
 125  33          putcw(regbits(PREGO o2) OR (WORD r * %10 OR code) OR bits)
 126  34          addrfin(size, PREGO o2)
 127            CASE %0B THEN
 128  35          bits := modeof(o1, #tf11[0])
 129  36          r := opreg(PREGO o2)
 130  37          putcw(regbits(o1) OR (WORD r * %10 OR code) OR bits)
 131  38          addrfin(size, o1)
 132            CASE %0C %10 THEN
 133  39          r := opreg(o1)
 134  40          IF opkind(o2)
 135              CASE MIMM MIR MDA MX MSX MREG THEN
 136  41            code := modeof(PREGO o2, #tf12[0]) OR code
 137              CASE MBA THEN
 138  42            f2, code := getbin(size, ISTMT)
 139              CASE MBX THEN
 140  43            f2, code := getbin(size, %2E)
 141              ELSE
 142  44            badform(#tf12b[0])
 143              FI
 144  45          putcw(regbits(PREGO o2) * %10 OR (WORD r OR code))
 145  46          addrfin(size, PREGO o2)
 146            ELSE
 147  47          badform(#tform1[0])
 148            FI
 149  48      END forms1
 150        
 151          forms2 PROCEDURE (op BYTE, form BYTE, size BYTE, code WORD, o1 PADRO, o2 PREGO, o3 PADRO, o4 POPND)
 152          LOCAL
 153            r BYTE
 154            u1 BYTE
 155            f2 BYTE
 156            n WORD
 157            u2 WORD
 158          ENTRY
 159   1        IF form
 160            CASE %0D THEN
 161   2          r := opreg(o2)
 162   3          IF opkind(o1)
 163              CASE MIR MDA MX MSX THEN
 164   4            code := modeof(PREGO o1, #tf13[0]) OR code
 165              CASE MBA THEN
 166   5            f2, code := getbin(size, %2F)
 167              CASE MBX THEN
 168   6            f2, code := getbin(size, %30)
 169              ELSE
 170   7            badform(#tf13b[0])
 171              FI
 172   8          putcw(regbits(PREGO o1) * %10 OR (WORD r OR code))
 173   9          addrfin(size, PREGO o1)
 174            CASE %0E THEN
 175  10          code := modeof(PREGO o1, #tf14[0]) OR code
 176  11          putcw(regbits(PREGO o1) * %10 OR code)
 177  12          addrfin(size, PREGO o1)
 178  13          n := opabsval(PADRO o2) + oprelof(PADRO o2)
 179  14          IF size = SBYTE THEN
 180  15            checkmax(n, %FF, #tf14b[0])
 181  16            n += n * %0100
 182              FI
 183  17          putcw(n)
 184            CASE %0F THEN
 185  18          r := opreg(PREGO o1)
 186  19          n := opabsval(PADRO o2) + oprelof(PADRO o2)
 187  20          putcw(WORD (r * %0100) OR code OR n)
 188            CASE %11 THEN
 189  21          r := opreg(PREGO o1)
 190  22          n := opabsval(PADRO o2) + oprelof(PADRO o2)
 191  23          checkmax(n, %0F, #tf17[0])
 192  24          putcw(code OR n OR WORD (r * %10))
 193            CASE %12 THEN
 194  25          r := opreg(PREGO o1)
 195  26          IF opkind(PADRO o2)
 196              CASE MDA MX MSX THEN
 197              CASE MBA THEN
 198  27            f2, code := getbin(size, %31)
 199              CASE MBX THEN
 200  28            f2, code := getbin(size, %32)
 201              ELSE
 202  29            badform(#tf18[0])
 203              FI
 204  30          putcw(regbits(o2) * %10 OR (WORD r OR code))
 205  31          addrfin(size, o2)
 206            CASE %13 THEN
 207  32          r := opreg(PREGO o1)
 208  33          n := opabsval(o3)
 209  34          putcw(regbits(o2) * %10 OR code OR modeof(o2, #tf19[0]))
 210  35          putcw(WORD r * %0100 + n)
 211  36          addrfin(size, o2)
 212            CASE %1D THEN
 213  37          r := opreg(o2)
 214  38          n := opabsval(o3)
 215  39          putcw(regbits(PREGO o1) * %10 OR code OR modeof(PREGO o1, #tf19b[0]))
 216  40          putcw(WORD r * %0100 + n)
 217  41          addrfin(size, PREGO o1)
 218            CASE %14 THEN
 219  42          r := opreg(o2)
 220  43          n := opabsval(o3)
 221  44          putcw(regbits(PREGO o1) * %10 OR code OR modeof(PREGO o1, #tf20[0]))
 222  45          putcw(WORD r * %0100 + n)
 223  46          addrfin(size, PREGO o1)
 224            CASE %15 THEN
 225  47          putcw(code)
 226            CASE %16 THEN
 227  48          putcw(WORD opreg(PREGO o1) * %10 OR code)
 228  49          putcw(opabsval(PADRO o2) + oprelof(PADRO o2))
 229            CASE %17 THEN
 230  50          putcw(WORD opreg(PREGO o1) * %10 OR code)
 231            CASE %18 THEN
 232  51          putcw(regbits(PREGO o1) * %10 OR code OR modeof(PREGO o1, #tf24[0]))
 233  52          addrfin(size, PREGO o1)
 234  53          n := opabsval(PADRO o2) + oprelof(PADRO o2)
 235  54          IF size = SBYTE THEN
 236  55            checkmax(n, %FF, #tf24b[0])
 237  56            n += n * %0100
 238              FI
 239  57          putcw(n)
 240            ELSE
 241  58          badform(#tform2[0])
 242            FI
 243  59      END forms2
 244        
 245          forms3 PROCEDURE (op BYTE, form BYTE, size BYTE, code WORD, o1 PREGO, o2 PREGO, o3 PREGO, o4 POPND)
 246          LOCAL
 247            u1 ARRAY [8 BYTE]
 248          ENTRY
 249   1        IF form
 250            CASE %19 THEN
 251   2          putcw(WORD opreg(o2) * %10 OR code)
 252   3          putcw(WORD opreg(o3) * %0100 OR WORD opreg(o1) * %10 OR opabsval(PADRO o4))
 253            CASE %1A THEN
 254   4          putcw(WORD opreg(o1) * %0100 OR code OR opabsval(PADRO o2))
 255            CASE %1B THEN
 256   5          putcw(WORD opreg(o2) * %10 OR code)
 257   6          putcw(WORD opreg(o3) * %0100 OR WORD opreg(o1) * %10)
 258            CASE %1C THEN
 259   7          putcw(WORD opreg(o2) * %10 OR code)
 260   8          putcw(WORD opreg(o3) * %0100 OR WORD opreg(o1) * %10 OR opabsval(PADRO o4))
 261            ELSE
 262   9          badform(#tform3[0])
 263            FI
 264  10      END forms3
 265        
 266        END machcode1
