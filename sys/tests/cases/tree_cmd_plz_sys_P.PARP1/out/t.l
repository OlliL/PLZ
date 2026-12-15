plzsys 0.00                              
   1        ! P.PARP1.p: /usr/bin/plzsys 0xa630..0xad3a (PLZ/SYS), its data 0x8422..0x84dc: the procedures: heading, locals, body
   2          !
   3        
   4        parp1 MODULE
   5        
   6        CONSTANT
   7          U80 := 0
   8          IDENT := 1
   9          OEXTERN := 2
  10          OTYPE := 3
  11          OPARM := 4
  12          OLOCAL := 6
  13          ORESULT := 7
  14          LPAR := 9
  15          RPAR := %0A
  16          KEND := %3A
  17          KENTRY := %60
  18          KLOCAL := %61
  19          KRETURNS := %7A
  20        
  21        TYPE
  22          PB ^BYTE
  23          POBJ ^OBJ
  24          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  25        
  26        EXTERNAL
  27          overflow PROCEDURE (WORD WORD) RETURNS (BYTE)
  28          msbfirst PROCEDURE (WORD) RETURNS (WORD)
  29          newstmt PROCEDURE (WORD)
  30          dbgsym PROCEDURE (POBJ)
  31          initgen PROCEDURE
  32          endgen PROCEDURE
  33          setlabel PROCEDURE (WORD)
  34          putparm PROCEDURE (BYTE BYTE WORD WORD)
  35          putparmcnt PROCEDURE (BYTE BYTE)
  36          endproc PROCEDURE (WORD)
  37          beginproc PROCEDURE (WORD)
  38          clearlongs PROCEDURE RETURNS (BYTE)
  39          error PROCEDURE (BYTE)
  40          errorp PROCEDURE (BYTE)
  41          empty3 PROCEDURE
  42          newobj PROCEDURE (PB BYTE) RETURNS (POBJ)
  43          lookup PROCEDURE RETURNS (POBJ)
  44          declare PROCEDURE RETURNS (POBJ BYTE)
  45          put PROCEDURE (BYTE PB WORD)
  46          basetype PROCEDURE (POBJ) RETURNS (BYTE)
  47          typesize PROCEDURE (POBJ) RETURNS (BYTE)
  48          beginproc1 PROCEDURE
  49          beginlocal PROCEDURE
  50          endscope PROCEDURE
  51          noparms PROCEDURE (POBJ)
  52          chkfree PROCEDURE
  53          same PROCEDURE (PB PB BYTE) RETURNS (BYTE)
  54          next PROCEDURE
  55          trace PROCEDURE (BYTE)
  56          skipdecl PROCEDURE
  57          skipto PROCEDURE (BYTE)
  58          padding PROCEDURE (WORD BYTE) RETURNS (WORD)
  59          allocate PROCEDURE (POBJ BYTE) RETURNS (BYTE)
  60          gettype PROCEDURE (BYTE) RETURNS (POBJ)
  61          addid PROCEDURE (POBJ)
  62          takeid PROCEDURE RETURNS (POBJ)
  63          clearids PROCEDURE
  64          statement PROCEDURE
  65          stmt_num WORD
  66          pc WORD
  67          nerrors WORD
  68          machine BYTE
  69          evenalign BYTE
  70          bytelow BYTE
  71          noext BYTE
  72          luz BYTE
  73          codesize WORD
  74          tproc POBJ
  75          tok BYTE
  76          ident PB
  77          declclass BYTE
  78          idcount BYTE
  79          retjumps WORD
  80        
  81        INTERNAL
  82          sccsid ARRAY [* BYTE] := '@[$]P.PARP1.p%T1.1 11/05/81 11:30:21 - 87wega3.2c.%00'
  83        
  84        GLOBAL
  85          localsize WORD  ! the frame: the offsets of the locals; the parameters are below them !
  86        
  87        INTERNAL
  88          parmsize WORD
  89          parmlast POBJ
  90          tabrec BYTE := 'A'
  91          tabrec2 BYTE := '!'
  92          nin BYTE
  93          nout BYTE
  94          procadr ARRAY [61 WORD]  ! from 1: the start of the procedures, then (putproctab) the distance from the table !
  95          nprocs ARRAY [2 BYTE]  ! a word !
  96        
  97        GLOBAL
  98          proctabsize WORD
  99        
 100        GLOBAL
 101        
 102          ! Writes the table of the procedures. !
 103          putproctab PROCEDURE
 104          LOCAL
 105            i BYTE
 106          ENTRY
 107   1        i := 1
 108            DO
 109   2          IF i > nprocs[0] THEN EXIT FI
 110   3          procadr[i] := msbfirst(procadr[i] + WORD (nprocs[0] - i) * 2)
 111   4          i += 1
 112            OD
 113   5        IF nprocs[0] > 0 THEN
 114   6          IF machine <> U80 THEN
 115   7            put(luz, #tabrec, 1)
 116   8            put(luz, #nprocs[0], 1)
 117   9            put(luz, #tabrec2, 1)
 118              FI
 119  10          proctabsize := WORD nprocs[0] * 2
 120  11          put(luz, PB #procadr[1], proctabsize)
 121            FI
 122  12      END putproctab
 123        
 124          ! The names of a declaration into the list. !
 125          idlist PROCEDURE (loc BYTE)
 126          LOCAL
 127            o POBJ
 128            err BYTE
 129          ENTRY
 130   1        empty3
 131   2        trace(%25)
 132   3        clearids
 133            DO
 134   4          IF tok <> IDENT THEN EXIT FI
 135   5          o := lookup
 136   6          IF o <> NIL THEN
 137   7            IF o^.kind = OTYPE THEN EXIT FI
 138   8            o, err := declare
 139   9            IF err <> 255 THEN
 140  10              error(err)
 141  11              o := newobj(NIL, loc)
 142                FI
 143              ELSE
 144  12            o := newobj(ident, loc)
 145  13            err := 255
 146              FI
 147  14          addid(o)
 148  15          next
 149            OD
 150  16      END idlist
 151        
 152        INTERNAL
 153        
 154          ! LOCAL declarations. !
 155          locals PROCEDURE
 156          LOCAL
 157            t POBJ
 158            star BYTE
 159          ENTRY
 160   1        trace(%35)
 161   2        empty3
 162            DO
 163   3          IF tok <> KLOCAL THEN EXIT FI
 164   4          next
 165              DO
 166   5            IF tok <> IDENT THEN EXIT FI
 167   6            idlist(1)
 168   7            t := gettype(OLOCAL)
 169   8            IF t <> NIL THEN
 170   9              star := allocate(t, OLOCAL)
 171                ELSE
 172  10              errorp(60)
 173  11              IF tok <> KLOCAL ANDIF tok <> KENTRY THEN next FI
 174                FI
 175              OD
 176            OD
 177  13      END locals
 178        
 179          ! The names of the list become parameters or results. !
 180          setparms PROCEDURE (t POBJ, kind BYTE) RETURNS (first POBJ, last POBJ)
 181          LOCAL
 182            o POBJ
 183            n WORD
 184          ENTRY
 185   1        trace(%37)
 186   2        empty3
 187   3        o := takeid
 188   4        first := o
 189            DO
 190   5          IF o = NIL THEN EXIT FI
 191   6          o^.typ := t
 192   7          o^.kind := kind
 193   8          last := o
 194   9          o := takeid
 195  10          last^.link := o
 196  11          IF kind = OPARM THEN
 197  12            n := t^.val
 198  13            parmsize += n AND 1 + n
 199              FI
 200            OD
 201  14      END setparms
 202        
 203          ! ( names type ... ): the parameters or results. !
 204          parmlist PROCEDURE (kind BYTE)
 205          LOCAL
 206            t POBJ
 207            u1 WORD
 208          ENTRY
 209   1        trace(%3A)
 210   2        empty3
 211   3        IF tok = LPAR THEN
 212   4          next
 213            ELSE
 214   5          error(41)
 215            FI
 216            DO
 217   6          IF tok = RPAR THEN
 218   7            next
 219   8            EXIT
 220              FI
 221   9          idlist(1)
 222  10          IF idcount = 0 THEN
 223  11            IF declclass = OEXTERN THEN
 224  12              t := newobj(NIL, 1)
 225  13              addid(t)
 226                ELSE
 227  14              errorp(73)
 228  15              skipto(RPAR)
 229  16              parmlast^.link := NIL
 230  17              REPEAT
 231                FI
 232              FI
 233  18          t := gettype(kind)
 234  19          IF t = NIL ORIF noext <> 0 ANDIF typesize(t) = 0 THEN
 235  20            errorp(74)
 236  21            skipto(RPAR)
 237  22            parmlast^.link := NIL
 238              ELSE
 239  23            parmlast^.link, t := setparms(t, kind)
 240  24            parmlast := t
 241              FI
 242            OD
 243  25      END parmlist
 244        
 245        GLOBAL
 246        
 247          ! A procedure: the heading; unless it is EXTERNAL the locals, the statements, the records of its parameters. !
 248          procdecl PROCEDURE
 249          LOCAL
 250            o POBJ
 251            p POBJ
 252            offin WORD
 253            offout WORD
 254            n WORD
 255            nerr WORD
 256            base BYTE
 257            size WORD
 258            off WORD
 259          ENTRY
 260   1        trace(%3B)
 261   2        empty3
 262   3        IF idcount > 1 THEN errorp(70) FI
 263   5        IF idcount < 1 THEN
 264   6          errorp(250)
 265   7          skipdecl
 266            ELSE
 267   8          beginproc1
 268   9          next
 269  10          o := takeid
 270  11          o^.typ := tproc
 271  12          o^.kind := declclass
 272  13          parmlast := o
 273  14          parmsize := 0
 274  15          IF tok = LPAR THEN parmlist(OPARM) FI
 275  17          IF tok = KRETURNS THEN
 276  18            next
 277  19            parmlist(ORESULT)
 278              FI
 279  20          beginlocal
 280  21          IF declclass <> OEXTERN THEN
 281  22            initgen
 282  23            retjumps := 0
 283  24            localsize := 0
 284  25            stmt_num := 1
 285  26            nprocs[0] += 1
 286  27            o^.val := WORD nprocs[0]
 287  28            IF nprocs[0] > %3C THEN
 288  29              IF %3C + 1 = nprocs[0] THEN errorp(239) FI
 289                ELSE
 290  31              procadr[nprocs[0]] := codesize
 291                FI
 292  32            dbgsym(o)
 293  33            locals
 294  34            localsize += padding(localsize, evenalign)
 295  35            offout := parmsize + localsize
 296  36            offin := offout
 297  37            p := o
 298  38            nout := 0
 299  39            nin := 0
 300                DO
 301  40              p := p^.link
 302  41              IF p = NIL THEN EXIT FI
 303  42              n := p^.typ^.val
 304  43              n += n AND 1
 305  44              IF p^.kind = OPARM THEN
 306  45                offin -= n
 307  46                p^.val := offin
 308  47                nin += 1
 309                  ELSE
 310  48                p^.val := offout
 311  49                offout += n
 312  50                nout += 1
 313                  FI
 314  51              IF bytelow = 0 ANDIF typesize(p) = 1 THEN p^.val += 1 FI
 315  53              dbgsym(p)
 316                OD
 317  54            IF machine <> U80 THEN putparmcnt(nin, nout) FI
 318  56            p := o
 319                DO
 320  57              p := p^.link
 321  58              IF p = NIL THEN EXIT FI
 322  59              IF p^.kind = ORESULT THEN
 323  60                base := basetype(p)
 324  61                size := p^.typ^.val
 325  62                off := p^.val
 326  63                IF machine <> U80 THEN putparm(7, base, size, off) FI
 327                  FI
 328                OD
 329  65            p := o
 330                DO
 331  66              p := p^.link
 332  67              IF p = NIL THEN EXIT FI
 333  68              IF p^.kind = OPARM THEN
 334  69                base := basetype(p)
 335  70                size := p^.typ^.val
 336  71                off := p^.val
 337  72                IF machine <> U80 THEN putparm(4, base, size, off) FI
 338                  FI
 339                OD
 340  74            beginproc(localsize)
 341  75            IF tok <> KEND THEN
 342  76              IF tok = KENTRY THEN
 343  77                next
 344                  ELSE
 345  78                error(71)
 346                  FI
 347                  DO
 348  79                IF tok = KEND THEN EXIT FI
 349  80                nerr := nerrors
 350  81                statement
 351  82                IF clearlongs = 0 ANDIF nerrors = nerr THEN errorp(246) FI
 352                  OD
 353                FI
 354  84            setlabel(retjumps)
 355  85            newstmt(%8000)
 356  86            endproc(localsize + parmsize)
 357  87            endgen
 358  88            next
 359  89            IF tok = IDENT THEN
 360  90              IF same(ident, o^.id, 0) <> 1 THEN errorp(4) FI
 361  92              next
 362                ELSE
 363  93              errorp(72)
 364                FI
 365  94            IF overflow(codesize, pc) = 1 THEN errorp(238) FI
 366  96            codesize += pc
 367  97            chkfree
 368              FI
 369  98          endscope
 370  99          noparms(o)
 371            FI
 372 100      END procdecl
 373        
 374        END parp1
