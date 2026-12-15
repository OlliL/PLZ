plzsys 0.00                              
   1        ! P.PARD2.p: /usr/bin/plzsys 0x7e58..0x838e (PLZ/SYS), its data 0x8134..0x81ba: the module and its classes of
   2          declarations, constant expressions (factor, term) !
   3        
   4        pard2 MODULE
   5        
   6        CONSTANT
   7          OGLOBAL := 0
   8          IDENT := 1
   9          OINTERN := 1
  10          NUMBER := 2
  11          OEXTERN := 2
  12          OTYPE := 3
  13          STRTOK := 3
  14          EOFTOK := 4
  15          PLUS := 5
  16          MINUS := 6
  17          STAR := 7
  18          OCONST := 8
  19          SLASH := 8
  20          LPAR := 9
  21          RPAR := %0A
  22          ASSIGN := %21
  23          KAND := %37
  24          KABS := %38
  25          KEND := %3A
  26          KMOD := %3C
  27          KNOT := %3D
  28          KTYPE := %51
  29          KGLOBAL := %6E
  30          KMODULE := %6F
  31          KSIZEOF := %73
  32          KCONST := %82
  33          KEXTERN := %83
  34          KINTERN := %84
  35          NONE := %FF
  36        
  37        TYPE
  38          PB ^BYTE
  39          POBJ ^OBJ
  40          OBJ RECORD [kind BYTE val WORD typ POBJ id PB link POBJ]
  41        
  42        EXTERNAL
  43          puthead PROCEDURE
  44          endmodule PROCEDURE
  45          dbgsym PROCEDURE (POBJ)
  46          error PROCEDURE (BYTE)
  47          errorp PROCEDURE (BYTE)
  48          empty3 PROCEDURE
  49          lookup PROCEDURE RETURNS (POBJ)
  50          declare PROCEDURE RETURNS (POBJ BYTE)
  51          endline PROCEDURE
  52          addname PROCEDURE (PB) RETURNS (PB)
  53          chkfree PROCEDURE
  54          same PROCEDURE (PB PB BYTE) RETURNS (BYTE)
  55          next PROCEDURE
  56          trace PROCEDURE (BYTE)
  57          skipdecl PROCEDURE
  58          mulop PROCEDURE RETURNS (BYTE)
  59          constexpr PROCEDURE RETURNS (BYTE WORD)
  60          addrconst PROCEDURE (BYTE) RETURNS (POBJ WORD WORD BYTE)
  61          vardecls PROCEDURE
  62          typedecls PROCEDURE
  63          tok BYTE
  64          tokval WORD
  65          ident PB
  66        
  67        INTERNAL
  68          sccsid ARRAY [* BYTE] := '@[$]P.PARD2.p%T1.1 11/05/81 11:22:40 - 87wega3.2c.%00'
  69        
  70        GLOBAL
  71          declclass BYTE  ! the class: OGLOBAL, OINTERN, OEXTERN, OTYPE, OCONST !
  72        
  73        GLOBAL
  74        
  75          ! A number, a string of at most two characters, a constant name, SIZEOF. !
  76          constprim PROCEDURE RETURNS (t BYTE, v WORD)
  77          LOCAL
  78            o POBJ
  79            k BYTE
  80          ENTRY
  81   1        empty3
  82   2        trace(%10)
  83   3        t := NUMBER
  84   4        v := tokval
  85   5        IF tok
  86            CASE NUMBER THEN
  87   6          next
  88            CASE STRTOK THEN
  89   7          IF ident^ > 2 THEN error(121) FI
  90   9          next
  91            CASE IDENT THEN
  92  10          o := lookup
  93  11          IF o <> NIL THEN
  94  12            IF o^.kind = OCONST THEN
  95  13              v := o^.val
  96  14              next
  97                ELSE
  98  15              t := NONE
  99                FI
 100              ELSE
 101  16            error(50)
 102  17            next
 103              FI
 104            CASE KSIZEOF THEN
 105  18          next
 106  19          o, v, v, k := addrconst(1)
 107  20          v := o^.link^.val
 108  21          IF v = %FFFF THEN errorp(101) FI
 109            ELSE
 110  23          t := NONE
 111            FI
 112  24      END constprim
 113        
 114        INTERNAL
 115        
 116          ! With unary operators and parentheses. !
 117          constfactor PROCEDURE RETURNS (t BYTE, v WORD)
 118          LOCAL
 119            op BYTE
 120          ENTRY
 121   1        trace(%0F)
 122   2        empty3
 123   3        IF tok
 124            CASE PLUS MINUS KNOT KABS THEN
 125   4          op := tok
 126   5          next
 127   6          t, v := constfactor
 128   7          IF t = NONE THEN errorp(112) FI
 129   9          IF op
 130              CASE PLUS THEN
 131              CASE MINUS THEN
 132  10            v := -v
 133              CASE KNOT THEN
 134  11            v := NOT v
 135              CASE KABS THEN
 136  12            v := WORD (ABS (INTEGER v))
 137              FI
 138            ELSE
 139  13          IF tok = LPAR THEN
 140  14            next
 141  15            t, v := constexpr
 142  16            IF t = NONE THEN errorp(112) FI
 143  18            IF tok <> RPAR THEN errorp(40) FI
 144  20            next
 145              ELSE
 146  21            t, v := constprim
 147              FI
 148            FI
 149  22      END constfactor
 150        
 151        GLOBAL
 152        
 153          ! With * / AND MOD. !
 154          constterm PROCEDURE RETURNS (t BYTE, v WORD)
 155          LOCAL
 156            op BYTE
 157            w WORD
 158          ENTRY
 159   1        trace(%0E)
 160   2        empty3
 161   3        t, v := constfactor
 162   4        IF t <> NONE THEN
 163              DO
 164   5            op := mulop
 165   6            IF op = NONE THEN EXIT FI
 166   7            t, w := constfactor
 167   8            IF t <> NONE THEN
 168   9              IF op
 169                  CASE STAR THEN
 170  10                v := v * w
 171                  CASE SLASH THEN
 172  11                v := v / w
 173                  CASE KAND THEN
 174  12                v := v AND w
 175                  CASE KMOD THEN
 176  13                v := v MOD w
 177                  FI
 178                ELSE
 179  14              errorp(112)
 180                FI
 181              OD
 182            FI
 183  15      END constterm
 184        
 185        INTERNAL
 186        
 187          ! The declarations of a CONSTANT class. !
 188          constdecls PROCEDURE
 189          LOCAL
 190            o POBJ
 191            t BYTE
 192            err BYTE
 193            v WORD
 194          ENTRY
 195   1        trace(%0C)
 196   2        empty3
 197            DO
 198   3          IF tok <> IDENT THEN EXIT FI
 199   4          o, err := declare
 200   5          IF err <> 255 THEN
 201   6            error(err)
 202   7            o := NIL
 203              FI
 204   8          next
 205   9          IF tok <> ASSIGN THEN
 206  10            error(44)
 207              ELSE
 208  11            next
 209              FI
 210  12          t, v := constexpr
 211  13          IF t = NONE THEN
 212  14            error(80)
 213              ELSE
 214  15            IF o <> NIL THEN
 215  16              o^.val := v
 216  17              o^.kind := OCONST
 217  18              dbgsym(o)
 218                FI
 219              FI
 220            OD
 221  19      END constdecls
 222        
 223          ! One class of declarations. !
 224          declare1 PROCEDURE
 225          ENTRY
 226   1        trace(%0B)
 227   2        empty3
 228   3        IF tok
 229            CASE KEXTERN THEN
 230   4          next
 231   5          declclass := OEXTERN
 232   6          vardecls
 233            CASE KGLOBAL THEN
 234   7          next
 235   8          declclass := OGLOBAL
 236   9          vardecls
 237            CASE KINTERN THEN
 238  10          next
 239  11          declclass := OINTERN
 240  12          vardecls
 241            CASE KCONST THEN
 242  13          next
 243  14          declclass := OCONST
 244  15          constdecls
 245            CASE KTYPE THEN
 246  16          next
 247  17          declclass := OTYPE
 248  18          typedecls
 249            ELSE
 250  19          error(62)
 251  20          skipdecl
 252            FI
 253  21      END declare1
 254        
 255        GLOBAL
 256        
 257          ! The module: NAME MODULE declarations END NAME. !
 258          compmod PROCEDURE
 259          LOCAL
 260            id PB
 261          ENTRY
 262   1        trace(%0A)
 263   2        empty3
 264   3        next
 265   4        IF tok <> IDENT THEN
 266   5          error(61)
 267   6          skipdecl
 268            ELSE
 269   7          id := addname(ident)
 270   8          puthead
 271   9          next
 272  10          IF tok = KMODULE THEN
 273  11            next
 274              ELSE
 275  12            error(61)
 276  13            skipdecl
 277              FI
 278            FI
 279            DO
 280  14          IF tok = KEND THEN EXIT FI
 281  15          declare1
 282            OD
 283  16        next
 284  17        IF tok = IDENT THEN
 285  18          IF same(ident, id, 0) = 0 THEN error(5) FI
 286            ELSE
 287  20          error(61)
 288            FI
 289  21        next
 290  22        IF tok <> EOFTOK THEN
 291  23          error(198)
 292              DO
 293  24            next
 294  25            IF tok = EOFTOK THEN EXIT FI
 295              OD
 296            FI
 297  26        endline
 298  27        endmodule
 299  28        chkfree
 300  29      END compmod
 301        
 302          ! The bytes to the next multiple of align. !
 303          padding PROCEDURE (pos WORD, align BYTE) RETURNS (r WORD)
 304          ENTRY
 305   1        IF align = 1 THEN
 306   2          r := 0
 307            ELSE
 308   3          r := WORD align - pos MOD WORD align
 309   4          IF WORD align = r THEN r := 0 FI
 310            FI
 311   6      END padding
 312        
 313        END pard2
