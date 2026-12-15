d MODULE
GLOBAL
  d1 PROCEDURE (a0 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a0
    r := a0
  END d1
  d2 PROCEDURE (a0 a1 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a1
    r := a0 + a1
  END d2
  d3 PROCEDURE (a0 a1 a2 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a2
    r := a0 + a1 + a2
  END d3
  d4 PROCEDURE (a0 a1 a2 a3 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a3
    r := a0 + a1 + a2 + a3
  END d4
  d5 PROCEDURE (a0 a1 a2 a3 a4 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a4
    r := a0 + a1 + a2 + a3 + a4
  END d5
  d6 PROCEDURE (a0 a1 a2 a3 a4 a5 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a5
    r := a0 + a1 + a2 + a3 + a4 + a5
  END d6
  d7 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a6
    r := a0 + a1 + a2 + a3 + a4 + a5 + a6
  END d7
  d8 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a7
    r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7
  END d8
  d9 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a8
    r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8
  END d9
  d10 PROCEDURE (a0 a1 a2 a3 a4 a5 a6 a7 a8 a9 SHORT_INTEGER) RETURNS (r SHORT_INTEGER)
  LOCAL
    x SHORT_INTEGER
  ENTRY
    x := a9
    r := a0 + a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9
  END d10
END d
