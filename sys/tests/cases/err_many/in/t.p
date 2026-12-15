m MODULE
CONSTANT
  K := 5
TYPE
  PR ^R
  R RECORD [a BYTE b WORD n PR]
  PB ^BYTE
  A ARRAY [5 WORD]
  A2 ARRAY [3 4 BYTE]
EXTERNAL
  f0 PROCEDURE
  f1 PROCEDURE (WORD)
  f2 PROCEDURE (BYTE PB) RETURNS (WORD)
  f3 PROCEDURE RETURNS (WORD BYTE)
GLOBAL
  b c BYTE
  w v WORD
  i INTEGER
  s SHORT_INTEGER
  l LONG
  j LONG_INTEGER
  p PB
  q PR
  r R
  a A
  t A2
  x0
  x1 y
  x2 WORD WORD
  x3 NIX
  x4 5
  5 WORD
  WORD WORD
  x7 WORD := 
  x8 WORD = 1
  x9 WORD := 1 2
  x10 WORD := w
  x11 WORD := #w
  x12 PB := #w
  x13 PB := #b
  x14 PB := #nix
  x15 PB := 5
  x16 PB := NIL
  x17 WORD := NIL
  x18 BYTE := 256
  x19 BYTE := (-1)
  x20 BYTE := (-129)
  x21 SHORT_INTEGER := 200
  x22 WORD := 70000
  x23 LONG := 70000
  x24 WORD := 'a'
  main PROCEDURE (pv WORD) RETURNS (rv WORD)
  LOCAL
    lv WORD

  ENTRY
    w := b
    b := w
    w := i
    i := w
    l := w
    w := l
    w := p
    p := w
    p := q
    w := a
    a := w
    a := t
    r := a
    w := r
    b := s
    s := b
    w := nix
    nix := w
    w := nix + 1
    w := nix(1)
    nix
    nix(1)
    w = 1
    w := 
    w
    w :=: 1
    w + 1
    := w
    w w := 1
    5 := w
    f0 := 1
    K := 1
    R := 1
    w := R
    w := f0
    w := f1(1)
    w := f3
    f2(1, p)
    f0(1)
    f1
    f1()
    f1(1, 2)
    f1(b)
    f1(p)
    w := f2(1)
    w := f2(w, p)
    w := f2(1, w)
    w, b := f2(1, p)
    w := f3
    w, b, c := f3
    b, w := f3
    w, w := f3
    w, b := w
    w, b
    w, 5 := f3
    w, nix := f3
    w[1] := 1
    w := w[1]
    a[] := 1
    a[1 2] := 1
  END main

END m
