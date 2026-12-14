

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
000C E61C            25 	jr eq,gm3
000E 6F05  0006'     26 	ld _chunk1,r5
0012 0105  2000      27 	add r5,#%2000
0016 E70A            28 	jr c,gm1
0018 0B05  F000      29 	cp r5,#%F000
001C E707            30 	jr c,gm1
001E 6F05  0008'     31 	ld curtop,r5
0022 A157            32 	ld r7,r5
0024 4D05  0004'     33 	ld _chlen1,#%2000
0028 2000  
002A E80B            34 	jr gm2
                     35 gm1:
002C 2105  F000      36 	ld r5,#%F000
0030 4305  0008'     37 	sub r5,curtop
0034 6F05  0004'     38 	ld _chlen1,r5
0038 2107  F000      39 	ld r7,#%F000
003C 4D05  0008'     40 	ld curtop,#0
0040 0000  
                     41 gm2:
0042 5F00  0000*     42 	call _brk
                     43 gm3:
0046 97F7            44 	pop r7,@r15
0048 97F5            45 	pop r5,@r15
004A 9E08            46 	ret
004C                 47 END _getmem
                     48 
004C                 49 _stpage PROCEDURE
                     50 ENTRY
004C 93F5            51 	push @r15,r5
004E 5F00  0000'     52 	call _getmem
0052 6105  0006'     53 	ld r5,_chunk1
0056 6F05  0002'     54 	ld _chunk0,r5
005A 4D05  0006'     55 	ld _chunk1,#0
005E 0000  
0060 6105  0004'     56 	ld r5,_chlen1
0064 6F05  0000'     57 	ld _chlen0,r5
0068 4D05  0004'     58 	ld _chlen1,#0
006C 0000  
006E 97F5            59 	pop r5,@r15
0070 9E08            60 	ret
0072                 61 END _stpage
                     62 
                     63 END sstpage

   0 errors
Assembly complete
