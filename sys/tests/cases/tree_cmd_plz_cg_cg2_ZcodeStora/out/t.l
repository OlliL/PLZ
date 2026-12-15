plzsys 0.00                              
   1        ! ZcodeStora.p: /usr/lib/plzcg2 0xf4d2..0xfbbc (PLZ/SYS), its data 0xa2a6..0xa2dc: the nodes of the trees !
   2        
   3        zcodestora MODULE
   4        
   5        TYPE
   6          PB ^BYTE
   7          PNODE ^NODE
   8          NODE RECORD [op BYTE sub BYTE size BYTE tag BYTE sign BYTE first BYTE val WORD val2 WORD reg WORD off WORD depth BYTE 
   9          TMPL ARRAY [7 BYTE]
  10        
  11        EXTERNAL
  12          alloc PROCEDURE (WORD BYTE) RETURNS (PNODE)
  13          link PROCEDURE (PNODE)
  14          templates ARRAY [80 TMPL]
  15          zleft BYTE
  16          zcount WORD
  17        
  18        INTERNAL
  19          sccsid ARRAY [* BYTE] := '@[$]ZcodeStora.p%T1.1 11/05/81 12:35:43 - 87wega3.2c.%00'
  20        
  21        GLOBAL
  22        
  23          initzc PROCEDURE
  24          ENTRY
  25   1        zcount := 0
  26   2        zleft := 0
  27   3      END initzc
  28        
  29          zcpos PROCEDURE RETURNS (r WORD)
  30          ENTRY
  31   1        r := zcount
  32   2      END zcpos
  33        
  34          ! From element k of templates; its sons come from the stack. !
  35          newnode PROCEDURE (k BYTE, val WORD, val2 WORD) RETURNS (p PNODE)
  36          ENTRY
  37   1        p := alloc(0, 7)
  38   2        p^.op := templates[k][5]
  39   3        p^.sub := templates[k][6]
  40   4        p^.size := templates[k][2]
  41   5        p^.tag := templates[k][3]
  42   6        p^.sign := templates[k][4]
  43   7        p^.first := %FF
  44   8        p^.val := val
  45   9        p^.val2 := val2
  46  10        p^.nsons := 0
  47  11        p^.off := %FFFF
  48  12        p^.flags := 0
  49  13        p^.parent := NIL
  50  14        link(p)
  51  15        p := alloc(WORD p^.nsons * 2 + %16, 0)
  52  16      END newnode
  53        
  54          ! The sons stand backwards. !
  55          addson PROCEDURE (p PNODE, son PNODE)
  56          ENTRY
  57   1        p^.sons[p^.nsons] := son
  58   2        son^.parent := p
  59   3        p^.nsons += 1
  60   4      END addson
  61        
  62          nodeop PROCEDURE (p PNODE) RETURNS (r BYTE)
  63          ENTRY
  64   1        r := p^.op
  65   2      END nodeop
  66        
  67          nodesub PROCEDURE (p PNODE) RETURNS (r BYTE)
  68          ENTRY
  69   1        r := p^.sub
  70   2      END nodesub
  71        
  72          nodesize PROCEDURE (p PNODE) RETURNS (r BYTE)
  73          ENTRY
  74   1        r := p^.size
  75   2      END nodesize
  76        
  77          nodetag PROCEDURE (p PNODE) RETURNS (r BYTE)
  78          ENTRY
  79   1        r := p^.tag
  80   2      END nodetag
  81        
  82          nodesign PROCEDURE (p PNODE) RETURNS (r BYTE)
  83          ENTRY
  84   1        r := p^.sign
  85   2      END nodesign
  86        
  87          nodefirst PROCEDURE (p PNODE) RETURNS (r BYTE)
  88          ENTRY
  89   1        r := p^.first
  90   2      END nodefirst
  91        
  92          nodeval PROCEDURE (p PNODE) RETURNS (r WORD)
  93          ENTRY
  94   1        r := p^.val
  95   2      END nodeval
  96        
  97          nodeval2 PROCEDURE (p PNODE) RETURNS (r WORD)
  98          ENTRY
  99   1        r := p^.val2
 100   2      END nodeval2
 101        
 102          ! From 0, in the order of the Z code. !
 103          son PROCEDURE (p PNODE, k BYTE) RETURNS (r PNODE)
 104          ENTRY
 105   1        k := p^.nsons - k - 1
 106   2        IF SHORT_INTEGER k < 0 THEN
 107   3          r := NIL
 108            ELSE
 109   4          r := p^.sons[k]
 110            FI
 111   5      END son
 112        
 113          nodereg PROCEDURE (p PNODE) RETURNS (r WORD)
 114          ENTRY
 115   1        r := p^.reg
 116   2      END nodereg
 117        
 118          nodeoff PROCEDURE (p PNODE) RETURNS (r WORD)
 119          ENTRY
 120   1        r := p^.off
 121   2      END nodeoff
 122        
 123          nodedepth PROCEDURE (p PNODE) RETURNS (r BYTE)
 124          ENTRY
 125   1        r := p^.depth
 126   2      END nodedepth
 127        
 128          nodelen PROCEDURE (p PNODE) RETURNS (r WORD)
 129          ENTRY
 130   1        r := p^.len
 131   2      END nodelen
 132        
 133          nodesons PROCEDURE (p PNODE) RETURNS (r BYTE)
 134          ENTRY
 135   1        r := p^.nsons
 136   2      END nodesons
 137        
 138          nodeflags PROCEDURE (p PNODE) RETURNS (r BYTE)
 139          ENTRY
 140   1        r := p^.flags
 141   2      END nodeflags
 142        
 143          parent PROCEDURE (p PNODE) RETURNS (r PNODE)
 144          ENTRY
 145   1        r := p^.parent
 146   2      END parent
 147        
 148        INTERNAL
 149        
 150          setop PROCEDURE (p PB, op BYTE)
 151          ENTRY
 152   1        p^ := op
 153   2      END setop
 154        
 155        GLOBAL
 156        
 157          setsub PROCEDURE (p PNODE, op BYTE)
 158          ENTRY
 159   1        p^.sub := op
 160   2      END setsub
 161        
 162          setnsize PROCEDURE (p PNODE, size BYTE)
 163          ENTRY
 164   1        p^.size := size
 165   2      END setnsize
 166        
 167        INTERNAL
 168        
 169          setntag PROCEDURE (p PNODE, tag BYTE)
 170          ENTRY
 171   1        p^.tag := tag
 172   2      END setntag
 173        
 174          setsign PROCEDURE (p PNODE, sign BYTE)
 175          ENTRY
 176   1        p^.sign := sign
 177   2      END setsign
 178        
 179        GLOBAL
 180        
 181          setfirst PROCEDURE (p PNODE, first BYTE)
 182          ENTRY
 183   1        p^.first := first
 184   2      END setfirst
 185        
 186          setnval PROCEDURE (p PNODE, val WORD)
 187          ENTRY
 188   1        p^.val := val
 189   2      END setnval
 190        
 191          setnval2 PROCEDURE (p PNODE, val WORD)
 192          ENTRY
 193   1        p^.val2 := val
 194   2      END setnval2
 195        
 196          setson PROCEDURE (p PNODE, k BYTE, q PNODE)
 197          ENTRY
 198   1        k := p^.nsons - k - 1
 199   2        IF SHORT_INTEGER k >= 0 THEN p^.sons[k] := q FI
 200   4      END setson
 201        
 202          setnreg PROCEDURE (p PNODE, reg WORD)
 203          ENTRY
 204   1        p^.reg := reg
 205   2      END setnreg
 206        
 207          setnoff PROCEDURE (p PNODE, off WORD)
 208          ENTRY
 209   1        p^.off := off
 210   2      END setnoff
 211        
 212          setndepth PROCEDURE (p PNODE, depth BYTE)
 213          ENTRY
 214   1        p^.depth := depth
 215   2      END setndepth
 216        
 217          setnlen PROCEDURE (p PNODE, len WORD)
 218          ENTRY
 219   1        p^.len := len
 220   2      END setnlen
 221        
 222          addflag PROCEDURE (p PNODE, flag BYTE)
 223          ENTRY
 224   1        p^.flags := p^.flags OR flag
 225   2      END addflag
 226        
 227        END zcodestora
