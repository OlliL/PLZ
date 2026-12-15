plzsys 0.00                              
   1        ! P.OBJTAB.p: /usr/bin/plzsys 0x6372..0x65ea (PLZ/SYS), its data 0x7818..0x786c: the objects: types, variables,
   2          constants, procedures, fields, labels. A type is an object too: link leads to the type it is made of, typ of the
   3          last one to its kind (a basic type has its code BBYTE .. in link) !
   4        
   5        objtab MODULE
   6        
   7        CONSTANT
   8          NOBASE := %FF
   9        
  10        TYPE
  11          PB ^BYTE
  12          POBJ ^OBJ
  13          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  14        
  15        EXTERNAL
  16          empty3 PROCEDURE
  17          copy PROCEDURE (PB PB WORD)
  18          chktable PROCEDURE
  19          addptr PROCEDURE (PB WORD) RETURNS (PB)
  20          trace PROCEDURE (BYTE)
  21          objlast POBJ
  22          objmod POBJ
  23          objproc POBJ
  24          strsave PB
  25          objsave POBJ
  26        
  27        INTERNAL
  28          sccsid ARRAY [* BYTE] := '@[$]P.OBJTAB.p%T1.1 11/05/81 10:38:46 - 87wega3.2c.%00'
  29        
  30        GLOBAL
  31          strlow PB  ! the last name, the names grow down !
  32          tbyte POBJ
  33          tshort POBJ
  34          tword POBJ
  35          tint POBJ
  36          tlong POBJ
  37          tlint POBJ
  38          tpointer POBJ
  39          tarray POBJ
  40          trecord POBJ
  41          tproc POBJ
  42          tconst POBJ  ! a constant, fits every number !
  43          tlabel POBJ
  44          taddr POBJ  ! the address of a variable (#v); link its type !
  45          tstring POBJ  ! the address of a string !
  46          tnil POBJ
  47        
  48        GLOBAL
  49        
  50          ! The name into the table. !
  51          addname PROCEDURE (id PB) RETURNS (p PB)
  52          LOCAL
  53            n WORD
  54          ENTRY
  55   1        empty3
  56   2        IF id = NIL THEN
  57   3          p := NIL
  58            ELSE
  59   4          n := WORD id^ + 1
  60   5          strlow := addptr(strlow, (-n))
  61   6          chktable
  62   7          copy(id, strlow, n)
  63   8          p := strlow
  64            FI
  65   9      END addname
  66        
  67          ! The code of the kind of a type. !
  68          basetype PROCEDURE (t POBJ) RETURNS (b BYTE)
  69          ENTRY
  70   1        trace(2)
  71   2        empty3
  72   3        IF t = NIL ORIF t = POBJ 1 THEN
  73   4          b := NOBASE
  74            ELSE
  75              DO
  76   5            IF t^.typ = NIL THEN EXIT FI
  77   6            t := t^.typ
  78              OD
  79   7          b := BYTE t^.link
  80            FI
  81   8      END basetype
  82        
  83          ! The last object of a chain of types but the kind. !
  84          roottype PROCEDURE (t POBJ) RETURNS (o POBJ)
  85          ENTRY
  86   1        trace(3)
  87   2        empty3
  88   3        o := t
  89   4        IF o <> NIL ANDIF o^.typ <> NIL THEN
  90              DO
  91   5            t := o^.typ
  92   6            IF t^.typ = NIL THEN EXIT FI
  93   7            o := t
  94              OD
  95            FI
  96   8      END roottype
  97        
  98          ! The size of a type; 0 for structures. !
  99          typesize PROCEDURE (t POBJ) RETURNS (r BYTE)
 100          ENTRY
 101   1        t := roottype(t)
 102   2        IF t = NIL THEN
 103   3          r := %FF
 104            ELSE
 105   4          IF t^.typ = NIL THEN
 106   5            r := BYTE t^.val
 107              ELSE
 108   6            r := BYTE t^.typ^.val
 109              FI
 110            FI
 111   7      END typesize
 112        
 113          ! The names declared from here on belong to the procedure. !
 114          beginproc1 PROCEDURE
 115          ENTRY
 116   1        empty3
 117   2        objproc := INC objlast
 118   3        strsave := strlow
 119   4      END beginproc1
 120        
 121          ! Behind the heading: what follows is dropped at the end (dropnames, endscope). !
 122          beginlocal PROCEDURE
 123          ENTRY
 124   1        empty3
 125   2        objsave := objlast
 126   3      END beginlocal
 127        
 128          ! Drops the objects and names of the procedure. !
 129          endscope PROCEDURE
 130          ENTRY
 131   1        empty3
 132   2        objlast := objsave
 133   3        objproc := objmod
 134   4        strlow := strsave
 135   5      END endscope
 136        
 137          ! The parameters of a procedure lose their names. !
 138          noparms PROCEDURE (o POBJ)
 139          LOCAL
 140            p POBJ
 141          ENTRY
 142   1        empty3
 143   2        p := o^.link
 144            DO
 145   3          IF p = NIL THEN EXIT FI
 146   4          p^.id := NIL
 147   5          p := p^.link
 148            OD
 149   6      END noparms
 150        
 151        END objtab
