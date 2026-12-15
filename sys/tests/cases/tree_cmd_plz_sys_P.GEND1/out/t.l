plzsys 0.00                              
   1        ! P.GEND1.p: /usr/bin/plzsys 0x0030..0x0838 (PLZ/SYS), its data 0x0036..0x00dc: the data sections and the head of the
   2          Z code file: a record is collected in recbuf and written by putrec; runs of equal bytes or words (a list with ...)
   3          become one record !
   4        
   5        gend1 MODULE
   6        
   7        CONSTANT
   8          U80 := 0
   9          U8000S := 1
  10        
  11        TYPE
  12          PB ^BYTE
  13          POBJ ^OBJ
  14          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  15        
  16        EXTERNAL
  17          setcodes PROCEDURE
  18          errorp PROCEDURE (BYTE)
  19          empty3 PROCEDURE
  20          put PROCEDURE (BYTE PB WORD)
  21          machine BYTE
  22          debug BYTE
  23          luz BYTE
  24          tpointer POBJ
  25          ident PB
  26        
  27        INTERNAL
  28          sccsid ARRAY [* BYTE] := '@[$]P.GEND1.p%T1.1 11/05/81 09:57:19 - 87wega3.2c.%00'
  29        
  30        GLOBAL
  31          rcglobal BYTE := 5  ! the record codes: of a GLOBAL name (setcodes: other ones for the Z80) !
  32          rcextern BYTE := 7  ! of an EXTERNAL name !
  33          rcintern BYTE := %0A  ! of the module and of the line numbers !
  34          rcdebug BYTE := %0B  ! of a debugger symbol !
  35        
  36        INTERNAL
  37          modhead ARRAY [9 BYTE] := [%FD 0 9 0 ...]  ! U80: the head of the module !
  38          moddebug BYTE  ! 1 with debugger records !
  39          y0076 ARRAY [6 BYTE]
  40          runkind BYTE := 5  ! the open run: 1 bytes, 2 words, 3 space, 5 none !
  41          runval WORD
  42          runcnt WORD
  43          datapos WORD  ! the offset in the data section !
  44          zpos WORD  ! the position in the Z code file !
  45        
  46        GLOBAL
  47          lenpos WORD  ! the places filled in at the end (finish): the size of code and data !
  48          tabpos WORD  ! the size of the procedure table !
  49          datlpos WORD  ! the size of the data !
  50          codlpos WORD  ! the size of the code !
  51        
  52        INTERNAL
  53          recbuf ARRAY [20 BYTE]
  54          recptr PB := #recbuf[0]
  55          reclen WORD
  56        
  57        GLOBAL
  58        
  59          ! Empties the record buffer. !
  60          recinit PROCEDURE
  61          ENTRY
  62   1        reclen := 0
  63   2        recptr := #recbuf[0]
  64   3      END recinit
  65        
  66          ! A byte into the record. !
  67          putb PROCEDURE (b BYTE)
  68          ENTRY
  69   1        recptr^ := b
  70   2        reclen += 1
  71   3        recptr := INC recptr
  72   4        zpos += 1
  73   5      END putb
  74        
  75          ! A word into the record, the high byte first. !
  76          putw PROCEDURE (w WORD)
  77          ENTRY
  78   1        putb(BYTE (w / %0100))
  79   2        putb(BYTE w)
  80   3      END putw
  81        
  82          ! Writes the record to the Z code file and empties it. !
  83          putrec PROCEDURE
  84          ENTRY
  85   1        put(luz, #recbuf[0], reclen)
  86   2        recinit
  87   3      END putrec
  88        
  89        INTERNAL
  90        
  91          ! Writes the record and keeps it (for repeated values). !
  92          writerec PROCEDURE
  93          ENTRY
  94   1        put(luz, #recbuf[0], reclen)
  95   2      END writerec
  96        
  97          ! Writes the record and the characters of the current identifier. !
  98          putname PROCEDURE
  99          ENTRY
 100   1        putrec
 101   2        put(luz, INC ident, WORD ident^)
 102   3        zpos += WORD ident^
 103   4      END putname
 104        
 105          ! The name record of a section, the module name with _ and c (D data, P code, in the case of the module name);
 106            returns the position of its size. !
 107          putsect PROCEDURE (c BYTE) RETURNS (pos WORD)
 108          LOCAL
 109            p PB
 110          ENTRY
 111   1        putb(4)
 112   2        putb(ident^ + 5)
 113   3        putb(0)
 114   4        pos := zpos
 115   5        putw(0)
 116   6        putname
 117   7        putb(%5F)
 118   8        p := INC ident
 119   9        putb(c AND %DF OR p^ AND %20)
 120  10        putrec
 121  11      END putsect
 122        
 123        GLOBAL
 124        
 125          ! The head of the Z code file: U80 a fixed head; else the module with the two sections. !
 126          puthead PROCEDURE
 127          ENTRY
 128   1        empty3
 129   2        setcodes
 130   3        IF machine = U80 THEN
 131   4          IF debug = 1 THEN moddebug := 1 FI
 132   6          put(luz, #modhead[0], %10)
 133            ELSE
 134   7          datapos := 0
 135   8          IF machine = U8000S THEN
 136   9            putb(1)
 137  10            putb(ident^ + 4)
 138  11            putw(0)
 139              ELSE
 140  12            putb(2)
 141  13            putb(ident^ + 2)
 142              FI
 143  14          lenpos := zpos
 144  15          putw(0)
 145  16          putname
 146  17          putb(%0C)
 147  18          putb(7)
 148  19          putb(%8F)
 149  20          putb(1)
 150  21          tabpos := zpos
 151  22          putw(0)
 152  23          IF debug = 1 THEN
 153  24            putb(1)
 154              ELSE
 155  25            putb(0)
 156              FI
 157  26          putb(%0A)
 158  27          putb(1)
 159  28          datlpos := putsect(%44)
 160  29          codlpos := putsect(%50)
 161  30          putb(%0D)
 162  31          putb(0)
 163  32          putb(%0F)
 164  33          putb(0)
 165            FI
 166  34        putb(rcintern)
 167  35        putb(ident^ + 7)
 168  36        putw(0)
 169  37        putw(0)
 170  38        putb(0)
 171  39        putw(%2F)
 172  40        putname
 173  41      END puthead
 174        
 175          ! Writes the open run as a record: one or runcnt bytes, words, or space. !
 176          flushrun PROCEDURE
 177          ENTRY
 178   1        IF runcnt <> 0 THEN
 179   2          IF runkind
 180              CASE 1 THEN
 181   3            IF machine = U80 THEN
 182   4              IF runcnt > 1 THEN
 183   5                putb(2)
 184   6                putb(BYTE runcnt)
 185                  ELSE
 186   7                putb(0)
 187                  FI
 188                ELSE
 189   8              IF runcnt > 1 THEN
 190   9                putb(%40)
 191  10                putb(BYTE runcnt)
 192                  FI
 193  11              putb(%20)
 194                FI
 195  12            putb(BYTE runval)
 196              CASE 2 THEN
 197  13            IF machine = U80 THEN
 198  14              IF runcnt > 1 THEN
 199  15                putb(4)
 200  16                putb(BYTE runcnt)
 201                  ELSE
 202  17                putb(3)
 203                  FI
 204                ELSE
 205  18              IF runcnt > 1 THEN
 206  19                putb(%40)
 207  20                putb(BYTE runcnt)
 208                  FI
 209  21              putb(%21)
 210                FI
 211  22            putw(runval)
 212              CASE 4 THEN
 213              CASE 3 THEN
 214  23            IF machine = U80 THEN
 215  24              putb(5)
 216  25              putw(runcnt)
 217                ELSE
 218  26              putb(%10)
 219  27              putw(datapos)
 220                FI
 221              CASE 5 THEN
 222  28            RETURN
 223              ELSE
 224  29            errorp(249)
 225              FI
 226  30          putrec
 227  31          runkind := 5
 228            FI
 229  32      END flushrun
 230        
 231        INTERNAL
 232        
 233          ! Writes a run of %FF or more in pieces of %FF. !
 234          splitrun PROCEDURE
 235          LOCAL
 236            n WORD
 237            kind BYTE
 238          ENTRY
 239   1        IF runcnt >= %FF THEN
 240   2          n := runcnt
 241   3          kind := runkind
 242   4          runcnt := %FF
 243              DO
 244   5            IF n < %FF THEN EXIT FI
 245   6            flushrun
 246   7            runkind := kind
 247   8            n -= %FF
 248              OD
 249   9          runcnt := n
 250  10          IF runcnt = 0 THEN runkind := 5 FI
 251            FI
 252  12      END splitrun
 253        
 254        GLOBAL
 255        
 256          ! n times an address as initial value: kind 0 1 data of this module, 2 external (base the number of the external). !
 257          dataaddr PROCEDURE (base WORD, off WORD, kind BYTE, n WORD)
 258          LOCAL
 259            adr WORD
 260          ENTRY
 261   1        empty3
 262   2        flushrun
 263   3        adr := base + off
 264   4        IF machine <> U80 THEN
 265   5          IF kind
 266              CASE 0 1 THEN
 267   6            IF machine = U8000S THEN
 268   7              putb(%25)
 269   8              putb(0)
 270                ELSE
 271   9              putb(%43)
 272  10              putb(%21)
 273                FI
 274  11            putw(adr)
 275              CASE 2 THEN
 276  12            IF off <> 0 THEN
 277  13              putb(%45)
 278  14              putw(off)
 279                FI
 280  15            putb(%23)
 281  16            putw(base)
 282              ELSE
 283  17            errorp(248)
 284              FI
 285            ELSE
 286  18          IF kind
 287              CASE 0 1 THEN
 288  19            putb(6)
 289  20            putw(adr)
 290              CASE 2 THEN
 291  21            putb(7)
 292  22            putw(base)
 293  23            putw(off)
 294              ELSE
 295  24            errorp(248)
 296              FI
 297            FI
 298  25        datapos += tpointer^.val * n
 299            DO
 300  26          IF n = 0 THEN EXIT FI
 301  27          n -= 1
 302  28          writerec
 303            OD
 304  29        recinit
 305  30      END dataaddr
 306        
 307          ! n bytes of data without a value. !
 308          dataspace PROCEDURE (n WORD)
 309          ENTRY
 310   1        empty3
 311   2        IF n <> 0 THEN
 312   3          IF runkind = 3 THEN
 313   4            runcnt += n
 314              ELSE
 315   5            flushrun
 316   6            runkind := 3
 317   7            runcnt := n
 318              FI
 319   8          datapos += n
 320            FI
 321   9      END dataspace
 322        
 323          ! n bytes of the value b. !
 324          databyte PROCEDURE (b BYTE, n WORD)
 325          ENTRY
 326   1        empty3
 327   2        IF n <> 0 THEN
 328   3          IF runkind = 1 ANDIF WORD b = runval THEN
 329   4            runcnt += n
 330              ELSE
 331   5            flushrun
 332   6            runkind := 1
 333   7            runval := WORD b
 334   8            runcnt := n
 335              FI
 336   9          splitrun
 337  10          datapos += n
 338            FI
 339  11      END databyte
 340        
 341          ! n words of the value w. !
 342          dataword PROCEDURE (w WORD, n WORD)
 343          ENTRY
 344   1        empty3
 345   2        IF n <> 0 THEN
 346   3          IF runkind = 2 ANDIF runval = w THEN
 347   4            runcnt += n
 348              ELSE
 349   5            flushrun
 350   6            runkind := 2
 351   7            runval := w
 352   8            runcnt := n
 353              FI
 354   9          splitrun
 355  10          datapos += n * 2
 356            FI
 357  11      END dataword
 358        
 359          ! A long, the words in the order of the machine. !
 360          datalong PROCEDURE (hi WORD, lo WORD)
 361          ENTRY
 362   1        IF machine = U80 THEN
 363   2          dataword(lo, 1)
 364   3          dataword(hi, 1)
 365            ELSE
 366   4          dataword(hi, 1)
 367   5          dataword(lo, 1)
 368            FI
 369   6      END datalong
 370        
 371          ! The last value once more for n bytes (... in a list). !
 372          datarep PROCEDURE (n WORD)
 373          ENTRY
 374   1        IF runkind
 375            CASE 2 THEN
 376   2          runcnt += n / 2
 377            CASE 1 3 THEN
 378   3          runcnt += n
 379            ELSE
 380   4          errorp(245)
 381            FI
 382   5        IF runkind <> 3 THEN splitrun FI
 383   7        datapos += n
 384   8      END datarep
 385        
 386          ! The current string as data. !
 387          datastring PROCEDURE
 388          ENTRY
 389   1        empty3
 390   2        flushrun
 391   3        IF machine = U80 THEN
 392   4          putb(1)
 393   5          putb(ident^)
 394            ELSE
 395   6          putb(%41)
 396   7          putb(ident^)
 397   8          putb(%20)
 398            FI
 399   9        putname
 400  10        datapos += WORD ident^
 401  11      END datastring
 402        
 403        END gend1
