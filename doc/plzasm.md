# PLZ/ASM for the Z8000

*Deutsche Fassung: [plzasm.de.md](plzasm.de.md)*

**Contents**

- [1. A first module](#1-a-first-module)
- [2. Statements](#2-statements)
- [3. Operands](#3-operands)
- [4. Assembly-time expressions](#4-assembly-time-expressions)
- [5. Sections, the location counter and directives](#5-sections-the-location-counter-and-directives)
- [6. The kernel in PLZ/ASM](#6-the-kernel-in-plzasm)
- [7. The instructions of the Z8000](#7-the-instructions-of-the-z8000)
- [8. Differences from the Zilog manual](#8-differences-from-the-zilog-manual)

PLZ/ASM is the assembler member of the PLZ family: Z8000 machine instructions written inside the structure of the PLZ
kernel (doc/plz.md), with its modules, declarations, procedures and structured statements. This document describes
what PLZ/ASM adds to the kernel: the statements and operands of the processor, assembly-time expressions, the
directives, sections and the location counter, and the list of instructions.

The language described is the one `plzasmz8000` accepts (z8000/plzasm; it behaves as plzasm 1.6 of the WEGA system).
Where it differs from Zilog's *Z8000 PLZ/ASM Assembly Language Programming Manual* (1979), the program is followed;
such places were measured and are marked. How to run the assembler (options, listing, object formats) is in
z8000/plzasm/README.md.

Examples are written in lower case, as most PLZ/ASM sources are; keywords, registers and mnemonics may be written all
in capitals or all in lower case (doc/plz.md 2.3).

## 1. A first module

    hello MODULE
    CONSTANT
      CR := %0D
    EXTERNAL
      putc PROCEDURE                 ! prints the byte in rl7 !
    INTERNAL
      text ARRAY [* BYTE] := 'Hello%R'
    GLOBAL
    main PROCEDURE
      ENTRY
        ld   r5,#text                ! r5: the next byte !
        DO
          ldb  rl7,@r5
          call putc
          cpb  rl7,#CR
          IF EQ THEN EXIT FI
          inc  r5,#1
        OD
        ret
    END main
    END hello

The module, its declaration groups, the procedure and DO/IF are the kernel's; the lines inside are Z8000
instructions with their operands.

## 2. Statements

### 2.1 Form

Inside a procedure body (after ENTRY) a statement is a kernel statement (IF, DO, EXIT, REPEAT) or an instruction:

    [label ':']* mnemonic [operand (',' operand)*]

    loop: ld   r0,@r1                ! a label, a mnemonic, two operands !
          add  r0,#2
          djnz r3,loop

As everywhere in PLZ, line ends are blanks: one line may hold several statements, a statement may span lines. The
comma between operands is a blank too; it is written for the reader. The destination operand comes before the
source.

### 2.2 Labels

A label marks the address of the statement after it: an identifier followed by a colon, `name:`; several labels may
stand before one statement, and a DO may carry one (doc/plz.md 8.3).

Scope: a label is INTERNAL (known in the whole module) unless declared otherwise. A `LABEL` declaration gives it
another scope:

    GLOBAL
      restart LABEL                  ! known to other modules !
    INTERNAL
    p PROCEDURE
      LOCAL
        retry LABEL                  ! known only in p !
      ENTRY
        ...

A label may be used before it is defined, except a LOCAL one, which must be declared in the LOCAL part first.
Labels of the form `$n` (a dollar sign and a decimal number, `$1:`, `$20:`) are always local to their procedure and
need no declaration:

    $1: dec  r2,#1
        jr   nz,$1

A procedure's name is a label too: the address of the first statement of its body.

### 2.3 Data in the code: BVAL, WVAL, LVAL

    BVAL constant_expression         one byte
    WVAL constant_expression         one word
    LVAL constant_expression         one long word

They place a value at the current location, among the instructions; useful for tables in the code or for an
instruction the assembler has no mnemonic for. WVAL and LVAL are aligned to an even address.

### 2.4 JPR and CALLR

Two pseudo instructions choose the shortest form of a jump or call:

    JPR [cc ','] target              JR when the target is in range, else JP
    CALLR target                     CALR when the target is in range, else CALL

The choice is made once all the labels of the section are placed. A target in another section or module always
gets the long form.

## 3. Operands

### 3.1 Registers

| Written | Meaning |
|---|---|
| `R0` … `R15` | the 16-bit registers; R15 is the stack pointer (in segmented mode RR14) |
| `RH0` … `RH7`, `RL0` … `RL7` | the high and low bytes of R0 … R7 |
| `RR0`, `RR2`, … `RR14` | 32-bit register pairs (RR0 = R0:R1) |
| `RQ0`, `RQ4`, `RQ8`, `RQ12` | 64-bit register quadruples (for MULTL and DIVL) |
| `FLAGS`, `FCW`, `REFRESH`, `PSAP`, `PSAPSEG`, `PSAPOFF`, `NSP`, `NSPSEG`, `NSPOFF` | control registers (LDCTL) |

The byte instructions (suffix B) take byte registers, the long instructions (suffix L) register pairs.

### 3.2 Addressing modes

| Mode | Written | Operand |
|---|---|---|
| immediate | `#expression` | the value itself |
| register | `R5`, `RL2`, `RR4` | the register |
| indirect register | `@R5` (segmented `@RR4`) | the memory word the register points to |
| direct address | `expression` | the memory at that address |
| indexed | `expression(R5)` | the memory at the address plus R5 |
| relative | `expression` | an address near the instruction (JR, DJNZ, CALR, LDR, LDAR) |
| based | `R5(#expression)` (segmented `RR4(#…)`) | the memory at R5 plus a constant |
| based indexed | `R5(R6)` (segmented `RR4(R6)`) | the memory at R5 plus R6 |

R0 cannot be the address register of indirect, indexed or based modes. Which modes an instruction takes is given
for each instruction in the Zilog manuals; the assembler reports an operand it does not take as an error.

A variable used as an operand is its *address* (a direct address): `ld r0,count` loads the word stored at count.
With `#` it is the address as a value: `ld r0,#count` loads the address itself. Components are selected at assembly
time: `table[3]`, `rec.field`, `grid[1 2]` (doc/plz.md 6.4); the address of an element known only at run time is
reached by the indexed or based modes, `table(r3)`.

`$` is the location counter, the address of the first byte of the current instruction: `jr $` loops on itself.

### 3.3 Condition codes

JP, JR, RET, TCC and the kernel's IF take a condition code (CALL takes none):

| Code | True when | | Code | True when |
|---|---|---|---|---|
| `Z` `EQ` | zero, equal | | `NZ` `NE` | not zero, not equal |
| `C` `ULT` | carry, unsigned less than | | `NC` `UGE` | no carry, unsigned greater or equal |
| `PL` | plus (sign clear) | | `MI` | minus (sign set) |
| `OV` `PE` | overflow, parity even | | `NOV` `PO` | no overflow, parity odd |
| `LT` | less than (signed) | | `GE` | greater or equal (signed) |
| `LE` | less or equal (signed) | | `GT` | greater than (signed) |
| `ULE` | unsigned less or equal | | `UGT` | unsigned greater than |
| `NT` | always (no test; the same as no condition) | | | |

The flags for SETFLG, RESFLG and COMFLG are `C Z S P V`; the interrupt bits for EI and DI are `VI NVI`. All these
names are reserved, in capitals and in lower case: a variable cannot be called `c`, `p` or `z`.

### 3.4 Segmented addresses

In segmented mode (`$SEGMENTED`, 5.6) an address has a 7-bit segment number and a 16-bit offset. The assembler
writes a direct address in the long form, two words `8s00 offset` (s the segment), or, for an offset below 256, in
the short form of one word `ss oo` when the operand is written between bars:

    ld   r5,var                      ! long form: two words !
    ld   r5,|var|                    ! short form: one word !
    ldl  rr2,#var                    ! the segmented address as a long value !
    ld   r2,#SEG var                 ! only the segment word: %8s00 !
    ld   r3,#OFFSET var              ! only the offset !
    ldl  rr4,#<<3>>%1234             ! segment 3, offset %1234 written out !

`SEG` and `OFFSET` apply to a whole address expression; no operator may follow them (`SEG (p+4)` is right,
`(SEG p)+4` is not). Segments are given to the sections by the linker.

## 4. Assembly-time expressions

### 4.1 Values and operators

Every expression the assembler computes (constants, immediate values, addresses with an offset, array sizes) is a
32-bit value, computed unsigned modulo 2^32; the instruction takes its low 4, 8, 16 or 32 bits and reports a value
that does not fit (error 120 for an initial value too large).

| Precedence | Operators |
|---|---|
| highest | unary `+ -`, `LNOT` (bitwise complement) |
| | `* / MOD` (unsigned), `SHL SHR` (logical shifts), `LAND` (bitwise and) |
| | `+ -`, `LOR` (bitwise or), `LXOR` (bitwise exclusive or) |
| lowest | relations `= <> < <= > >=` (unsigned) |

Operators of equal precedence go from left to right; parentheses group. `SIZEOF` gives the size of a type or variable
(doc/plz.md 6.5).

    LIMIT := 4 * REC_LEN + 2
    MASK  := LNOT %0F LAND %FF        ! %F0 !
    HIGH  := VALUE SHR 8
    ld    r0,#(BUF_END - BUF_START) / 2

Notes on the operators, measured with plzasmz8000:

- `/` and `MOD` by 0 give the left operand and 0.
- A negative shift count shifts the other way (`16 SHR -1` is 32); a count of 32 or more gives 0 (plzasm 1.6 itself
  handles counts of 0 and of 32 or more wrongly; z8000/plzasm/README.md lists what plzasmz8000 fixes).
- A relation gives 0 when false. True is -1 (all bits set) in what is computed while the source is read (CONSTANT
  definitions, array sizes), but `%00FF00FF` in an initial value or an operand (`x LONG := (2 < 5)` stores
  `00FF 00FF`).
- The keywords AND, OR, XOR and NOT of PLZ/SYS are instruction mnemonics here, not operators (`3 AND 1` is an error).

### 4.2 Absolute, relocatable and external expressions

An expression has a *mode*, which tells how the linker must complete it:

- **absolute**: constants and absolute labels, combined freely; also the difference of two labels of one section.
- **relocatable**: one label of a relocatable section, plus or minus an absolute value (`loop+2`, `table+2*4`).
- **external**: one EXTERNAL name, plus or minus an absolute value (`count+2`).

Anything else (two labels added, a label multiplied, an external combined with a label) is an error, since the linker
could not complete it with one addition.

    jp   z,loop+6                    ! relocatable: right !
    ld   r5,#(end_tab - tab)         ! absolute: right !
    ld   r5,#tab * 2                 ! a relocatable value multiplied: error !

An initial value may be an address: `ptr WORD := buffer` stores the address of buffer (the form `:= #buffer` of the
manual is error 112 in plzasm 1.6).

## 5. Sections, the location counter and directives

### 5.1 Sections

Every byte the assembler makes belongs to a *section*, which the linker places in memory. Without directives a module
has two: the data section NAME_d for the variables and the program section NAME_p for the procedures (NAME the
module's name; `_D` and `_P` when the name starts with a capital).

`$SECTION name` sends what follows into the section of that name, made at its first use; it lasts until the next
$SECTION or $SDEFAULT. Whether a section holds code, data or bss is told by the end of its name:

| Name ends in | Kind |
|---|---|
| `_p` or `_P` | code |
| `_b` or `_B` | bss: space only, no values (values written there are dropped) |
| anything else | data |

    $SECTION vectors_p               ! code !
    $SECTION tables                  ! data !
    $SECTION buffers_b               ! uninitialized space !
    $SDEFAULT                        ! back to NAME_d and NAME_p !

A module has at most 15 sections (error 186 for more). A relative jump (JR, DJNZ, CALR) must stay in its section.

### 5.2 The location counter: $ABS and $REL

Each section has a location counter: the address at which the next byte goes. It normally counts from 0 of the
section's part in this module (*relocatable*: the linker adds where the section ends up).

    $ABS [address]                   absolute: the following bytes go to this address
    $REL [offset]                    relocatable again, at the offset given or where it was

$ABS and $REL apply to the current section; at module level with the default sections that is the data section,
inside a procedure body the code. Labels placed under $ABS are absolute.

    vectors PROCEDURE
    ENTRY
      $ABS %0000
      WVAL 0  WVAL %4000  WVAL start
      $REL
    END vectors

Only the Zilog object format (`plzasmz8000 -z`) can hold bytes at absolute addresses; plzld places them
(ld/README.md), but not those of a segmented module (the record has no segment). With the s.out format a statement that makes bytes under $ABS is error 8, and its bytes are written
anyway at that offset of the section, over what is there (measured: `$ABS %0000` with WVALs in a procedure
overwrites the first words of the module's code).

### 5.3 $EVEN

`$EVEN` moves the location counter to the next even address. Words, long words and structures are aligned anyway
(doc/plz.md 6.1); $EVEN is for a byte or a label that must be even.

### 5.4 $CODE and $DATA

- `$CODE … $DATA` at module level: the statements between them are code outside any procedure (labels and
  instructions), placed in the current section; with the default sections that is the data section (measured), so
  a `$SECTION name_p` before it puts the code among the code:

      $CODE
      reset: ld r15,#stack_top
             jp main
      $DATA

- `$DATA … $CODE` inside a procedure body: plzasm 1.6 accepts statements there (BVAL, WVAL, instructions) and places
  them in the code at that point, as without the directives; declarations are error 62 (measured).

### 5.5 Conditional assembly

    $IF condition $THEN
      ...
    [$ELSE
      ...]
    $FI

The lines between are assembled only when the condition holds; $IF blocks nest, and $THEN may be omitted. The
condition is one of:

- a constant name: true when its value is not 0;
- any other name: true when it is defined;
- `$SEGMENTED` or `$NONSEGMENTED`: the mode of the module.

      CONSTANT
        DEBUG := 1
      $IF DEBUG $THEN
        call trace
      $FI

### 5.6 $SEGMENTED and $NONSEGMENTED

`$SEGMENTED` assembles the module for the segmented Z8001 (addresses with segment numbers, register pairs as address
registers, 3.4); `$NONSEGMENTED` (the default) for the non-segmented Z8002 or the non-segmented mode of the Z8001.
The directive must come before the first code (error 184 after it).

### 5.7 The listing

These directives change only the listing (`-l`):

| Directive | Effect |
|---|---|
| `$LISTOFF` | stop listing; they nest, each `$LISTON` undoes one |
| `$LISTON` | list again |
| `$PAGE` | start a new page |
| `$LISTON $TTY` / `$LISTOFF $TTY` | a narrow listing for a terminal (no statement numbers, two bytes per line) / the normal one |
| `$LISTOFF $BEX` / `$LISTON $BEX` | only the first line of bytes of each statement / all of them |

### 5.8 Placement of directives

A directive starts a line (error 185 otherwise). Directives are reserved words written with the dollar sign, in
capitals or lower case.

## 6. The kernel in PLZ/ASM

The kernel (doc/plz.md) takes these forms in PLZ/ASM:

- **Constants** are 32-bit and unsigned; a constant may rename a keyword (`ACC := R5`).
- **Types** give sizes only; BYTE and SHORT_INTEGER, WORD and INTEGER, LONG and LONG_INTEGER are interchangeable. There
  are no pointer types; addresses are WORDs (LONGs in segmented mode) and `#name` is the address of a name.
- **Variables** of every class are static, LOCAL ones too (their name is local, their storage is in the data
  section); LOCAL variables may have initial values. Record field names are shared by the module.
- **Initial values** have no repetition `...` and no list of constructors for several structured variables (error
  42 in plzasm 1.6, though the manual has both).
- **Procedures** have no parameters or results. The name labels the first instruction; a procedure is called with
  CALL (or CALR, CALLR) and returns with RET, which must be written: without it, execution runs into what follows
  END. Parameters are passed in registers or memory as the program likes.
- **IF** tests a condition code (3.3); it becomes one jump on the opposite condition, and a jump over the ELSE part.
- **IF … CASE**: the selector is a register (byte, word or long), each value a source operand of CP, CPB or CPL; the
  assembler makes a compare and a jump per value. A value without `#` is a memory address (`CASE 1` compares with the
  word at address 1).
- **DO, EXIT, REPEAT** become jumps, JR where the distance allows, else JP.

## 7. The instructions of the Z8000

Suffix `B` is the byte form, `L` the long word form, no suffix the word form. Operands: `dst` destination, `src`
source, `r` a counting register, `cc` a condition code. Instructions marked † are privileged (system mode only).

### 7.1 Load and exchange

| Mnemonic | Operands | Action |
|---|---|---|
| CLR CLRB CLRL | dst | Set the destination to zero. |
| EX EXB | dst,src | Exchange the contents of the two operands. |
| LD LDB LDL | dst,src | Copy the source to the destination. |
| LDA | dst,src | Load the address of the source operand into a register. |
| LDAR | dst,src | Load the address of a location relative to the program counter. |
| LDK | dst,src | Load a constant from 0 to 15 into a word register. |
| LDM | dst,src,num | Copy num words between consecutive registers and memory. |
| LDR LDRB LDRL | dst,src | Load or store a location addressed relative to the program counter. |
| POP POPL | dst,src | Take a word (long) from the stack addressed by src into dst. |
| PUSH PUSHL | dst,src | Put a word (long) onto the stack addressed by dst. |

### 7.2 Arithmetic

| Mnemonic | Operands | Action |
|---|---|---|
| ADC ADCB | dst,src | Add the source and the carry flag to the destination. |
| ADD ADDB ADDL | dst,src | Add the source to the destination. |
| CP CPB CPL | dst,src | Compare: subtract the source from the destination for the flags only. |
| DAB | dst | Adjust a byte to two BCD digits after an addition or subtraction. |
| DEC DECB | dst,src | Subtract a constant from 1 to 16 from the destination. |
| DIV DIVL | dst,src | Divide a long (quad) register by the source: quotient and remainder. |
| EXTS EXTSB EXTSL | dst | Extend the sign of the low half into the high half of a register. |
| INC INCB | dst,src | Add a constant from 1 to 16 to the destination. |
| MULT MULTL | dst,src | Multiply, giving a long (quad) result in the register. |
| NEG NEGB | dst | Negate (two's complement) the destination. |
| SBC SBCB | dst,src | Subtract the source and the carry flag from the destination. |
| SUB SUBB SUBL | dst,src | Subtract the source from the destination. |

### 7.3 Logical

| Mnemonic | Operands | Action |
|---|---|---|
| AND ANDB | dst,src | Bitwise and of source and destination. |
| COM COMB | dst | Complement every bit of the destination. |
| OR ORB | dst,src | Bitwise or of source and destination. |
| TCC TCCB | cc,dst | Set bit 0 of the destination when the condition holds. |
| TEST TESTB TESTL | dst | Set the flags by the value of the destination (or with zero). |
| XOR XORB | dst,src | Bitwise exclusive or of source and destination. |

### 7.4 Program control

| Mnemonic | Operands | Action |
|---|---|---|
| CALL | dst | Push the return address and jump to the destination. |
| CALR | dst | Call a procedure at a relative address (±4 KiB). |
| DJNZ DBJNZ | r,dst | Decrement a word (byte) register and jump back while it is not zero. |
| IRET † | | Return from an interrupt or trap: restore the status and the program counter. |
| JP | [cc,]dst | Jump to the destination (when the condition holds). |
| JR | [cc,]dst | Jump to a relative address (−256 … +254 bytes) when the condition holds. |
| RET | [cc] | Return from a procedure (when the condition holds). |
| SC | src | System call: a trap with the number src (0 … 255). |

### 7.5 Bit manipulation

| Mnemonic | Operands | Action |
|---|---|---|
| BIT BITB | dst,src | Test one bit of the destination: Z set when it is 0. |
| RES RESB | dst,src | Clear one bit of the destination. |
| SET SETB | dst,src | Set one bit of the destination. |
| TSET TSETB | dst | Test the high bit (into S) and set all bits: a semaphore. |

### 7.6 Rotate and shift

| Mnemonic | Operands | Action |
|---|---|---|
| RL RLB | dst,src | Rotate left by 1 or 2 bits. |
| RLC RLCB | dst,src | Rotate left through the carry by 1 or 2 bits. |
| RLDB | dst,src | Rotate a BCD digit left between two bytes. |
| RR RRB | dst,src | Rotate right by 1 or 2 bits. |
| RRC RRCB | dst,src | Rotate right through the carry by 1 or 2 bits. |
| RRDB | dst,src | Rotate a BCD digit right between two bytes. |
| SDA SDAB SDAL | dst,src | Shift arithmetic by the count in a register (left if positive, right if negative). |
| SDL SDLB SDLL | dst,src | Shift logical by the count in a register. |
| SLA SLAB SLAL | dst,src | Shift left arithmetic by a constant count. |
| SLL SLLB SLLL | dst,src | Shift left logical by a constant count. |
| SRA SRAB SRAL | dst,src | Shift right arithmetic (keeping the sign) by a constant count. |
| SRL SRLB SRLL | dst,src | Shift right logical by a constant count. |

### 7.7 Block transfer and strings

| Mnemonic | Operands | Action |
|---|---|---|
| CPD CPDB | dst,src,r,cc | Compare a register with memory, step the address down, count r down. |
| CPDR CPDRB | dst,src,r,cc | Repeat CPD until the condition holds or r reaches zero. |
| CPI CPIB | dst,src,r,cc | Compare a register with memory, step the address up, count r down. |
| CPIR CPIRB | dst,src,r,cc | Repeat CPI until the condition holds or r reaches zero (a search). |
| CPSD CPSDB | dst,src,r,cc | Compare two memory strings, step both addresses down. |
| CPSDR CPSDRB | dst,src,r,cc | Repeat CPSD until the condition holds or r reaches zero. |
| CPSI CPSIB | dst,src,r,cc | Compare two memory strings, step both addresses up. |
| CPSIR CPSIRB | dst,src,r,cc | Repeat CPSI until the condition holds or r reaches zero. |
| LDD LDDB | dst,src,r | Copy one element, step both addresses down, count r down. |
| LDDR LDDRB | dst,src,r | Copy a block downwards (r elements). |
| LDI LDIB | dst,src,r | Copy one element, step both addresses up, count r down. |
| LDIR LDIRB | dst,src,r | Copy a block upwards (r elements). |
| TRDB | dst,src,r | Translate a byte through a table, step the address down. |
| TRDRB | dst,src,r | Translate a block of bytes through a table, downwards. |
| TRIB | dst,src,r | Translate a byte through a table, step the address up. |
| TRIRB | dst,src,r | Translate a block of bytes through a table, upwards. |
| TRTDB | src1,src2,r | Look a byte up in a table into RH1, step the address down. |
| TRTDRB | src1,src2,r | Repeat TRTDB until a non-zero table entry or r reaches zero. |
| TRTIB | src1,src2,r | Look a byte up in a table into RH1, step the address up. |
| TRTIRB | src1,src2,r | Repeat TRTIB until a non-zero table entry or r reaches zero. |

### 7.8 Input and output (all privileged)

| Mnemonic | Operands | Action |
|---|---|---|
| IN INB † | dst,src | Read a word (byte) from an I/O port. |
| IND INDB † | dst,src,r | Read from a port into memory, step the address down. |
| INDR INDRB † | dst,src,r | Read a block from a port into memory, downwards. |
| INI INIB † | dst,src,r | Read from a port into memory, step the address up. |
| INIR INIRB † | dst,src,r | Read a block from a port into memory, upwards. |
| OUT OUTB † | dst,src | Write a word (byte) to an I/O port. |
| OUTD OUTDB † | dst,src,r | Write from memory to a port, step the address down. |
| OTDR OTDRB † | dst,src,r | Write a block from memory to a port, downwards. |
| OUTI OUTIB † | dst,src,r | Write from memory to a port, step the address up. |
| OTIR OTIRB † | dst,src,r | Write a block from memory to a port, upwards. |
| SIN SINB † | dst,src | Read from a special I/O port (as IN). |
| SIND SINDB, SINDR SINDRB, SINI SINIB, SINIR SINIRB † | dst,src,r | The block forms of IND … INIR on special I/O ports. |
| SOUT SOUTB † | dst,src | Write to a special I/O port (as OUT). |
| SOUTD SOUTDB, SOTDR SOTDRB, SOUTI SOUTIB, SOTIR SOTIRB † | dst,src,r | The block forms of OUTD … OTIR on special I/O ports. |

### 7.9 CPU control

| Mnemonic | Operands | Action |
|---|---|---|
| COMFLG | flags | Complement the flags named (C Z S P V). |
| DI † | int | Disable the vectored (VI) and/or non-vectored (NVI) interrupts. |
| EI † | int | Enable the vectored and/or non-vectored interrupts. |
| HALT † | | Stop until an interrupt or reset. |
| LDCTL LDCTLB † | dst,src | Load from or into a control register (FLAGS with LDCTLB). |
| LDPS † | src | Load the program status (FCW and PC) from memory. |
| MBIT † | | Test the multi-micro input line (into S). |
| MREQ † | dst | Request the multi-micro bus; the result in Z and S. |
| MRES † | | Clear the multi-micro output line. |
| MSET † | | Set the multi-micro output line. |
| NOP | | Do nothing. |
| RESFLG | flags | Clear the flags named. |
| SETFLG | flags | Set the flags named. |

### 7.10 The floating point unit (EPU, option -f)

With `-f` the assembler accepts the instructions of the Z8070 floating point unit, an *extended processing unit*
(EPU) of the Z8000. When the system has no Z8070, the CPU traps on them and software carries them out; on WEGA the
kernel's floating point emulator does. The source of this section is Zilog's description of the Z8070 and of its
software emulation package (*1983/84 Components Data Book*, pp. 665 and 831–837); the operand forms are those
plzasmz8000 accepts.

The unit has eight 80-bit registers `F0` … `F7`, holding numbers in the extended (80-bit) format in which it computes.
An instruction `Fxxx` takes an extended source, `FxxxS` a single (32-bit) and `FxxxD` a double (64-bit) precision one;
the source may be an F register, a CPU register (`Rn`, `RRn`, `RQn`) or memory (`@Rn`, segmented `@RRn`), the
destination is an F register unless the table says otherwise.

| Mnemonics | Operands | Action |
|---|---|---|
| FADD FADDS FADDD | dst,src | dst := dst + src. |
| FSUB FSUBS FSUBD | dst,src | dst := dst − src. |
| FMUL FMULS FMULD | dst,src | dst := dst × src. |
| FDIV FDIVS FDIVD | dst,src | dst := dst / src. |
| FSQR FSQRS FSQRD | dst,src | dst := the square root of src. |
| FREMSTEP | dst,src | One step of the remainder dst REM src (both F); a flag in the CPU's FCW tells whether more steps are needed. |
| FABS FABSS FABSD | dst,src | dst := the absolute value of src. |
| FNEG FNEGS FNEGD | dst,src | dst := −src. |
| FINT FINTS FINTD | dst,src | dst := src rounded to an integer, kept in floating point. |
| FCLR | dst | dst := +0. |
| FLD FLDS FLDD | dst,src | Load an F register, or store one into a CPU register or memory (with conversion to single or double). |
| FLDBCD | dst,src | Load a decimal integer (80-bit BCD) converting it to floating point, or store an F register as BCD. |
| FLDIL FLDIQ | dst,src | Load a binary long (quad) integer converting it to floating point, or store an F register as such an integer (rounded by the rounding mode). |
| FLDTL FLDTQ | dst,src | Store an F register as a long (quad) integer, truncated. |
| FLDM | dst,src,n | Load or store n F registers. |
| FCP FCPS FCPD | dst,src | Compare dst with src; set the unit's compare flags. |
| FCPX FCPXS FCPXD | dst,src | As FCP, and raise the invalid exception when the operands are unordered (a NaN). |
| FCPF | dst,src | Compare two F registers and put the result into the flags of the CPU's FCW. |
| FCPFX | dst,src | As FCPF, raising the invalid exception when unordered. |
| FCPZ | dst | Compare an F register with 0 and put the result into the CPU's flags. |
| FCPZX | dst | As FCPZ, raising the invalid exception when unordered. |
| FLDCTL | dst,src | Load a control or status register of the unit from a CPU register or memory, or store it. |
| FLDCTLB | dst | Load the compare flags into the flags of the CPU's FCW. |
| FSETFLG FRESFLG | flags | Set (clear) the named exception flags. |
| FSETTRAP FRESTRAP | traps | Enable (disable) the traps of the named exceptions. |
| FSETMODE | modes | Set the arithmetic modes. |
| FNORM FNORMS FNORMD | dst,src | Normalize src into dst (read from the name; not in Zilog's tables). |
| FEXM | dst | Examine an F register (read from the name; not in Zilog's tables). |

Further names the assembler knows for these instructions:

- control and status registers (FLDCTL): `FFLAGS` (the flags), `USER` (the user control register: modes and trap
  enables), `PC1` (the address of the instruction that trapped), `FOP1`, `FOP2` (the operand registers of the
  emulator); the assembler also knows `PC2`, `SCON` and the register pairs `FF0`, `FF2`, `FF4`, `FF6`, which the data
  book does not describe;
- exceptions (FSETFLG, FSETTRAP, …): `INV` invalid, `FOV` overflow, `UN` underflow, `DZ` division by zero, `INX`
  inexact result, `DE` denormalized operand, `NAN` signalling NaN, `IX` integer overflow; the assembler also knows
  `INVFLG`, `OUFLG`, `INTFLG`, `SYSFLG`, `CMPFLG`, `TRAPS`, which the data book does not describe;
- modes (FSETMODE): rounding `RN` (to nearest), `RZ` (toward zero), `RP` (toward +infinity), `RM` (toward
  −infinity); infinity `AFF` (affine) or `PROJ` (projective); `SGL` and `DBL`, which name single and double
  precision;
- condition codes for the result of FCPF, FCPZ and FLDCTLB in the CPU's flags, usable with JP, JR, IF:

| Code | Same as | True when |
|---|---|---|
| `FEQ` | EQ | equal |
| `FNEU` | NE | not equal or unordered |
| `FLT` | ULT | less than |
| `FLE` | ULE | less than or equal |
| `FGT` | GT | greater than |
| `FGE` | GE | greater than or equal |
| `FLU` | LT | less than or unordered |
| `FLEU` | LE | less, equal or unordered |
| `FGU` | UGT | greater than or unordered |
| `FGEU` | UGE | greater, equal or unordered |
| `FORD` | NOV | ordered |
| `FUN` | OV | unordered |

## 8. Differences from the Zilog manual

Measured with plzasmz8000, which equals plzasm 1.6 of WEGA apart from the bugs it fixes:

| The manual | plzasm |
|---|---|
| `...` repeats a value in initial values | error 42 |
| several structured variables with one list of constructors | error 42 |
| record fields are aligned by the programmer | aligned automatically (WORD fields at even offsets) |
| an address as an initial value is written `#name` | written `name`; `#name` is error 112 |
| relations give all ones | -1 while the source is read; `%00FF00FF` in initial values and operands |
| `$ABS` makes absolute code | only with `-z`; with s.out error 8, and the bytes go to that offset of the section |
| `$CODE` (not in the manual) | its code goes to the current section (the data section by default) |
| — | `$EVEN`, `$CODE`/`$DATA`, `$IF`/`$ELSE`/`$FI`, `$SEGMENTED`/`$NONSEGMENTED`, `$LISTON`/`$LISTOFF`/`$PAGE`/`$TTY`/`$BEX`, `JPR`, `CALLR`, `NT`, `DJNZB`, the EPU instructions (not in the manual of 1979) |
