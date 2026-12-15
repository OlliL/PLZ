f MODULE
GLOBAL
  g WORD
  p0 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [1 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[0] := c
    w := a
    d := v[w]
    g := w
  END p0
  p1 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [2 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[1] := c
    w := a
    d := v[w]
    g := w
  END p1
  p2 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [3 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[2] := c
    w := a
    d := v[w]
    g := w
  END p2
  p3 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [4 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[3] := c
    w := a
    d := v[w]
    g := w
  END p3
  p4 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [5 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[4] := c
    w := a
    d := v[w]
    g := w
  END p4
  p5 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [6 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[5] := c
    w := a
    d := v[w]
    g := w
  END p5
  p6 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [7 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[6] := c
    w := a
    d := v[w]
    g := w
  END p6
  p7 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [8 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[7] := c
    w := a
    d := v[w]
    g := w
  END p7
  p8 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [9 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[8] := c
    w := a
    d := v[w]
    g := w
  END p8
  p9 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [10 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[9] := c
    w := a
    d := v[w]
    g := w
  END p9
  p10 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [14 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[13] := c
    w := a
    d := v[w]
    g := w
  END p10
  p11 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [16 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[15] := c
    w := a
    d := v[w]
    g := w
  END p11
  p12 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [18 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[17] := c
    w := a
    d := v[w]
    g := w
  END p12
  p13 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [127 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[126] := c
    w := a
    d := v[w]
    g := w
  END p13
  p14 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [128 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[127] := c
    w := a
    d := v[w]
    g := w
  END p14
  p15 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [129 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[128] := c
    w := a
    d := v[w]
    g := w
  END p15
  p16 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [1000 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[999] := c
    w := a
    d := v[w]
    g := w
  END p16
  p17 PROCEDURE (a WORD)
  LOCAL
    b BYTE
    v ARRAY [20000 BYTE]
    w WORD
    c d BYTE
  ENTRY
    b := v[0]
    v[19999] := c
    w := a
    d := v[w]
    g := w
  END p17
  many PROCEDURE (a b c d e f g1 h WORD) RETURNS (r WORD)
  LOCAL
    l0 BYTE
    l1 SHORT_INTEGER
    l2 WORD
    l3 INTEGER
    l4 LONG
    l5 LONG_INTEGER
    l6 BYTE
    l7 SHORT_INTEGER
    l8 WORD
    l9 INTEGER
    l10 LONG
    l11 LONG_INTEGER
    l12 BYTE
    l13 SHORT_INTEGER
    l14 WORD
    l15 INTEGER
    l16 LONG
    l17 LONG_INTEGER
    l18 BYTE
    l19 SHORT_INTEGER
  LOCAL
    m WORD
  ENTRY
    l2 := h
    l14 := l2 + g1
    r := l2 + l8 + l14 + a + h + m
    l5 := 1
    l0 := BYTE l5
  END many
END f
