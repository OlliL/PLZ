# PLZ/SYS

*Deutsche Fassung: [plzsys.de.md](plzsys.de.md)*

**Contents**

- [1. A first module](#1-a-first-module)
- [2. Types](#2-types)
- [3. Variables](#3-variables)
- [4. Expressions](#4-expressions)
- [5. Constant expressions](#5-constant-expressions)
- [6. Conditions](#6-conditions)
- [7. Statements](#7-statements)
- [8. Procedures](#8-procedures)
- [9. Initial values](#9-initial-values)
- [10. Targets and limits](#10-targets-and-limits)
- [11. Differences from the Report](#11-differences-from-the-report)
- [Appendix A: the messages](#appendix-a-the-messages)
- [Appendix B: the grammar](#appendix-b-the-grammar)

PLZ/SYS is the high-level member of the PLZ family: expressions over typed variables, pointers, arrays and records,
assignments, and procedures with parameters and results, inside the structure of the PLZ kernel (doc/plz.md). It sits
between an assembler and a language like Pascal: every construct maps to a few machine instructions, and nothing
happens behind the programmer's back, but types are checked and there are no labels to jump to.

This document describes what PLZ/SYS adds to the kernel. The lexical rules, the module and its declaration classes,
arrays, records, initial values and the form of IF, CASE, DO, EXIT and REPEAT are in doc/plz.md.

The language described is the one `plzsys` of this repository accepts (sys; it behaves as plzsys 4.2 of the WEGA
system). Where it differs from Zilog's *Report on the Programming Language PLZ/SYS* (1978), the program is followed;
such places were measured with small test modules and are collected in chapter 11. How to run the compiler is in
sys/README.md, the code generator in z8000/plzcg/README.md.

## 1. A first module

    count MODULE
    CONSTANT
      CR := %0D
    EXTERNAL
      putc PROCEDURE (c BYTE)
    INTERNAL
      text ARRAY [* BYTE] := 'Lines: %R'

    INTERNAL
    puttext PROCEDURE (p ^BYTE)
      ENTRY
        DO
          putc(p^)
          IF p^ = CR THEN EXIT FI
          p := INC p
        OD
    END puttext

    GLOBAL
    lines PROCEDURE (p ^BYTE, n WORD) RETURNS (found WORD)
      LOCAL
        i WORD
      ENTRY
        puttext(#text[0])
        found := 0
        i := 0
        DO
          IF i = n THEN EXIT FI
          IF p^ = CR THEN found += 1 FI
          p := INC p
          i += 1
        OD
    END lines
    END count

`#text[0]` is the address of the first character, `p^` what p points to, `INC p` the address of the next element.
`found` is the result: its value at the END of the procedure is returned.

A name must be declared before it is used; the compiler reads the module once. A procedure can therefore call itself
and the ones above it. Two procedures that call each other have to be in two modules, each declared EXTERNAL in the
other.

## 2. Types

### 2.1 Simple types

The arithmetic types are those of the kernel: BYTE, WORD, LONG (unsigned), SHORT_INTEGER, INTEGER, LONG_INTEGER
(signed, two's complement). The type of the operands decides the operation: `/`, MOD and the relations `<`, `>`, `<=`,
`>=` are unsigned for the first three, signed for the others.

There is no boolean type. The result of a comparison can only be used as the condition of an IF (chapter 6).

### 2.2 Pointers

    pointer_type  =>  '^' type

A value of the type `^T` is the address of a variable of the type T, or NIL, which points to nothing.

    TYPE
      NODE  RECORD [key WORD  next ^NODE]
      PNODE ^NODE
    INTERNAL
      first PNODE := NIL

The target of a pointer type may be a type whose definition comes later, also the record the pointer is a field of.
This is the only exception to the rule of declaration before use.

A pointer takes 2 bytes; for the segmented Z8000 (`-t u8000s`) 4 bytes.

### 2.3 Structured types

Arrays and records are those of the kernel (doc/plz.md 5.2, 5.3). Layout of a record, measured: for the Z8000 a field
of 16 or 32 bits, and a pointer, starts at an even offset, and so does a structured field that contains one; the
record is then sized to an even length. A record of bytes alone is not padded.

| Type | Z8002 | Z8001 |
|---|---|---|
| `RECORD [a BYTE b WORD c BYTE]` | 6 | 6 |
| `RECORD [a b BYTE]` | 2 | 2 |
| `RECORD [a BYTE]` | 1 | 1 |
| `RECORD [a BYTE l LONG p ^R]` | 8 | 10 |

A WORD is stored with its high byte at the lower address (Z8000). For the Z80 (`-t u80`) nothing is aligned.

### 2.4 Type compatibility

Two types are *compatible* when they are the same type by name. This decides whether a value may be assigned, passed
as a parameter, compared, or combined with another one:

- BYTE and WORD are not compatible: `w := b` is error 160. A value is widened or cut only by a type converter (4.4).
- A defined type is a type of its own: with `TYPE CHAR BYTE`, a CHAR and a BYTE do not mix.
- Every array or record type that is written out is a new type. Two variables are compatible when they are declared
  with the same type name or in the same declaration (`c2 c3 ARRAY [4 BYTE]`).
- Pointers are compatible when they have the same type name, or both have none (`^T` written out) and their targets
  are compatible. So `^CHAR` and `^BYTE` do not mix, nor do `^WORD` and a type `PW ^WORD`. NIL is compatible with every
  pointer.
- A constant is compatible with every arithmetic type.
- `#x` is compatible with the pointer to the type of x, `#'text'` with a pointer to any type of one byte.

## 3. Variables

### 3.1 Declaration classes

GLOBAL, INTERNAL and EXTERNAL variables exist once, for the whole run of the program. LOCAL variables, parameters and
results live on the stack: they are created at each call and have no defined value at first. LOCAL variables cannot be
given an initial value.

### 3.2 Denoting a variable

    variable  =>  identifier selector*
    selector  =>  '[' expression+ ']' | '.' identifier | '^'

| Written | Means |
|---|---|
| `count` | a simple variable or a whole structure |
| `table[i + 1]` | an element of an array |
| `grid[i j]` | an element of an array with two dimensions: both indices in one bracket |
| `today.month` | a field |
| `p^` | what p points to |
| `p^.next^.key`, `p^[i]` | a field, an element of what a pointer points to |

An index has an arithmetic type of 8 or 16 bits (LONG is error 154). It is not checked against the size of the array,
neither by the compiler nor at run time. `grid[i][j]` is right only for an array of arrays, `grid[i j]` only for an
array of two dimensions.

The result of a procedure may be followed by `^`: `find(k)^.key`, also without parameters, `head^.key`. Elements and
fields of a *structured* result cannot be selected (`f(3).b` is an error); assign it to a variable first.

## 4. Expressions

### 4.1 Operands and precedence

Operands are constants, variables, calls of procedures with one result, and expressions in parentheses.

| Level | Operators | Operands |
|---|---|---|
| 1 (binds most) | `+ - ABS NOT INC DEC #` SIZEOF, type converters | one |
| 2 | `* / MOD AND` | two |
| 3 | `+ - OR XOR` | two |
| 4 | `= <> < > <= >=` | two, conditions only |
| 5 | `ANDIF` | two, conditions only |
| 6 (binds least) | `ORIF` | two, conditions only |

Operators of one level are applied from left to right. AND binds like `*`, so `a AND 1 + b` is `(a AND 1) + b`, and
`IF a AND 1 = 0` tests the lowest bit without parentheses.

### 4.2 Binary operators

Both operands must have compatible arithmetic types, and the result has that type (error 150). Arithmetic is modulo
2⁸, 2¹⁶ or 2³²: an overflow is not reported.

- `/` gives the quotient cut off towards zero, MOD the rest with the sign of the left operand: `-7 / 2` is −3 and
  `-7 MOD 2` is −1 for an INTEGER.
- AND, OR, XOR work on the bits.

The arithmetic operators do not apply to pointers: `p + 1` is error 150, `p += 1` error 44. Use INC and DEC.

### 4.3 Unary operators

| Operator | Operand | Result |
|---|---|---|
| `+ -` | arithmetic | the value, its two's complement; the type stays, also when it is unsigned |
| `ABS` | arithmetic | the absolute value |
| `NOT` | arithmetic | all bits inverted |
| `INC DEC` | pointer | the address of the next, the previous variable of the target type: the address plus, minus its size |
| `#` | variable, string | the address |

`INC INC p` moves by two elements. INC and DEC compute a value and change nothing; to move a pointer, assign it:
`p := INC p`.

`#v` may be taken of any variable, also of an element, a field or a LOCAL variable (its address is good only while
the procedure runs). `#'text'` creates an unnamed array of bytes and gives the address of its first one. There is no
address of a procedure (error 159).

The sign written before a factor is one of these operators, not part of a number. In a list, where blanks separate,
this matters: `f(a -1)` has one parameter, `a - 1`. The compiler gives warning 0 when a `-` or `+` has a blank before
it and none behind it.

### 4.4 Type converters

    type_converter  =>  simple_type_name factor

The name of a simple type in front of an operand converts it. Like all unary operators the converter takes only what
follows directly: `WORD y * 2` is `(WORD y) * 2`; the product of two bytes as a WORD is `WORD y * WORD z`.

| From | To | How |
|---|---|---|
| BYTE, WORD | a longer type | zeros in front |
| SHORT_INTEGER, INTEGER | a longer type | the sign in front |
| any | a shorter type | the lower bits; what is lost is not reported |
| any | a type of the same length | the same bits |
| a pointer, `#v` | WORD or another pointer type | the same address |
| WORD | a pointer type | the same address |

The converter must be a *name*: for pointers define one, `TYPE PB ^BYTE`, then `pb := PB #rec` for a variable
`pb PB`. A number is not a
pointer by itself: `p := 5` is error 160.

### 4.5 SIZEOF

`SIZEOF` of a type name or a variable (with selectors) is a constant (doc/plz.md 6.5).

## 5. Constant expressions

Where a constant is required (CONSTANT, the size of an array, the value of a CASE, an initial value) the compiler
evaluates the expression itself. It knows numbers, strings of one or two characters, names of constants, SIZEOF,
parentheses, and the operators `+ - ABS NOT * / MOD AND OR XOR`.

- Constants are 16 bits wide. A number above 65535 is error 240, also for a LONG.
- They are calculated as WORD, without any report of an overflow: `4/2` is 2, but `4/-2` is 0, because −2 is 65534.
- A division by zero gives the dividend, MOD 0 gives 0.
- A string of two characters is a word with the first character in its high byte.

A constant in an ordinary expression takes the type of what it is combined with. For BYTE and SHORT_INTEGER its lower
byte is used; only the values of CASE and initial values are checked against the range (errors 120, 141).

With LONG and LONG_INTEGER the two kinds differ. An initial value or the value of a CASE is computed in 16 bits and then
widened, with zeros for LONG and with the sign for LONG_INTEGER. In a statement each constant is widened first, with
zeros, and the operations are done in 32 bits at run time:

| | as an initial value | in a statement |
|---|---|---|
| LONG := −1 | %0000FFFF | %FFFFFFFF |
| LONG_INTEGER := −1 | %FFFFFFFF | %FFFFFFFF |
| LONG := %FFFF | %0000FFFF | %0000FFFF |
| LONG_INTEGER := %FFFF | %FFFFFFFF | %0000FFFF |
| LONG := −%FFFF | %00000001 | %FFFF0001 |

So a 32-bit constant has to be put together in a statement: `l := %12 * (%FFFF + 1) + %3456`.

In a relation whose *first* operand is a constant (`0 < x`) the compiler does not know the type yet. It plans 32 bits
and corrects the code when it meets the variable, which leaves instructions without effect; it can do so for 16
constants in one expression (error 236). Write `x > 0`.

## 6. Conditions

A condition stands between IF and THEN. It is a relation, or relations joined by ANDIF and ORIF:

    IF p <> NIL ANDIF p^.key = k THEN ... FI
    IF (a = 1 ORIF a = 2) ANDIF b < c THEN ... FI

- ANDIF evaluates its right side only when the left side is true, ORIF only when it is false. In the first example
  `p^` is never read through NIL.
- ANDIF binds more than ORIF; parentheses may be used.
- A relation has an arithmetic expression on each side. A plain value is no condition: `IF a THEN` is error 111, write
  `IF a <> 0 THEN`.
- NOT is the bit operator, not a logical one: `NOT a = 1` means `(NOT a) = 1`, and `NOT (a = 1)` is error 151. Turn the
  relation around instead.
- The operands must be compatible (error 162). Pointers can be compared with all six relations, as unsigned addresses;
  whole arrays and records of compatible types with `=` and `<>` (not for the Z80).

## 7. Statements

### 7.1 Assignment

    variable := expression
    variable += expression
    variable -= expression

The expression must be compatible with the variable (error 160). `v += e` is `v := v + e`, but the address of v is
computed only once; it needs an arithmetic type. Assignment has no value and cannot be used inside an expression.

Arrays and records are assigned as a whole when they are compatible (not for the Z80): `r1 := r2`, `p^ := r1`.

The results of a procedure with more than one are assigned to a list of variables, in their order:

    quotient, rest := divide(a, b)

The list must have as many variables as the procedure has results (errors 133, 134), with compatible types (158). Only
a call may stand on the right side of a list.

### 7.2 Procedure call

A procedure without results is called by its name as a statement: `flush`, `puts(#text[0])`. One with results is not a
statement; its result has to be used (errors 130, 159).

### 7.3 RETURN

RETURN leaves the procedure; so does its END. The results are the values their variables have at that moment.

### 7.4 IF, CASE, DO

These are described in doc/plz.md, chapter 8. For PLZ/SYS:

- The selector of `IF e CASE ...` is any arithmetic expression of 8, 16 or 32 bits. The values are constant
  expressions; they must be in the range of a selector of 8 bits (error 120). A value that occurs twice is not reported.
- EXIT and REPEAT belong to the innermost loop, also from inside a CASE. With `FROM label` they leave or restart an
  outer loop.
- What follows RETURN, EXIT, REPEAT or a loop without an EXIT can never be reached: it is left out with warning 8.

## 8. Procedures

    procedure_heading  =>  [ '(' (identifier+ type)* ')' ] [ RETURNS '(' (identifier+ type)* ')' ]

    GLOBAL
    divide PROCEDURE (a b WORD) RETURNS (q r WORD)
      ENTRY
        q := a / b
        r := a MOD b
    END divide

- Parameters are passed by value. Inside the procedure a parameter is a variable that may be changed, without effect
  outside. To change a variable of the caller, pass its address.
- Parameters and results may have structured types (not for the Z80); they are copied. A pointer is cheaper.
- A call has exactly as many arguments as there are parameters (errors 135, 136), separated by blanks or commas, with
  compatible types (156). The parentheses are left out when there are none.
- Procedures may call themselves.

An EXTERNAL procedure is declared with its heading. The names of the parameters may be left out:
`read PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)`. The compiler cannot compare this heading with the procedure itself in
the other module, so a mistake shows only at run time.

For the Z8000 the calling conventions are those of C and PLZ/ASM on ZEUS and WEGA, so procedures of the three
languages can call each other: the parameters go to r7, r6, … r2, a LONG to an even pair, the rest to the stack; the
results to r2, r3, …; r8 to r15 are kept. A GLOBAL or EXTERNAL name gets a `_` in front in the object file.

## 9. Initial values

Initial values are described in doc/plz.md 6.2 and 6.3. What PLZ/SYS adds:

- A pointer may be initialized with NIL or an address: `p ^BYTE := #buf[4]`, `names ARRAY [2 ^BYTE] := [#'in' #'out']`.
  INC and DEC may be applied to the address. The variable must be declared already.
- The type must be compatible as in an assignment (error 141); a type converter may be used.
- The initial value of one declaration can hold about 1000 bytes in the form the compiler stores it (error 234). Cut a
  longer table into several variables; they lie one behind the other.

## 10. Targets and limits

| Option | Target | Pointers | Alignment | LONG, structures as values |
|---|---|---|---|---|
| `-t u8000ns` (default) | Z8002, Z8001 non-segmented | 2 bytes | even | yes |
| `-t u8000s` | Z8001 segmented | 4 bytes | even | yes |
| `-t u80` | Z80 | 2 bytes | none | no |

The output is *Z code*, the code of a stack machine, in a file `.z`; a code generator turns it into the code of the
processor. This repository has the one for the Z8000.

| Limit | Error |
|---|---|
| a string or an identifier of 255 characters; 127 characters of an identifier count | 230 |
| 120 characters of a source line are listed; longer lines are read | |
| the Z code of one procedure: 1000 bytes, together with the values of the open CASE statements | 232 |
| the Z code of the left side of an assignment: 99 bytes; 16 variables in a list | 233 |
| 60 procedures in a module | 239 |
| names and types: 24000 bytes, 10 for each object and the characters of its name | 231 |
| 1024 names at the level of the module | 228 |
| 16 constants before the first variable of a relation | 236 |
| 65535 bytes of data, of code | 237, 238 |

The last line of `-v` says how full the table of names was.

## 11. Differences from the Report

The compiler differs from the Report of 1978 in these points:

- New: the types LONG and LONG_INTEGER, the assignment and comparison of whole structures, structured parameters and
  results.
- Structures are compatible by the name of their type, or within one declaration.
- The relations, ANDIF and ORIF are accepted only in the condition of an IF; `a := b = c` is error 90.
- Constants are calculated as WORD.
- `IF y = 300` with a BYTE y is accepted; the constant is cut to its lower byte.
- A CASE value that occurs twice is not reported, though there is a number for it (98).
- A procedure with a result cannot be called as a statement.
- The address of a whole array, `#a`, has the type "pointer to the array". The address of its first element, the one
  most procedures want, is `#a[0]`.

## Appendix A: the messages

The compiler prints the line, a `^` under each wrong place and below it the numbers. Numbers up to 9 are warnings. The
first error of a line is the one to look at: the rest of a statement or declaration that is wrong is skipped, and an
error may lead to others.

| | Warnings |
|---|---|
| 0 | a `-` or `+` with a blank before and none behind it is taken as a binary operator |
| 1 | a word or number is not separated from what follows |
| 2 | an array without elements |
| 3 | a record without fields |
| 4, 5 | the name behind END is not that of the procedure, of the module |
| 6 | a constant out of its range |
| 8 | code that cannot be reached |

| | Characters and words |
|---|---|
| 10, 16 | a decimal, a hexadecimal number is too large (`-t u80`; else 240) |
| 11 | a wrong operator |
| 12 | a wrong special character in a string |
| 13 | a wrong hexadecimal digit |
| 14 | an empty string |
| 15 | an invalid character |

| | Loops and IF |
|---|---|
| 20, 21 | an OD without DO; OD expected |
| 22, 23, 24 | REPEAT, EXIT outside of a loop; a wrong label behind FROM |
| 30, 31 | a FI without IF; FI expected |
| 32 | THEN or CASE expected |
| 33 | a wrong select statement |

| | Something is missing |
|---|---|
| 40, 41 | `)`, `(` expected |
| 42, 43 | `]`, `[` expected |
| 44, 45 | `:=`, `^` expected |
| 50, 51 | an undeclared name, an undeclared procedure |

| | Declarations |
|---|---|
| 60 | a type expected |
| 61, 62 | a wrong module, a wrong declaration class |
| 63, 64 | `ARRAY [* ...]` where it is not allowed, without an initial value |
| 65 | a wrong size of an array |
| 66, 67 | a wrong type of a field, a wrong record |
| 68 | a wrong type behind `^` |
| 70, 71 | a wrong procedure; ENTRY expected |
| 72 | the name of the procedure expected behind END |
| 73, 74 | the name of a parameter expected; its type is wrong |
| 80, 82 | a wrong initial value, a wrong list |
| 81 | more initial values than variables |
| 83 | an empty string for `ARRAY [* ...]` |
| 84 | this variable cannot have an initial value |
| 97, 99 | a field, a name is declared twice |

| | Statements and variables |
|---|---|
| 90 | a wrong statement |
| 100 | not a variable |
| 101 | a wrong operand of `#` or SIZEOF |
| 102 | not a field of this record |
| 103, 104, 105 | `[` on what is no array, `.` on what is no record, `^` on what is no pointer |

| | Expressions |
|---|---|
| 110, 111 | a wrong arithmetic expression, a wrong condition |
| 112 | not a constant expression |
| 113 | a wrong select expression |
| 114, 115 | a wrong index, a wrong right side of an assignment |
| 120, 121 | a constant too large for 8 bits, 16 bits |
| 122 | a constant index out of bounds |

| | Calls |
|---|---|
| 130 | one result expected |
| 131, 132 | a wrong call; a procedure with several results expected |
| 133, 134 | too few, too many variables for the results |
| 135, 136 | too few, too many arguments |

| | Types that do not fit |
|---|---|
| 140 | a string for an array whose elements are not 8 bits wide |
| 141 | initial value |
| 150 | operands of an arithmetic operator |
| 151, 152 | operand of a unary, a binary operator |
| 153 | this type cannot be assigned |
| 154 | index |
| 156, 157 | argument; a wrong argument |
| 158, 159 | result; a name that is no value |
| 160 | assignment |
| 161, 162 | operand of a relation; the two sides of a relation |
| 163 | this conversion does not exist |
| 164 | only `=` and `<>` compare structures |

| | File and limits |
|---|---|
| 198, 199 | text behind the end of the module; the file ends too early (a `!` or `'` is not closed) |
| 228, 231 | too many names; the table of names is full |
| 230 | a string or an identifier is too long |
| 232, 233 | a procedure, the left side of an assignment is too large |
| 234, 236 | too many initial values, too many constants |
| 235 | the stack of the compiler is full |
| 237, 238 | too much data, too much code |
| 239 | too many procedures |
| 240 | a constant of more than 16 bits |

Numbers from 241 on are checks of the compiler itself; they appear only when no other error was found.

## Appendix B: the grammar

The grammar of the kernel is in doc/plz.md; this is what PLZ/SYS puts into it.

    simple_type     =>  BYTE | WORD | LONG | SHORT_INTEGER | INTEGER | LONG_INTEGER
                     |  '^' type | identifier

    heading         =>  [ '(' parameters ')' ] [ RETURNS '(' parameters ')' ]
    parameters      =>  ( [ identifier+ ] type )*

    statement       =>  assignment | call | RETURN | if | select | loop
                     |  EXIT [ FROM identifier ] | REPEAT [ FROM identifier ]
    assignment      =>  variable ( ':=' | '+=' | '-=' ) expression
                     |  variable+ ':=' call
    call            =>  identifier [ '(' expression* ')' ]

    if              =>  IF condition THEN statement* [ ELSE statement* ] FI
    select          =>  IF expression ( CASE constant_expression+ THEN statement* )+
                        [ ELSE statement* ] FI
    loop            =>  [ identifier [ ':' ] ] DO statement* OD

    condition       =>  and_condition ( ORIF and_condition )*
    and_condition   =>  relation ( ANDIF relation )*
    relation        =>  expression relop expression | '(' condition ')'
    relop           =>  '=' | '<>' | '<' | '>' | '<=' | '>='

    expression      =>  term ( ( '+' | '-' | OR | XOR ) term )*
    term            =>  factor ( ( '*' | '/' | MOD | AND ) factor )*
    factor          =>  ( '+' | '-' | ABS | NOT | INC | DEC ) factor
                     |  type_name factor
                     |  '#' ( variable | string )
                     |  SIZEOF ( variable | type_name )
                     |  number | string | NIL | variable | call [ '^' selector* ]
                     |  '(' expression ')'
    variable        =>  identifier selector*
    selector        =>  '[' expression+ ']' | '.' identifier | '^'
