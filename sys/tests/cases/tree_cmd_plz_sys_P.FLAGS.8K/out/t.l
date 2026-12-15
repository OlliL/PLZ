plzsys 0.00                              
   1        ! P.FLAGS.8K.p: /usr/bin/plzsys 0x4cc6..0x4cde (PLZ/SYS), its data 0x6514..0x655c: the flags of the target machine and
   2          of the options !
   3        
   4        flags MODULE
   5        
   6        TYPE
   7          PB ^BYTE
   8        
   9        INTERNAL
  10          sccsid ARRAY [* BYTE] := '@[$]P.FLAGS.8K.p%T1.1 11/05/81 10:36:51 - 87wega3.2c.%00'
  11          txtarget ARRAY [* BYTE] := 'U8000NS'
  12        
  13        GLOBAL
  14          target PB := #txtarget[0]  ! the name of the target machine (-t) for the head of the listing !
  15          targetlen WORD := 7
  16          machine BYTE := 2  ! U80, U8000S (segmented), U8000NS !
  17          evenalign BYTE := 2  ! the alignment of words: 1 none, 2 even addresses !
  18          bytelow BYTE  ! 1: a byte on the stack lies at the lower address of its word !
  19          noext BYTE  ! %FF for the U80: no LONG, no structures as values !
  20          debug BYTE := 1  ! 0 with -nd: no names, types and line numbers for the debugger !
  21          debugcon BYTE := 1  ! 0 with -nc: no constants for the debugger !
  22          tracing BYTE  ! 1 with -x: the Z code is traced !
  23          dumping BYTE  ! not 0: the object table is printed; never set !
  24        
  25        GLOBAL
  26        
  27          ! Empty; called at the end. !
  28          empty2 PROCEDURE
  29          ENTRY
  30   1      END empty2
  31        
  32          ! Empty; nearly every procedure calls it first. !
  33          empty3 PROCEDURE
  34          ENTRY
  35   1      END empty3
  36        
  37        END flags
