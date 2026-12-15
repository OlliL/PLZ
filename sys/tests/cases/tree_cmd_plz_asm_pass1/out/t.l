plzsys 0.00                              
   1        ! pass1.p: /bin/as (data only) (PLZ/SYS), module pass1 of the overlay of pass 1 (u8as: e.pass1.), with its data
   2          0x5a06..0x5b7c (guess): the global data of pass 1 !
   3        
   4        pass1 MODULE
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
  18        GLOBAL
  19          x5a06 BYTE
  20          typ BYTE := TRUE
  21          tok BYTE := TRUE
  22          sflags BYTE := TRUE
  23          lflags BYTE := 2
  24          tvalhi WORD := TRUE
  25          slocation WORD := TRUE
  26          nexttyp BYTE := TRUE
  27          nexttok BYTE := TRUE
  28          nextsflags BYTE := TRUE
  29          nextsection WORD := TRUE
  30          nextslocation WORD := TRUE
  31          condcode BYTE
  32          cndlevel WORD
  33          cpbid WORD
  34          cplid WORD
  35          cpwid WORD
  36          curid WORD
  37          curprocid WORD
  38          cursym PSYM
  39          datasectid WORD
  40          deflabfound BYTE
  41          dolabelid WORD
  42          emptybrks BYTE
  43          x5a30 WORD
  44          eols WORD
  45          endopbufptr WORD
  46          x5a36 BYTE := 'R'
  47          x5a38 WORD
  48          x5a3a WORD
  49          x5a3c WORD
  50          x5a3e WORD
  51          x5a40 WORD
  52          lastlabelid WORD
  53          lastlocal WORD
  54          lastopbufptr WORD
  55          lastopr BYTE
  56          lastpsym WORD
  57          lc WORD
  58          listoff BYTE
  59          localdecl BYTE
  60          x5a50 BYTE
  61          locflag BYTE
  62          locmode BYTE
  63          longval WORD
  64          x5a56 WORD
  65          initmode BYTE
  66          modid WORD
  67          nexteols WORD
  68          nextid WORD := 2
  69          nextloc WORD := 999
  70          pnval PW
  71          noerror BYTE := TRUE
  72          nostars BYTE
  73          nxt_ch BYTE := TRUE
  74          x5a68 WORD
  75          oprexprflag BYTE
  76          progsectid WORD
  77          x5a6e WORD
  78          regsectid WORD
  79          sameflag BYTE := TRUE
  80          savesc BYTE := 1
  81          sc BYTE := TRUE
  82          x5a75 BYTE
  83          ptval PW
  84          sectdefault BYTE := TRUE
  85          seencode BYTE
  86          sflag BYTE
  87          stararray BYTE
  88          x5a7c WORD := 1
  89          symtab_top WORD := %7FFF
  90          x5a80 WORD := TRUE
  91          x5a82 WORD := 2
  92          pwtab PW
  93          errmsg ARRAY [* BYTE] := 'ERROR '
  94          opbuffer ARRAY [128 BYTE]
  95          oprbuf ARRAY [6 BYTE]
  96          tokbuf BYTE
  97          toktext ARRAY [127 BYTE]
  98          endopbuf ^BYTE := #opbuffer[127]
  99          endopr ^BYTE := #oprbuf[5]
 100          opbufptr ^BYTE := #opbuffer[0]
 101          oprptr ^BYTE := #oprbuf[0]
 102          tokstr ^BYTE := #tokbuf
 103        END pass1
