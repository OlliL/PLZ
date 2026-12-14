# PLZ: the common kernel of the language family

*Deutsche Fassung: [plz.de.md](plz.de.md)*

**Contents**

- [1. Notation](#1-notation)
- [2. Lexical structure](#2-lexical-structure)
- [3. Constants](#3-constants)
- [4. The module](#4-the-module)
- [5. Types](#5-types)
- [6. Variables](#6-variables)
- [7. Procedures](#7-procedures)
- [8. Statements](#8-statements)
- [9. The members side by side](#9-the-members-side-by-side)
- [Appendix: the grammar of the kernel](#appendix-the-grammar-of-the-kernel)

PLZ (Programming Language Zilog) is a family of languages Zilog designed for its microprocessors around 1978–1981.
Every member shares one *kernel*: the way a program is written down (its lexical rules), the module and its
declaration classes, constants, data types, variables with their initial values, procedures, and the structured
statements IF, CASE, DO, EXIT and REPEAT. What a member adds is the kind of *action* that fills this frame:

- **PLZ/SYS** (doc/plzsys.md, to come) is a high-level systems language: expressions over variables, assignments,
  pointers, procedures with parameters and results; its conditions are boolean expressions.
- **PLZ/ASM** (doc/plzasm.md) is a structured assembler: the actions are machine instructions of the processor, the
  conditions of IF are the flags, the selector of CASE is a register.

This document describes the kernel completely, so that a reader who knows it needs only the chapter of a member to
write programs in it. Where the members differ inside the kernel, the difference is stated at that place, marked
**ASM** or **SYS**.

The description is the language as the tools accept it: `plzasmz8000` of this repository for PLZ/ASM (it behaves
exactly as plzasm 1.6 of the WEGA system for the Z8000), and plzsys of the same system for PLZ/SYS. Where those
programs differ from Zilog's manuals (the *Report on the Programming Language PLZ/SYS*, 1978, and the *Z8000 PLZ/ASM
Assembly Language Programming Manual*, 1979), the program is followed and the manual's form is noted; such places were
measured with small test modules.

## 1. Notation

Grammar rules are written as

    construct  =>  alternative
               =>  alternative

Keywords are in capitals (`MODULE`), symbols are quoted (`':='`), `[x]` is optional, `x*` is zero or more, `x+` one
or more, and parentheses group. Examples are set in `code`.

## 2. Lexical structure

### 2.1 Characters, separators and comments

A PLZ text is a sequence of *tokens*: identifiers, keywords, numbers, character sequences and special symbols.
Between tokens there may be any number of *delimiters*:

- space, tab, carriage return, line feed, form feed;
- comma `,` and semicolon `;`;
- **SYS** also the colon `:`. **ASM**: the colon belongs to a label (`loop: ...`) and is no delimiter.

Delimiters carry no meaning. Line ends are blanks like any other: a statement may run over several lines and one line
may hold several statements. A comma does *not* separate the elements of a list; it is a blank (see 2.6).

A *comment* is any text between two exclamation marks, `! like this !`; it may span lines, may not contain `!`, and
counts as a delimiter. Comments do not nest.

    ! module of the console driver,
      written 1981 !

At least one delimiter is needed between two words (identifiers, keywords, numbers); a special symbol separates by
itself: `a:=b+1` is as good as `a := b + 1`.

### 2.2 Identifiers

    identifier  =>  letter (letter | digit | '_')*

An identifier names a module, constant, type, variable, record field, procedure or label. Upper and lower case
are different, and every use must spell the name exactly as its declaration: `Count`, `count` and `COUNT` are three
names.

Length: **ASM** up to 127 characters; a longer name is error 230. **SYS** any length, but only the first 127 characters
count: two names that agree in them are the same name.

### 2.3 Keywords

Keywords are reserved and cannot be used as names. A keyword is written either entirely in capitals or entirely in
lower case: `GLOBAL` and `global` are the keyword, `Global` is an ordinary identifier.

The keywords of the kernel:

    ARRAY  BYTE  CASE  CONSTANT  DO  ELSE  END  ENTRY  EXIT  EXTERNAL  FI  FROM  GLOBAL  IF  INTEGER  INTERNAL
    LOCAL  LONG  LONG_INTEGER  MOD  MODULE  OD  PROCEDURE  RECORD  REPEAT  SHORT_INTEGER  SIZEOF  THEN  TYPE  WORD

Each member reserves more words. **SYS**: `ABS AND ANDIF DEC INC NIL NOT OR ORIF RETURN RETURNS XOR`. **ASM**: the
operators `LAND LNOT LOR LXOR SHL SHR SEG OFFSET`, `LABEL`, the register names (`R0`…`R15`, `RH0`…, `RL0`…, `RR0`…,
`RQ0`…), the condition codes and flags (including the one-letter names `C Z S P V`), every instruction mnemonic and the
directives. In PLZ/ASM these are reserved in lower case too: a variable cannot be called `rr`, `sub`, `c` or `f1`.

### 2.4 Numbers

    number  =>  digit+                         decimal
            =>  '%' hex_digit+                 hexadecimal, digits 0-9 A-F a-f
            =>  '%(2)' bin_digit+              binary        (ASM only)
            =>  '%(8)' oct_digit+              octal         (ASM only)

`255`, `%FF`, `%ff`, `%(2)11111111` and `%(8)377` are the same value. A number has no sign; `-1` is the expression
minus one (see 3.1).

### 2.5 Character sequences

A character sequence is written between single quotes: `'Hello'`. Inside it, `%` introduces a special character:

| Written | Character |
|---|---|
| `%R` `%r` | carriage return |
| `%L` `%l` | line feed |
| `%T` `%t` | tab |
| `%P` `%p` | form feed (page) |
| `%Q` `%q` | the single quote `'` |
| `%%` | the percent sign |
| `%hh` | the character with the hexadecimal code hh, e.g. `%1B` for ESC |

A character sequence of one character is a number (its character code); how a sequence of two characters becomes a
number, and where longer ones may stand, is told in 3.1 and 6.3.

### 2.6 Lists and the minus sign

Because the comma is a blank, the list `[4, -2, 1]` reads as the two values `4-2` and `1`. To write a negative
element, use parentheses or a difference: `[4 (-2) 1]` or `[4 0-2 1]`. The same holds for the values after CASE.

## 3. Constants

### 3.1 Constant values

A constant is a value known when the module is translated:

- a number or a character sequence;
- the name of a constant (3.2);
- `SIZEOF` of a type or variable (6.5);
- an expression combining constants with operators.

The width and the operators of constant expressions belong to the member:

- **ASM**: every constant is a 32-bit value, computed unsigned modulo 2^32 (`70000` and `%FFFFFFFF` are fine); where it
  is used, its low 4, 8, 16 or 32 bits are taken. Operators: `+ - * / MOD`, `LAND LOR LXOR LNOT`, `SHL SHR`, the
  relations (doc/plzasm.md).
- **SYS**: constants are 16-bit values; `70000` is error 240. Operators: those of PLZ/SYS expressions (doc/plzsys.md).

A character sequence of two characters is a 16-bit constant (`'AB'`); **SYS** allows at most two characters in a
constant.

### 3.2 Constant definitions

    constant_definitions  =>  CONSTANT (identifier ':=' constant_expression)*

    CONSTANT
      REC_LENGTH := 64
      BUF_LENGTH := 4 * REC_LENGTH
      BLANK      := ' '
      MINUS_ONE  := -1

A constant definition gives a name to a value. Every name in the expression must already be defined. Constants are
known only in their module; a module that needs the same constant defines it again.

**ASM** also lets a constant stand for a keyword: after `ACC := R5`, `ACC` may be written wherever `R5` may (`ld
ACC,#1`).

## 4. The module

### 4.1 Structure

A program consists of one or more *modules*, each translated on its own and then linked. A module is the unit of
translation and of visibility:

    module  =>  identifier MODULE
                  declarations*
                END identifier

    declarations  =>  CONSTANT  constant_definition*
                  =>  TYPE      type_definition*
                  =>  GLOBAL    (variable_declaration | procedure_declaration)*
                  =>  INTERNAL  (variable_declaration | procedure_declaration)*
                  =>  EXTERNAL  (variable_declaration | procedure_heading)*

The name after END repeats the module's name. The declaration groups may come in any order and any number of times;
each keyword opens a group that runs until the next one. Executable statements stand only inside procedures.

    counter MODULE
    CONSTANT
      LIMIT := 100
    EXTERNAL
      report PROCEDURE
    GLOBAL
      count WORD := 0
    INTERNAL
      step PROCEDURE
      ENTRY
        ...
      END step
    END counter

### 4.2 Declaration classes

Every variable and procedure belongs to exactly one class:

| Class | Where | Meaning |
|---|---|---|
| GLOBAL | module level | defined in this module and known to other modules |
| INTERNAL | module level | defined in this module, known only here |
| EXTERNAL | module level | used here, defined GLOBAL in another module |
| LOCAL | in a procedure | known only inside the procedure |

Constants (CONSTANT) and types (TYPE) belong to the module that defines them.

The linker joins an EXTERNAL name with the GLOBAL name of the same spelling in another module. A program needs one
GLOBAL procedure that the system starts.

### 4.3 Declaration before use

PLZ is designed for translation in one pass: a name must be declared before it is used. The exceptions are a pointer
type naming a type defined later (**SYS**, doc/plzsys.md) and, in **ASM**, labels and procedures used before their
definition.

## 5. Types

### 5.1 Simple types

| Type | Size | Values |
|---|---|---|
| BYTE | 8 bits | 0 … 255 |
| SHORT_INTEGER | 8 bits | −128 … 127 |
| WORD | 16 bits | 0 … 65535 |
| INTEGER | 16 bits | −32768 … 32767 |
| LONG | 32 bits | 0 … 4294967295 |
| LONG_INTEGER | 32 bits | −2147483648 … 2147483647 |

LONG and LONG_INTEGER are the 32-bit types of the Z8000 members; the Report of 1978 does not have them.

How much the type means depends on the member:

- **SYS**: the type decides the operations and the comparisons (signed or unsigned), and values of different types do
  not mix (type compatibility, doc/plzsys.md).
- **ASM**: a type gives a variable its size and alignment only. BYTE and SHORT_INTEGER, WORD and INTEGER, LONG and
  LONG_INTEGER are interchangeable; whether a value is signed is decided by the instruction that uses it.

Each member has one further simple type: **SYS** pointers (`^type`), **ASM** `LABEL` (doc/plzasm.md).

### 5.2 Arrays

    array_type  =>  ARRAY '[' constant_expression+ type ']'

An array has a fixed number of elements of one type. Each constant expression gives the size of one dimension; the
indices of a dimension of size n run from 0 to n−1.

    ARRAY [128 BYTE]          one dimension, elements 0 … 127
    ARRAY [8 8 BYTE]          two dimensions, 64 elements
    ARRAY [3 ARRAY [4 WORD]]  an array of three arrays

The elements lie in ascending memory in *row-major* order: the last index varies fastest (`[0 0] [0 1] … [0 7]
[1 0] …`). The element type may be any type, including arrays and records. `ARRAY [8 8 BYTE]` and `ARRAY [8 ARRAY
[8 BYTE]]` occupy the same storage but are written and initialized differently (6.3).

### 5.3 Records

    record_type  =>  RECORD '[' (identifier+ type)+ ']'

A record is a fixed sequence of named *fields*, each with its own type. Several fields of one type may share a
declaration.

    RECORD [day month year BYTE
            hour minute BYTE
            seconds WORD]

A field is selected with a dot: `date.month`. Fields may be arrays or records themselves: `patient.birth.year`,
`table[3].name[0]`.

Alignment: the Report leaves the layout of fields to the implementation, the PLZ/ASM manual leaves it to the
programmer. **ASM** (measured): fields are laid out in their order; a field of 16 or 32 bits starts at an even offset,
and a byte is left free before it when needed; the record is sized to an even length: `RECORD [a BYTE b WORD c BYTE]`
takes 6 bytes (a at 0, b at 2, c at 4). **SYS**: doc/plzsys.md.

Field names: **SYS** a field name belongs to its record type, the same name may be a field of other records and a
variable. **ASM** field names share the module's (or procedure's) name space: two record types may not have a field of
the same name, nor may a field have the name of a variable (error 99).

### 5.4 Type definitions

    type_definitions  =>  TYPE (identifier type)*

    TYPE
      CHAR     BYTE
      LINE     ARRAY [80 CHAR]
      POINT    RECORD [x y INTEGER]
      SEGMENT  RECORD [from to POINT]

A type definition gives a type a name. The type may be a simple type, an array, a record or another type name. Type
names are known in their module only. Types cannot contain themselves (a record field of the record's own type).

The *base type* of a defined type is the predefined type it stands for in the end: the base type of LINE's elements
is BYTE. In **SYS** the defined type, not the base type, decides type compatibility (CHAR and BYTE do not mix); in
**ASM** a type name is only an abbreviation.

## 6. Variables

### 6.1 Declarations

    variable_declaration  =>  identifier+ type [':=' initial_value]

    GLOBAL
      count WORD
      x y z INTEGER
      buffer ARRAY [256 BYTE]
      today RECORD [day month year BYTE]

A declaration names one or more variables of one type. The class (4.2) decides where it is known. GLOBAL and
INTERNAL variables have static storage. **ASM** (measured) lays them out in the order of declaration: BYTE variables
and arrays of an 8-bit type follow each other at any address, WORD, LONG and the other structured variables start at
an even address, with a byte left free before them when needed. **SYS**: doc/plzsys.md.

LOCAL variables are declared in a procedure (7.1):

- **SYS**: they live on the stack and are created anew at each call, so procedures may be recursive; they cannot be
  initialized (error 71).
- **ASM**: they are static storage like the module's variables, only their name is local; they may have an initial
  value.

EXTERNAL variables are declared with their type only; they cannot have an initial value (error 82).

### 6.2 Initial values

GLOBAL and INTERNAL variables (and **ASM** LOCAL ones) may be given a value that is in place when the program is
loaded. No code runs for it: a program that runs twice without being loaded again finds the values it left behind.

A simple variable takes a constant:

    limit WORD := %FFFF
    blank BYTE := ' '
    delta INTEGER := -1

Several variables in one declaration take a list in brackets, in their order; the list may be shorter, the
variables left over stay undefined; a longer list is an error (**ASM** 100, **SYS** 82):

    lo hi mid WORD := [0 100]        ! mid stays undefined !

The placeholder `?` skips one simple value:

    a b c BYTE := [1 ? 3]            ! b stays undefined !

A value too large for its variable is error 120 (`b BYTE := 300`).

### 6.3 Initial values of structures

A structured variable takes a *constructor*, a list in brackets. Its values fill the components in memory order
(row-major for arrays, field order for records); a short list leaves the rest undefined.

    table ARRAY [4 WORD] := [10 20 30 40]
    grid  ARRAY [2 3 BYTE] := [1 2 3 4 5 6]
    date  RECORD [day month year BYTE] := [24 12 81]

A component that is itself an array or record gets a constructor of its own, in brackets:

    rows  ARRAY [2 ARRAY [3 BYTE]] := [[1 2 3] [4 5 6]]
    item  RECORD [code BYTE pos RECORD [x y BYTE] size WORD] := [1 [2 3] 4]
    list  ARRAY [2 RECORD [a BYTE b WORD]] := [[1 2] [3 4]]

A multi-dimensional array is one structure: `ARRAY [2 3 BYTE]` takes a flat list of six values; `[[1 2 3] [4 5 6]]`
is an error there (**ASM** 42, **SYS** 80).

An empty constructor `[]` leaves a structured component undefined: `[1 []]` sets the first field and leaves the
record that follows it alone.

An array of an 8-bit type with `*` as its size gets the length of its initial value, written as a list or as one or
more character sequences (which are joined):

    digits ARRAY [* BYTE] := [0 1 2 3 4 5 6 7 8 9]     ! 10 bytes !
    title  ARRAY [* BYTE] := 'PLZ ' 'kernel%R'         ! 11 bytes !
    powers ARRAY [* WORD] := [1 10 100 1000]           ! a list of any simple type !

Character sequences fill only arrays of an 8-bit type (**ASM** error 141, **SYS** 140 otherwise).

Two kinds of initial value are member-specific:

- the repetition `...`, which repeats the preceding value or constructor up to the end of its level
  (`[0 ...]`): **SYS** has it; **ASM** (plzasm 1.6) rejects it with error 42, although the PLZ/ASM manual describes it.
- several structured variables in one declaration with one list of constructors (`a b ARRAY [2 BYTE] := [[1 2] [3
  4]]`): **SYS** has it; **ASM** rejects it (error 42); declare them one by one.

**ASM** (measured): a value left undefined (`?`, `[]`, the rest of a short list) is 0 in the object; a byte left
free by alignment is `%FF`.

### 6.4 Denoting variables

A variable is written as its name, followed by selectors for its components:

    count                  a simple variable
    table[3]               an array element
    grid[1 2]              an element of a two-dimensional array (one bracket, both indices)
    rows[1][2]             an element of an array of arrays
    today.month            a record field
    list[1].b              a field of a record in an array

**SYS** indices may be any expressions of an arithmetic type; **ASM** they are constant expressions (the address is
computed by the assembler; indexing at run time is done by the addressing modes of the instructions,
doc/plzasm.md).

### 6.5 SIZEOF

`SIZEOF` gives the number of bytes of a type or a variable as a constant:

    SIZEOF WORD            2
    SIZEOF LINE            80 (with LINE ARRAY [80 CHAR])
    SIZEOF today           3
    SIZEOF today.month     1
    SIZEOF title           11 (the size an [* ...] array got from its value)

**ASM** `SIZEOF` of a constant's name is error 101 (with the value 0).

## 7. Procedures

### 7.1 Declaration

    procedure_declaration  =>  identifier PROCEDURE [heading]
                                 [LOCAL variable_declaration*]
                                 [ENTRY statement*]
                               END identifier

A procedure is a named piece of code. Its declaration stands in a GLOBAL or INTERNAL group of the module (that
decides whether other modules may call it); procedures do not nest. LOCAL declarations come before the keyword
ENTRY, which separates them from the statements of the body. The name after END repeats the procedure's name.

    INTERNAL
    clear PROCEDURE
      LOCAL
        i WORD
      ENTRY
        ...
      END clear

A procedure of another module is declared EXTERNAL with its heading only: `print PROCEDURE`.

What the heading may hold, and how a procedure is called and returns, belongs to the member:

- **SYS**: parameters and results, `name PROCEDURE (a b WORD p ^BYTE) RETURNS (r WORD)`; a call is a statement or a
  value in an expression; RETURN or the END leave the procedure (doc/plzsys.md).
- **ASM**: no heading; the name is the address of the first instruction of the body, called with `CALL name`; the
  procedure returns with an explicit `RET` (without it, execution runs on into what follows the END).

### 7.2 Scope

A *scope* is a region of text in which a name has one meaning: the module (MODULE … END), a procedure (PROCEDURE …
END), and in **SYS** a record type (`[` … `]`, for its field names).

- A name declared at module level (CONSTANT, TYPE, GLOBAL, INTERNAL, EXTERNAL) is known from its declaration to the
  END of the module, inside procedures too.
- A LOCAL name is known only in its procedure. It may have the name of a module-level variable, which it hides in
  that procedure.
- A name may be declared only once in a scope; the procedures of a module are in the module's scope.
- GLOBAL names are known in other modules that declare them EXTERNAL; nothing else crosses a module boundary, so a
  module's import and export lists tell all it shares.

## 8. Statements

The kernel gives the structure of the actions, not the actions themselves (assignments in PLZ/SYS, instructions in
PLZ/ASM). Its statements are IF, the select form of IF with CASE, the loop DO, and EXIT and REPEAT. Every structured
statement is closed by its own keyword, so no BEGIN … END is needed:

| Opens | Closes |
|---|---|
| MODULE | END name |
| PROCEDURE | END name |
| IF | FI |
| DO | OD |

### 8.1 IF

    if_statement  =>  IF condition THEN statement* [ELSE statement*] FI

The statements after THEN run when the condition holds, those after ELSE (if present) when it does not. IF
statements nest; an "else if" is an IF inside the ELSE part.

The condition is the member's:

- **SYS**: a boolean expression with the relations `= <> < > <= >=` and the short-circuit operators ANDIF and ORIF:
  `IF i < n ANDIF table[i] <> 0 THEN … FI`.
- **ASM**: a condition code tested on the flags the preceding instructions left:

      cp r0,#10
      IF ULT THEN inc r0,#1 ELSE clr r0 FI

  The condition codes are `Z NZ C NC PL MI EQ NE OV NOV PE PO LT GE LE GT ULT UGE ULE UGT`. The assembler makes a jump
  on the opposite condition before THEN (to ELSE or FI) and a jump from the end of the THEN part over the ELSE part.

### 8.2 The select statement: IF with CASE

    select_statement  =>  IF selector
                            (CASE value+ THEN statement*)+
                            [ELSE statement*]
                          FI

The selector is compared with the values of each CASE in turn; the statements of the first CASE that has an equal
value run, then the statement ends. If none matches, the ELSE part runs, or nothing. A CASE part ends where the next
CASE, ELSE or FI begins.

- **SYS**: the selector is an arithmetic expression, the values are constants:

      IF command
        CASE 'q' 'Q' THEN quit
        CASE 'p'     THEN print
        ELSE error
      FI

  The Report forbids the same value in two CASE parts; plzsys gives no error for it.
- **ASM**: the selector is a register (byte, word or long), each value any source operand of a compare instruction:
  `#1` an immediate value, `R4` a register, `@R3` memory. A value without `#` is a memory address, as in `CP`: `CASE 1`
  compares with the word at address 1. The assembler makes a compare and a jump for each value.

      IF r5
        CASE #1 #2 THEN call small
        CASE #3    THEN call three
        ELSE call other
      FI

### 8.3 The loop DO … OD

    loop_statement  =>  [label] DO statement* OD

The statements between DO and OD repeat until something leaves the loop: EXIT, REPEAT to an outer loop, a return
from the procedure (**SYS** RETURN, **ASM** RET), or in **ASM** any jump. A DO is the only loop; WHILE, UNTIL and FOR
loops are written with EXIT:

    DO                          ! while i < n !
      IF i >= n THEN EXIT FI
      ...
    OD

A loop may carry a label for EXIT FROM and REPEAT FROM. **SYS**: `outer: DO` or `outer DO` (the colon is a blank).
**ASM**: `outer: DO` (the colon is required; without it the line is error 91).

### 8.4 EXIT and REPEAT

    exit_statement    =>  EXIT [FROM label]
    repeat_statement  =>  REPEAT [FROM label]

EXIT continues after the OD of the innermost loop around it, REPEAT at the first statement of that loop. With FROM
they refer to the labelled loop around them, which leaves (or restarts) several levels at once:

    rows: DO
      ...
      cols: DO
        IF found THEN EXIT FROM rows FI
        IF skip  THEN REPEAT FROM rows FI
        ...
      OD
    OD

EXIT or REPEAT outside a loop is error 23. In **ASM** each of them is one jump instruction, as short a jump (JR) as
the distance allows.

## 9. The members side by side

| | PLZ/SYS | PLZ/ASM |
|---|---|---|
| actions | assignments, procedure calls, RETURN | machine instructions |
| conditions (IF) | boolean expressions with ANDIF, ORIF | condition codes on the flags |
| selector (IF … CASE) | an expression; constant values | a register; operands of a compare |
| constants | 16 bits | 32 bits, unsigned |
| constant operators | `+ - * / MOD AND OR XOR NOT ABS` | `+ - * / MOD LAND LOR LXOR LNOT SHL SHR`, relations |
| numbers | decimal, `%hex` | also `%(2)` binary, `%(8)` octal |
| colon `:` | a delimiter | only after a label |
| identifiers | significant to 127 characters | at most 127 characters |
| types | checked (compatibility by name) | sizes only |
| pointers | `^type`, `NIL`, `#var` | — (addresses by `#`, doc/plzasm.md) |
| procedures | parameters, RETURNS, recursion | a label; CALL and RET |
| LOCAL variables | on the stack, no initial value | static, may be initialized |
| record field names | local to their record | shared by the module |
| `...` in initial values | yes | no (error 42) |
| several structures with one initial list | yes | no (error 42) |
| labels | `name:` or `name` before DO | `name:`; also `$n` local labels |
| further keywords | `RETURN RETURNS NIL INC DEC ABS NOT AND OR XOR ANDIF ORIF` | registers, flags, instructions, directives, `LABEL` |

## Appendix: the grammar of the kernel

    module               =>  identifier MODULE declarations* END identifier
    declarations         =>  CONSTANT constant_definition*
                         =>  TYPE type_definition*
                         =>  GLOBAL var_or_proc*
                         =>  INTERNAL var_or_proc*
                         =>  EXTERNAL external_declaration*
    constant_definition  =>  identifier ':=' constant_expression
    type_definition      =>  identifier type
    type                 =>  simple_type | array_type | record_type | type_identifier
    simple_type          =>  BYTE | SHORT_INTEGER | WORD | INTEGER | LONG | LONG_INTEGER
    array_type           =>  ARRAY '[' (constant_expression+ | '*') type ']'
    record_type          =>  RECORD '[' (identifier+ type)+ ']'
    var_or_proc          =>  variable_declaration | procedure_declaration
    variable_declaration =>  identifier+ type [':=' initial]
    initial              =>  initial_value | '[' (initial_value | constructor)* ']' | character_sequence+
    constructor          =>  '[' (initial_value | constructor)* ']'
    initial_value        =>  constant_expression | '?'
    procedure_declaration => identifier PROCEDURE [heading]
                               (LOCAL variable_declaration*)*
                               [ENTRY statement*]
                             END identifier
    statement            =>  if_statement | select_statement | loop_statement
                         =>  EXIT [FROM identifier] | REPEAT [FROM identifier]
                         =>  the actions of the member
    if_statement         =>  IF condition THEN statement* [ELSE statement*] FI
    select_statement     =>  IF selector (CASE value+ THEN statement*)+ [ELSE statement*] FI
    loop_statement       =>  [label] DO statement* OD

The member adds `heading`, `condition`, `selector`, `value`, the form of a `label`, the constant operators, the
actions, and (**SYS**) the repetition `...` in initial values.
