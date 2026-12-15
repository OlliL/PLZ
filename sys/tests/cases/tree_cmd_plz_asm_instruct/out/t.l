plzsys 0.00                              
   1        ! instruct.p: /bin/as 0x5af2..0x6468 (PLZ/SYS), the sixth module of the overlay of pass 1, with its data 0x5ea2..0x5f28:
   2          a line of the source (line: a label, a directive, an instruction) and an instruction with its operands (oper,
   3          operand, address, makemode), its form looked up in optab by the classes of the operands (matchop, findop, emitop).
   4          Names are ours (3.1b), the data: DATA.md. !
   5        
   6        instruct MODULE
   7        
   8        CONSTANT
   9          TRUE := %FF
  10          FALSE := 0
  11          ALIGN := 1
  12        
  13        TYPE
  14          PB ^BYTE
  15          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  16          PSYM ^SYM
  17          OPE RECORD [a WORD form cl BYTE]
  18          PAIR ARRAY [2 BYTE]
  19          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  20        
  21        EXTERNAL
  22          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  23          alignpc PROCEDURE (WORD WORD) RETURNS (WORD)
  24          error PROCEDURE (BYTE)
  25          advpc PROCEDURE (WORD)
  26          outcw PROCEDURE (BYTE WORD)
  27          iputopr PROCEDURE
  28          putb PROCEDURE (BYTE)
  29          iputeols PROCEDURE
  30          eolerror PROCEDURE (BYTE)
  31          putc2 PROCEDURE (BYTE)
  32          oprexpr PROCEDURE RETURNS (BYTE)
  33          mchecksame PROCEDURE (WORD BYTE) RETURNS (WORD)
  34          advance PROCEDURE
  35          pname PROCEDURE (BYTE)
  36          labelscan PROCEDURE
  37          jmpop PROCEDURE (BYTE)
  38          dob3f8 PROCEDURE
  39          ifstart PROCEDURE
  40          exitstmt PROCEDURE
  41          repeatstmt PROCEDURE
  42          directive PROCEDURE
  43          datastmt PROCEDURE
  44          seencode BYTE
  45          deloprbyte PROCEDURE
  46          nexttok BYTE
  47          sflags BYTE
  48          condcode BYTE
  49          oprexprflag BYTE
  50          sectab ARRAY [15 SECT]
  51          tok BYTE
  52          slocation WORD
  53          curid WORD
  54          lastlabelid WORD
  55          lastopbufptr WORD
  56          locmode BYTE
  57          sc BYTE
  58          optab ARRAY [1 OPE]
  59          opcls ARRAY [1 PAIR]
  60          clsnm ARRAY [1 PAIR]
  61          sizetable ARRAY [1 BYTE]
  62          segmode BYTE
  63          lc WORD
  64          opbuffer ARRAY [128 BYTE]
  65          oprbuf ARRAY [6 BYTE]
  66          endopr PB
  67          opbufptr PB
  68          oprptr PB
  69        
  70        GLOBAL
  71          opdirect BYTE
  72          shortseg BYTE
  73          xbyte BYTE
  74          xbflag BYTE
  75          opkind BYTE
  76        
  77        GLOBAL
  78        
  79          ! Whether the operand classes in oprbuf match the form i of optab (opcls: two classes per form, %FF continues with
  80            the next form; clsnm: the codes a class accepts). Sets opdirect when the form has a direct address (class 5 or
  81            6). !
  82          matchop PROCEDURE (i BYTE) RETURNS (r BYTE)
  83          LOCAL
  84            j BYTE
  85            k BYTE
  86            n BYTE
  87            c BYTE
  88          ENTRY
  89   1        r := 0
  90   2        j := 0
  91   3        n := 0
  92   4        opdirect := 0
  93            outer: DO
  94   5          IF j >= 2 THEN EXIT FI
  95   6          k := 0
  96              DO
  97   7            c := opcls[i][j]
  98   8            IF c = %FF THEN
  99   9              i += 1
 100  10              j := 0
 101  11              REPEAT FROM outer
 102                FI
 103  12            IF c = 5 ORIF c = 6 THEN opdirect := TRUE FI
 104  14            IF oprbuf[n] = clsnm[c][k] THEN
 105  15              j += 1
 106  16              n += 1
 107  17              REPEAT FROM outer
 108                FI
 109  18            k += 1
 110  19            IF k >= 2 THEN RETURN FI
 111              OD
 112            OD
 113  20        IF oprbuf[n] = 0 THEN r := 1 FI
 114  22      END matchop
 115        
 116          ! The optab entry of the instruction t whose form matches the operands (its entries: vlo the first, vhi the
 117            count); 0 when none. !
 118          findop PROCEDURE (t WORD) RETURNS (r WORD)
 119          LOCAL
 120            i WORD
 121            base WORD
 122            RET_BYTE WORD
 123            m BYTE
 124            p PSYM
 125          ENTRY
 126   1        p := symaddr(t)
 127            DO
 128   2          IF oprptr > endopr THEN EXIT FI
 129   3          oprptr^ := 0
 130   4          oprptr := INC oprptr
 131            OD
 132   5        base := p^.vlo
 133   6        RET_BYTE := p^.vhi
 134   7        i := 0
 135            DO
 136   8          IF i >= RET_BYTE THEN
 137   9            r := 0
 138  10            EXIT
 139              FI
 140  11          r := base + i
 141  12          m := matchop(optab[r].form)
 142  13          IF m = 1 THEN EXIT FI
 143  14          i += 1
 144            OD
 145  15      END findop
 146        
 147          ! Writes the instruction t: the length of its class (2 more for a direct address when segmented, not for a short
 148            segment address), the extra byte (xbyte) when it has one, the address record and record %16 with the optab
 149            index, then opbuffer. Error %5B and a dummy of 4 bytes when no form matches. !
 150          emitop PROCEDURE (t WORD)
 151          LOCAL
 152            ix WORD
 153            len WORD
 154            cl BYTE
 155          ENTRY
 156   1        ix := findop(t)
 157   2        lc := alignpc(lc, %74)
 158   3        cl := optab[ix].cl
 159   4        len := WORD sizetable[cl]
 160   5        IF segmode = %FF ANDIF opdirect = %FF ANDIF shortseg = 0 ANDIF cl <> %51 ANDIF cl <> %52 THEN len += 2 FI
 161   7        IF ix = 0 THEN
 162   8          error(%5B)
 163   9          opbufptr := #opbuffer[0]
 164  10          advpc(4)
 165  11          outcw(%16, ix)
 166            ELSE
 167  12          IF xbflag = %FF THEN
 168  13            putb(%20)
 169  14            putb(xbyte)
 170  15            xbflag := 0
 171              FI
 172  16          advpc(len)
 173  17          outcw(%16, ix)
 174  18          iputopr
 175            FI
 176  19      END emitop
 177        
 178          ! Defines the label of the line (the current token) at lc in the current section; an alias is followed, an
 179            undefined name becomes a label (kind %6B). Labels on the same place are chained (lastlabelid: kind %6E). Error %63
 180            for a name that cannot be a label. !
 181          deflabel PROCEDURE
 182          LOCAL
 183            p PSYM
 184            n WORD
 185            m BYTE
 186          ENTRY
 187   1        n := curid
 188   2        p := symaddr(n)
 189            DO
 190   3          IF p^.kind
 191              CASE %6D %6E THEN
 192   4            iputeols
 193   5            error(%63)
 194   6            RETURN
 195              CASE %6C THEN
 196   7            n := p^.vlo
 197   8            p := symaddr(n)
 198              CASE %79 THEN
 199   9            p^.kind := %6B
 200  10            EXIT
 201              ELSE
 202  11            n := mchecksame(n, %80)
 203  12            p := symaddr(n)
 204  13            IF p^.kind = %79 THEN p^.kind := %6B FI
 205  15            EXIT
 206              FI
 207            OD
 208  15        IF lastlabelid <> 0 THEN
 209  16          p := symaddr(lastlabelid)
 210  17          p^.kind := %6E
 211  18          p^.vlo := n
 212            FI
 213  19        p := symaddr(n)
 214  20        p^.vhi := WORD sc
 215  21        p^.vlo := lc
 216  22        p^.grp := sectab[sc].g
 217  23        p^.attr := p^.attr OR 4 OR locmode
 218  24        m := %10 OR 8
 219  25        IF p^.attr AND m = 0 THEN p^.attr := p^.attr OR %80 FI
 220  27        lastlabelid := n
 221  28      END deflabel
 222        
 223          ! A list of flags (kind %65) ORed into one byte (%20 and the byte into opbuffer); error %5C when one repeats. !
 224          makemode PROCEDURE
 225          LOCAL
 226            f BYTE
 227          ENTRY
 228   1        f := 0
 229            DO
 230   2          IF BYTE slocation AND FALSE AND f <> 0 THEN error(%5C) FI
 231   4          f := BYTE slocation OR f
 232   5          advance
 233   6          IF tok <> %65 THEN EXIT FI
 234            OD
 235   7        putb(%20)
 236   8        putb(f)
 237   9      END makemode
 238        
 239          ! An operand behind # (an immediate value, %44): <<seg>>value (%48, segmented only, else warning %AA), %D3 %D4
 240            (guess: the high or low half), else an expression. !
 241          operand PROCEDURE RETURNS (r BYTE)
 242          ENTRY
 243   1        r := 1
 244   2        advance
 245   3        IF tok
 246            CASE %95 THEN
 247   4          IF segmode <> %FF THEN eolerror(%AA) FI
 248   6          putb(%48)
 249   7          shortseg := TRUE
 250   8          advance
 251   9          r := oprexpr
 252  10          IF tok <> %95 THEN
 253  11            eolerror(%AB)
 254              ELSE
 255  12            advance
 256              FI
 257            CASE %D3 %D4 THEN
 258  13          opbufptr := PB (lastopbufptr)
 259  14          putb(tok)
 260  15          lastopbufptr := WORD opbufptr
 261  16          putb(%17)
 262  17          advance
 263  18          r := oprexpr
 264            ELSE
 265  19          r := oprexpr
 266            FI
 267  20        IF r <> 0 THEN putc2(%44) FI
 268  22      END operand
 269        
 270          ! An address operand behind a register name: @reg or reg(index) or reg(#disp) (%45 %46), else the register
 271            itself (%48 %49 segmented, %54 %55 not). !
 272          address PROCEDURE RETURNS (r BYTE)
 273          ENTRY
 274   1        r := 1
 275   2        pname(0)
 276   3        advance
 277   4        IF tok = %89 ANDIF (nexttok = %54 ORIF nexttok = %8E) THEN
 278   5          IF segmode = %FF ANDIF opkind <> %55 THEN eolerror(%5C) FI
 279   7          deloprbyte
 280   8          lastopbufptr := WORD opbufptr
 281   9          putb(%17)
 282  10          advance
 283  11          IF tok = %54 THEN
 284  12            pname(%FF)
 285  13            advance
 286  14            putc2(%46)
 287              ELSE
 288  15            advance
 289  16            r := oprexpr
 290  17            IF r <> 0 THEN putc2(%45) FI
 291              FI
 292  19          IF tok <> %8A THEN
 293  20            error(%28)
 294              ELSE
 295  21            advance
 296              FI
 297            ELSE
 298  22          IF segmode = %FF THEN
 299  23            IF opkind = %54 THEN putc2(%48) ELSE putc2(%49) FI
 300              ELSE
 301  26            IF opkind = %54 THEN putc2(%54) ELSE putc2(%55) FI
 302              FI
 303            FI
 304  29      END address
 305        
 306          ! One operand into oprbuf (its class) and opbuffer (its value): # immediate, register pairs and flags, @ indirect,
 307            condition codes (condcode), registers, an expression or a direct address (%52), addr(reg) (%43). Returns 0
 308            when the operand is wrong. !
 309          oper PROCEDURE RETURNS (r BYTE)
 310          LOCAL
 311            f BYTE
 312          ENTRY
 313   1        lastopbufptr := WORD opbufptr
 314   2        putb(%17)
 315   3        oprexprflag := 0
 316   4        r := 1
 317   5        opkind := tok
 318            DO
 319   6          IF tok
 320   7          CASE %8E THEN r := operand
 321              CASE %64 THEN
 322   8            putc2(opkind)
 323   9            f := BYTE slocation
 324                DO
 325  10              advance
 326  11              IF tok <> %64 THEN EXIT FI
 327  12              f := BYTE slocation OR f
 328                OD
 329  13            putb(%20)
 330  14            putb(f)
 331              CASE %65 THEN
 332  15            putc2(opkind)
 333  16            makemode
 334              CASE %8F THEN
 335  17            advance
 336  18            IF segmode = %FF THEN
 337  19              IF tok = %54 THEN
 338  20                putc2(%47)
 339                  ELSE
 340  21                IF tok = %55 THEN putc2(%41) ELSE error(%5C) FI
 341                  FI
 342  24              pname(%FF)
 343  25              advance
 344                ELSE
 345  26              IF tok = %54 THEN
 346  27                putc2(%41)
 347  28                pname(%FF)
 348  29                advance
 349                  ELSE
 350  30                IF ALIGN = 0 THEN
 351  31                  IF tok = %55 THEN
 352  32                    putc2(%42)
 353  33                    pname(%FF)
 354  34                    advance
 355                      ELSE
 356  35                    r := oprexpr
 357  36                    IF r <> 0 THEN putc2(%40) FI
 358                      FI
 359                    ELSE
 360  38                  error(%5C)
 361                    FI
 362                  FI
 363                FI
 364              CASE %58 %5D %59 %5B %61 %62 %63 %5F %60 THEN
 365  39            condcode := sflags
 366  40            putc2(opkind)
 367  41            pname(0)
 368  42            advance
 369  43          CASE %54 %55 THEN r := address
 370              CASE %56 %57 THEN
 371  44            putc2(opkind)
 372  45            pname(0)
 373  46            advance
 374  47          CASE %51 %52 %53 THEN r := 0
 375              ELSE
 376  48            IF tok = %95 THEN
 377  49              IF segmode = 0 THEN eolerror(%AA) FI
 378  51              shortseg := TRUE
 379  52              putb(%48)
 380  53              advance
 381                FI
 382  54            r := oprexpr
 383  55            IF r <> 0 THEN
 384  56              IF shortseg = %FF THEN
 385  57                IF tok <> %95 THEN error(%AB) ELSE advance FI
 386                  FI
 387  60              IF tok = %89 ANDIF nexttok = %54 THEN
 388  61                IF oprexprflag = %FF THEN
 389  62                  putb(%18)
 390  63                  oprexprflag := 0
 391                    ELSE
 392  64                  deloprbyte
 393                    FI
 394  65                advance
 395  66                pname(%FF)
 396  67                putc2(%43)
 397  68                advance
 398  69                IF tok <> %8A THEN
 399  70                  error(%28)
 400  71                  r := 0
 401                    ELSE
 402  72                  advance
 403                    FI
 404  73                RETURN
 405                  ELSE
 406  74                putc2(%52)
 407                  FI
 408                FI
 409              FI
 410  75          EXIT
 411            OD
 412  75        IF oprexprflag = %FF THEN
 413  76          putb(%18)
 414  77          oprexprflag := 0
 415            ELSE
 416  78          deloprbyte
 417            FI
 418  79      END oper
 419        
 420          ! An instruction: its operands (sflags is their number; kind %5E has an extra byte in grp), then emitop. !
 421          asminstruction PROCEDURE
 422          LOCAL
 423            n BYTE
 424            t WORD
 425            p PSYM
 426          ENTRY
 427   1        opbufptr := #opbuffer[0]
 428   2        oprptr := #oprbuf[0]
 429   3        n := sflags
 430   4        t := curid
 431   5        IF tok = %5E THEN
 432   6          p := symaddr(curid)
 433   7          xbyte := p^.grp
 434   8          xbflag := TRUE
 435            FI
 436   9        advance
 437  10        shortseg := 0
 438            DO
 439  11          IF n = 0 THEN EXIT FI
 440  12          n -= 1
 441  13          IF oper = 0 THEN EXIT FI
 442            OD
 443  14        emitop(t)
 444  15      END asminstruction
 445        
 446          ! One line of the source: a label (name:), DO, IF, EXIT, REPEAT, JPR/CALLR (jmpop), an instruction, a directive,
 447            a data line (BVAL, WVAL, LVAL); warning %5B for anything else. seencode after the first. !
 448          line PROCEDURE
 449          LOCAL
 450            unused WORD
 451          ENTRY
 452   1        IF nexttok = %91 THEN
 453   2          deflabel
 454   3          labelscan
 455   4          RETURN
 456            FI
 457   5        IF tok <> %A2 THEN
 458   6          iputeols
 459   7          lastlabelid := 0
 460            FI
 461   8        IF tok
 462   9        CASE %A2 THEN dob3f8
 463  10        CASE %A0 THEN ifstart
 464  11        CASE %AF THEN exitstmt
 465  12        CASE %BB THEN repeatstmt
 466  13        CASE %A8 THEN RETURN
 467  14        CASE %DA %DB THEN jmpop(tok)
 468  15        CASE %51 %5E THEN asminstruction
 469  16        CASE %53 THEN directive
 470  17        CASE %52 THEN datastmt
 471            ELSE
 472  18          eolerror(%5B)
 473  19          advance
 474            FI
 475  20        IF seencode = 0 THEN seencode := TRUE FI
 476  22      END line
 477        END instruct
