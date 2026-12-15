plzsys 0.00                              
   1        ! init.p: /bin/as 0x2cdc..0x30e8 (PLZ/SYS), module init of the overlay of pass 1 (u8as: e.init.o): the symbol table
   2          and the sections at the start (symidx, init: the permanent names into the hash; sections) !
   3        
   4        init MODULE
   5        
   6        CONSTANT
   7          CR := %0D
   8          TRUE := %FF
   9          FALSE := 0
  10          UNIX := 1
  11        
  12        TYPE
  13          SYM RECORD [kind attr BYTE vhi vlo WORD grp len BYTE]
  14          PSYM ^SYM
  15          PW ^WORD
  16          SECT RECORD [a b c WORD d e BYTE f WORD g h BYTE i WORD]
  17        
  18        EXTERNAL
  19          fflag BYTE
  20          nextpos WORD
  21          symptr PSYM
  22          hashtab ARRAY [2039 WORD]
  23          sectab ARRAY [15 SECT]
  24          symaddr PROCEDURE (WORD) RETURNS (PSYM)
  25          addsymbol PROCEDURE (^BYTE) RETURNS (WORD)
  26          find PROCEDURE (^BYTE) RETURNS (WORD WORD)
  27          error PROCEDURE (BYTE)
  28          nextch PROCEDURE
  29          gettok PROCEDURE
  30          advance PROCEDURE
  31          dummy1 PROCEDURE
  32          copy PROCEDURE (^BYTE ^BYTE WORD)
  33          wtab ARRAY [2 WORD]
  34          symhead ARRAY [4 BYTE]
  35          permsym ARRAY [14 BYTE]
  36          sCP ARRAY [10 BYTE]
  37          sCPB ARRAY [12 BYTE]
  38          sCPL ARRAY [12 BYTE]
  39          symfree ARRAY [383 BYTE]
  40          stack ARRAY [6432 BYTE]
  41          tvalhi WORD
  42          nextsection WORD
  43          cpbid WORD
  44          cplid WORD
  45          cpwid WORD
  46          curid WORD
  47          cursym PSYM
  48          datasectid WORD
  49          lastpsym WORD
  50          modid WORD
  51          pnval PW
  52          progsectid WORD
  53          regsectid WORD
  54          ptval PW
  55          symtab_top WORD
  56          pwtab PW
  57        
  58        GLOBAL
  59          ! The symbol index of an address (the inverse of symaddr). !
  60          symidx PROCEDURE (p ^BYTE) RETURNS (n WORD)
  61          ENTRY
  62   1        n := (WORD p - WORD #wtab[0] + 1) / 2
  63   2      END symidx
  64        
  65          ! Enters the permanent symbols (pst.s) into the hashtab and gives the predefined ones their values; lastpsym,
  66            nextpos. !
  67          init PROCEDURE
  68          LOCAL
  69            i WORD
  70            v WORD
  71            slot WORD
  72            h WORD
  73            a WORD
  74            b WORD
  75          ENTRY
  76   1        cpbid := symidx(#sCPB[0])
  77   2        cplid := symidx(#sCPL[0])
  78   3        cpwid := symidx(#sCP[0])
  79   4        progsectid := symidx(#symhead[0])
  80   5        regsectid := symidx(#symhead[1])
  81   6        datasectid := symidx(#symhead[2])
  82   7        symtab_top := symidx(#symfree[382]) - (8 + 1) / 2
  83   8        ptval := #tvalhi
  84   9        pnval := #nextsection
  85  10        i := 0
  86            DO
  87  11          IF i = 2039 THEN EXIT FI
  88  12          hashtab[i] := 0
  89  13          i += 1
  90            OD
  91  14        i := 0
  92            DO
  93  15          IF i >= 15 THEN EXIT FI
  94  16          sectab[i].a := %FFFF
  95  17          sectab[i].c := 0
  96  18          sectab[i].b := 0
  97  19          sectab[i].f := 0
  98  20          sectab[i].d := 0
  99  21          sectab[i].e := 0
 100  22          i += 1
 101            OD
 102  23        v := 1
 103  24        nextpos := symidx(#permsym[0])
 104  25        curid := nextpos
 105            DO
 106  26          dummy1
 107  27          cursym := symaddr(curid)
 108  28          IF cursym^.kind = '|' THEN EXIT FI
 109  29          h, slot := find(#cursym^.len)
 110  30          IF h = 1 THEN
 111  31            error(TRUE)
 112  32            EXIT
 113              FI
 114  33          IF cursym^.kind = %51 ORIF cursym^.kind = %83 ORIF cursym^.kind = '^' THEN
 115  34            IF cursym^.kind = '^' ANDIF fflag = 0 THEN EXIT FI
 116  35            IF cursym^.vhi = 0 THEN
 117  36              cursym^.vlo := a
 118  37              cursym^.vhi := b
 119                ELSE
 120  38              cursym^.vlo := v
 121  39              b := cursym^.vhi
 122  40              a := v
 123  41              v += cursym^.vhi
 124                FI
 125              FI
 126  42          hashtab[slot] := curid
 127  43          curid += (WORD cursym^.len AND %FF7F + 8 + 1) / 2
 128            OD
 129  44        lastpsym := curid
 130  45        nextpos := curid
 131  46        pwtab := #wtab[0]
 132  47        pwtab^ := curid
 133  48        IF UNIX = 0 THEN
 134  49          sectab[0].a := progsectid
 135  50          sectab[0].e := 0
 136  51          sectab[1].a := regsectid
 137  52          sectab[1].e := 2
 138  53          sectab[2].a := datasectid
 139  54          sectab[2].e := 1
 140            FI
 141  55        nextch
 142  56        gettok
 143  57        advance
 144  58      END init
 145        
 146          ! The two predefined sections, named after the module (the current token): name_P (code, section 0) and name_D
 147            (data, section 1); the end of the symbol space (symtab_top) in the stack area. !
 148          sections PROCEDURE
 149          LOCAL
 150            buf ARRAY [128 BYTE]
 151            p ^BYTE
 152            n c BYTE
 153          ENTRY
 154   1        IF UNIX = 1 THEN
 155   2          symptr := symaddr(curid)
 156   3          copy(#symptr^.len, #buf[0], WORD (symptr^.len + 1))
 157   4          IF buf[1] >= 'a' ANDIF buf[1] <= 'z' THEN c := %20 ELSE c := 0 FI
 158   7          p := #buf[0]
 159   8          buf[0] += 2
 160   9          n := buf[0]
 161  10          buf[n - 1] := '_'
 162  11          buf[n] := c + 'P'
 163  12          curid := addsymbol(p)
 164  13          symptr := symaddr(curid)
 165  14          symptr^.attr := 4
 166  15          symptr^.vhi := 0
 167  16          sectab[0].a := curid
 168  17          sectab[0].e := 0
 169  18          buf[n] := c + 'D'
 170  19          curid := addsymbol(p)
 171  20          symptr := symaddr(curid)
 172  21          symptr^.attr := 4
 173  22          symptr^.vhi := 1
 174  23          sectab[1].a := curid
 175  24          sectab[1].e := 1
 176  25          curid := modid
 177            FI
 178  26        symtab_top := symidx(#stack[6430]) - (8 + 1) / 2
 179  27      END sections
 180        END init
