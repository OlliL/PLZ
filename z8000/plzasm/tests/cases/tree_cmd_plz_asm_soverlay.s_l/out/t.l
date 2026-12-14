

plzasm    1.6                                  
LOC    OBJ CODE    STMT SOURCE STATEMENT

                      1 ! soverlay.s: /bin/as 0x16da..0x16f4 (PLZ/ASM; u8as: s.sovrla, the end of the name guessed), with its data
                      2   0x02ce..0x02d0: the call of the overlay loader (_overlay); its result in overror. !
                      3 
                      4 soverlay MODULE
                      5 
                      6 EXTERNAL
                      7 _sasov PROCEDURE
                      8 _ovbase WORD
                      9 _ovfflag WORD
                     10 
                     11 GLOBAL
0000 0000            12 overror WORD := 0
                     13 
                     14 GLOBAL
0000                 15 _overlay PROCEDURE
                     16 ENTRY
0000 93F7            17 	push @r15,r7
0002 93F6            18 	push @r15,r6
0004 2107  0000*     19 	ld r7,#_ovbase
0008 6106  0000*     20 	ld r6,_ovfflag
000C 5F00  0000*     21 	call _sasov
0010 6F02  0000'     22 	ld overror,r2
0014 97F6            23 	pop r6,@r15
0016 97F7            24 	pop r7,@r15
0018 9E08            25 	ret
001A                 26 END _overlay
                     27 
                     28 END soverlay

   0 errors
Assembly complete
