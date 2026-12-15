plzsys 0.00                              
   1        ! P.GENP1.p: /usr/bin/plzsys 0x1604..0x1dc0 (PLZ/SYS), its data 0x0228..0x02ec: the buffer of the code, backup, the
   2          code of the left side of an assignment !
   3        
   4        genp1 MODULE
   5        
   6        CONSTANT
   7          U80 := 0
   8        
   9        TYPE
  10          PB ^BYTE
  11          PW ^WORD
  12        
  13        EXTERNAL
  14          msbfirst PROCEDURE (WORD) RETURNS (WORD)
  15          addline PROCEDURE (WORD WORD)
  16          putz PROCEDURE (BYTE)
  17          putzw PROCEDURE (WORD)
  18          store_opc PROCEDURE (BYTE WORD)
  19          fillchain PROCEDURE (WORD WORD)
  20          writecode PROCEDURE
  21          errorp PROCEDURE (BYTE)
  22          empty3 PROCEDURE
  23          put PROCEDURE (BYTE PB WORD)
  24          delstmt PROCEDURE (WORD WORD)
  25          puttext PROCEDURE (BYTE PB)
  26          putdec PROCEDURE (BYTE PB)
  27          subptr PROCEDURE (PB PB) RETURNS (WORD)
  28          trace PROCEDURE (BYTE)
  29          trace6 PROCEDURE (PB WORD WORD WORD PB WORD)
  30          stmt_num WORD
  31          opc1 BYTE
  32          opc2 BYTE
  33          opc3 BYTE
  34          rand1 WORD
  35          rand2 WORD
  36          rand3 WORD
  37          pc1 WORD
  38          pc2 WORD
  39          pc3 WORD
  40          ptr1 PB
  41          ptr2 PB
  42          ptr3 PB
  43          stmt0 WORD
  44          lin0 WORD
  45          pc WORD
  46          leftpc WORD
  47          file BYTE
  48          stmt1 WORD
  49          stmt2 WORD
  50          stmt3 WORD
  51          lin1 WORD
  52          lin2 WORD
  53          lin3 WORD
  54          uflpos BYTE
  55          prev_jp BYTE
  56          warned BYTE
  57          pjqp PW
  58          machine BYTE
  59          debug BYTE
  60          tracing BYTE
  61          codeptr PB
  62          casestk PB
  63          lhsbuf ARRAY [99 BYTE]
  64          codebuf ARRAY [1000 BYTE]
  65          codeend BYTE
  66          numwid BYTE
  67          lutrace BYTE
  68        
  69        INTERNAL
  70          sccsid ARRAY [* BYTE] := '@[$]P.GENP1.p%T1.1 11/05/81 10:17:02 - 87wega3.2c.%00'
  71          saveopc BYTE  ! the last code of the left side (endleft) !
  72          saverand WORD
  73          saveptr PB
  74          savepc WORD
  75        
  76        GLOBAL
  77          leftptr PB  ! the next place in lhsbuf !
  78          leftcnt WORD  ! the number of codes in lhsbuf !
  79        
  80        INTERNAL
  81          txnl1 ARRAY [2 BYTE] := [%0D %2F]
  82          txnl2 ARRAY [2 BYTE] := [%0D %2F]
  83          tx3 ARRAY [* BYTE] := '3:/'
  84          tx2 ARRAY [* BYTE] := '2:/'
  85          tx1 ARRAY [* BYTE] := '1:/'
  86          txstate ARRAY [* BYTE] := 'PC,FILE,UFLPOS,PREV_JP,PJQP^/'
  87          txlines ARRAY [* BYTE] := 'LIN2, LIN1, LIN0, STMT0, STMT_NUM/'
  88          txnl3 ARRAY [2 BYTE] := [%0D %2F]
  89          txbackup ARRAY [* BYTE] := 'Entering BACKUP/'
  90        
  91        INTERNAL
  92        
  93          ! Trace: the 8 bytes before p. !
  94          dumplast PROCEDURE (p PB)
  95          LOCAL
  96            i BYTE
  97            wid BYTE
  98          ENTRY
  99   1        p := PB (WORD p - 8)
 100   2        i := 1
 101            DO
 102   3          IF i > 8 THEN EXIT FI
 103   4          putdec(lutrace, PB (WORD p^))
 104   5          p := INC p
 105   6          i += 1
 106            OD
 107   7        wid := numwid
 108   8        numwid := 7
 109   9        putdec(lutrace, p)
 110  10        numwid := wid
 111  11        puttext(lutrace, #txnl1[0])
 112  12      END dumplast
 113        
 114        GLOBAL
 115        
 116          ! Trace: the state of the code generation. !
 117          tracegen PROCEDURE (p PB)
 118          ENTRY
 119   1        IF tracing = 1 THEN
 120   2          puttext(lutrace, p)
 121   3          puttext(lutrace, #txnl2[0])
 122   4          trace6(#tx3[0], WORD opc3, rand3, pc3, ptr3, stmt3)
 123   5          trace6(#tx2[0], WORD opc2, rand2, pc2, ptr2, stmt2)
 124   6          trace6(#tx1[0], WORD opc1, rand1, pc1, ptr1, stmt1)
 125   7          trace6(#txstate[0], pc, WORD file, WORD uflpos, PB (WORD prev_jp), pjqp^)
 126   8          trace6(#txlines[0], lin2, lin1, lin0, PB stmt0, stmt_num)
 127   9          dumplast(codeptr)
 128  10          puttext(lutrace, #txnl3[0])
 129            FI
 130  11      END tracegen
 131        
 132          ! w at p, the high byte first. !
 133          storew PROCEDURE (w WORD, p PB)
 134          ENTRY
 135   1        p^ := BYTE (w / %0100)
 136   2        p := INC p
 137   3        p^ := BYTE w
 138   4      END storew
 139        
 140          ! Fills in the jumps to the last label (uflpos). !
 141          fillufl PROCEDURE
 142          ENTRY
 143   1        IF uflpos
 144            CASE 0 THEN
 145            CASE 1 THEN
 146   2          fillchain(rand1, pc1)
 147            CASE 2 THEN
 148   3          fillchain(rand2, pc2)
 149            CASE 3 THEN
 150   4          fillchain(rand3, pc3)
 151            FI
 152   5        uflpos := 0
 153   6      END fillufl
 154        
 155          ! A code with a prefix (pre 0: none); kept is remembered as the last code. !
 156          store_ext PROCEDURE (pre BYTE, opc BYTE, kept BYTE, rand WORD)
 157          ENTRY
 158   1        IF pre <> 0 THEN
 159   2          store_opc(pre, rand)
 160   3          putz(opc)
 161            ELSE
 162   4          store_opc(opc, rand)
 163            FI
 164   5        IF prev_jp <> 1 ORIF opc = %37 THEN opc1 := kept FI
 165   7      END store_ext
 166        
 167          ! Takes the last code back. !
 168          backup PROCEDURE
 169          ENTRY
 170   1        trace(%FE)
 171   2        empty3
 172   3        tracegen(#txbackup[0])
 173   4        IF prev_jp <> 1 ANDIF opc1 <> %4A THEN
 174   5          IF #codebuf[1] <= ptr1 ANDIF ptr1 < #codeend THEN
 175   6            pc := pc1
 176   7            codeptr := ptr1
 177              ELSE
 178   8            leftpc := pc1
 179   9            leftptr := ptr1
 180  10            leftcnt -= 1
 181              FI
 182  11          IF debug = 1 THEN
 183  12            IF file = 1 ANDIF opc1 <> %37 THEN
 184  13              IF stmt0 <> %FFFF THEN
 185  14                delstmt(stmt0, lin0)
 186  15                stmt_num := stmt0
 187  16                stmt0 := stmt_num AND %8000 OR stmt1
 188                  ELSE
 189  17                stmt0 := stmt1
 190  18                lin0 := lin1
 191                  FI
 192                FI
 193  19            stmt1 := stmt2
 194  20            stmt2 := stmt3
 195  21            stmt3 := %FFFF
 196  22            lin1 := lin2
 197  23            lin2 := lin3
 198              FI
 199  24          pc1 := pc2
 200  25          pc2 := pc3
 201  26          ptr1 := ptr2
 202  27          ptr2 := ptr3
 203  28          opc1 := opc2
 204  29          opc2 := opc3
 205  30          opc3 := %4A
 206  31          rand1 := rand2
 207  32          rand2 := rand3
 208  33          IF uflpos > 0 THEN uflpos -= 1 FI
 209  35          IF ptr1^ AND %F8 = %F8 THEN
 210  36            prev_jp := 1
 211  37            opc1 := %F8
 212              FI
 213            FI
 214  38      END backup
 215        
 216          ! The code goes into lhsbuf. !
 217          beginleft PROCEDURE
 218          ENTRY
 219   1        trace(%FD)
 220   2        empty3
 221   3        file := 0
 222   4        opc1 := %4A
 223   5      END beginleft
 224        
 225          ! The code goes into codebuf again; the state of the left side is kept. !
 226          endleft PROCEDURE
 227          ENTRY
 228   1        trace(%FC)
 229   2        empty3
 230   3        IF file = 0 THEN
 231   4          saveopc := opc1
 232   5          saverand := rand1
 233   6          saveptr := ptr1
 234   7          savepc := pc1
 235            FI
 236   8        file := 1
 237   9        opc1 := %4A
 238  10      END endleft
 239        
 240          ! The start of a procedure. !
 241          initgen PROCEDURE
 242          ENTRY
 243   1        trace(%FB)
 244   2        empty3
 245   3        pc := 0
 246   4        codeptr := #codebuf[1]
 247   5        casestk := #codebuf[%03E6]
 248   6        leftptr := #lhsbuf[0]
 249   7        leftpc := 0
 250   8        leftcnt := 0
 251   9        opc1 := %4A
 252  10        prev_jp := 0
 253  11        warned := 1
 254  12        pjqp := NIL
 255  13        uflpos := 0
 256  14        stmt0 := %FFFF
 257  15        stmt1 := %FFFF
 258  16        stmt2 := %FFFF
 259  17        stmt3 := %FFFF
 260  18      END initgen
 261        
 262          ! The end of a procedure: the last jumps and lines, the code to the file. !
 263          endgen PROCEDURE
 264          ENTRY
 265   1        trace(%FA)
 266   2        empty3
 267   3        fillufl
 268   4        IF stmt3 <> %FFFF THEN addline(stmt3, pc3) FI
 269   6        IF stmt2 <> %FFFF THEN addline(stmt2, pc2) FI
 270   8        IF stmt1 <> %FFFF THEN addline(stmt1, pc1) FI
 271  10        IF machine = U80 THEN
 272  11          put(7, #codebuf[1], subptr(codeptr, #codebuf[1]))
 273            ELSE
 274  12          writecode
 275            FI
 276  13      END endgen
 277        
 278        INTERNAL
 279        
 280          ! Copies code into codebuf. !
 281          copycode PROCEDURE (p PB, stop PB)
 282          ENTRY
 283            DO
 284   1          IF p >= stop THEN EXIT FI
 285   2          codeptr^ := p^
 286   3          codeptr := INC codeptr
 287   4          p := INC p
 288   5          IF codeptr >= casestk THEN
 289   6            errorp(232)
 290   7            codeptr := #codebuf[1]
 291              FI
 292            OD
 293   8      END copycode
 294        
 295        GLOBAL
 296        
 297          ! The code of the left side (lhsbuf) behind that of the right side. !
 298          copyleft PROCEDURE
 299          LOCAL
 300            f BYTE
 301          ENTRY
 302   1        trace(%F9)
 303   2        empty3
 304   3        IF prev_jp <> 1 THEN
 305   4          IF leftcnt > 0 THEN
 306   5            IF file = 0 THEN
 307   6              saveopc := opc1
 308   7              saverand := rand1
 309   8              saveptr := ptr1
 310   9              savepc := pc1
 311                FI
 312  10            copycode(#lhsbuf[0], saveptr)
 313  11            pc += savepc
 314  12            f := file
 315  13            file := 1
 316  14            store_opc(saveptr^, saverand)
 317  15            file := f
 318  16            opc1 := saveopc
 319  17            IF leftcnt > 1 THEN opc2 := %4A FI
 320  19            copycode(INC saveptr, leftptr)
 321  20            pc += leftpc - savepc - 1
 322              FI
 323  21          leftptr := #lhsbuf[0]
 324  22          leftpc := 0
 325  23          leftcnt := 0
 326            FI
 327  24      END copyleft
 328        
 329          ! What is no code for the pc: %0B the head of a CASE table, %35 no code, %37 a label, 2 the link of a chain, 3 the
 330            end of a call for the U8000, 4 a byte argument, 5 the size of the results. !
 331          store_pseudo PROCEDURE (kind BYTE, n WORD)
 332          LOCAL
 333            len WORD
 334          ENTRY
 335   1        IF prev_jp <> 1 THEN
 336   2          IF kind
 337              CASE %0B THEN
 338   3            store_ext(%3A, BYTE n + %0B, %4A, 0)
 339   4            len := 2
 340              CASE %35 THEN
 341   5            store_opc(%4A, 0)
 342   6            putz(0)
 343   7            len := 2
 344              CASE %37 THEN
 345   8            store_opc(%37, n)
 346   9            len := 1
 347              CASE 2 THEN
 348  10            putzw(msbfirst(n))
 349  11            len := 2
 350              CASE 3 THEN
 351  12            putz(%4A)
 352  13            putz(1)
 353  14            len := 2
 354              CASE 4 THEN
 355  15            IF machine = U80 THEN RETURN FI
 356  16            putz(%4A)
 357  17            putz(2)
 358  18            len := 2
 359              CASE 5 THEN
 360  19            IF machine = U80 THEN RETURN FI
 361  20            putz(%4A)
 362  21            putz(4)
 363  22            putzw(n)
 364  23            len := 4
 365              ELSE
 366  24            errorp(241)
 367              FI
 368  25          IF file = 1 THEN
 369  26            pc -= len
 370              ELSE
 371  27            leftpc -= len
 372              FI
 373            FI
 374  28      END store_pseudo
 375        
 376        END genp1
