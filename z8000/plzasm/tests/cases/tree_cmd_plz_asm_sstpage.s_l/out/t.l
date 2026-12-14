

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! sstpage.s: /bin/as 0x1668..0x16da (PLZ/ASM; u8as: s.sstpag, the end of the name guessed), with its data
                      2   0x02c4..0x02ce: the memory of as by brk (_getmem: blocks of %2000 up to %F000; _stpage: the block getmem gave
                      3   becomes the current one); the names of the data are those of u8as. !
                      4 
                      5 sstpage MODULE
                      6 
                      7 EXTERNAL
                      8 _brk PROCEDURE
                      9 _end LABEL
                     10 
                     11 GLOBAL
0000 0000            12 _chlen0 WORD := 0
0002 0000            13 _chunk0 WORD := 0
0004 0000            14 _chlen1 WORD := 0
0006 0000            15 _chunk1 WORD := 0
0008 0000*           16 curtop WORD := _end
                     17 
                     18 GLOBAL
0000                 19 _getmem PROCEDURE
                     20 ENTRY
0000 93F5            21 	push @r15,r5
0002 93F7            22 	push @r15,r7
0004 6105  0008'     23 	ld r5,curtop
0008 0B05  0000      24 	cp r5,#0
000C E61D            25 	jr eq,gm3
000E 6F05  0006'     26 	ld _chunk1,r5
0012 0105  2000      27 	add r5,#%2000
0016 E70B            28 	jr c,gm1
0018 0B05  F000      29 	cp r5,#%F000
                     30 #ifdef SHIPPED
             **** ERROR   91
                     31 ! a block of %2000 while it ends below %F000, the rest at the end; the original jumps the wrong way round and gives
                     32   the whole rest at the first call, so the stack keeps only what lies above %F000 (host/increments/170-plz.md 3.5.15) !
001C EF08            33 	jr nc,gm1
                     34 #else
             **** ERROR   91
001E E707            35 	jr c,gm1
                     36 #endif
             **** ERROR   91
0020 6F05  0008'     37 	ld curtop,r5
0024 A157            38 	ld r7,r5
0026 4D05  0004'     39 	ld _chlen1,#%2000
002A 2000  
002C E80B            40 	jr gm2
                     41 gm1:
002E 2105  F000      42 	ld r5,#%F000
0032 4305  0008'     43 	sub r5,curtop
0036 6F05  0004'     44 	ld _chlen1,r5
003A 2107  F000      45 	ld r7,#%F000
003E 4D05  0008'     46 	ld curtop,#0
0042 0000  
                     47 gm2:
0044 5F00  0000*     48 	call _brk
                     49 gm3:
0048 97F7            50 	pop r7,@r15
004A 97F5            51 	pop r5,@r15
004C 9E08            52 	ret
004E                 53 END _getmem
                     54 
004E                 55 _stpage PROCEDURE
                     56 ENTRY
004E 93F5            57 	push @r15,r5
0050 5F00  0000'     58 	call _getmem
0054 6105  0006'     59 	ld r5,_chunk1
0058 6F05  0002'     60 	ld _chunk0,r5
005C 4D05  0006'     61 	ld _chunk1,#0
0060 0000  
0062 6105  0004'     62 	ld r5,_chlen1
0066 6F05  0000'     63 	ld _chlen0,r5
006A 4D05  0004'     64 	ld _chlen1,#0
006E 0000  
0070 97F5            65 	pop r5,@r15
0072 9E08            66 	ret
0074                 67 END _stpage
                     68 
                     69 END sstpage

   3 errors
Assembly complete
