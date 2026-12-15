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

  main PROCEDURE (pv WORD) RETURNS (rv WORD)
  LOCAL
    lv WORD

  ENTRY
    IF w
    CASE 0 THEN v := 0
    CASE 1 THEN v := 1
    CASE 2 THEN v := 2
    CASE 3 THEN v := 3
    CASE 4 THEN v := 4
    CASE 5 THEN v := 5
    CASE 6 THEN v := 6
    CASE 7 THEN v := 7
    CASE 8 THEN v := 8
    CASE 9 THEN v := 9
    CASE 10 THEN v := 10
    CASE 11 THEN v := 11
    CASE 12 THEN v := 12
    CASE 13 THEN v := 13
    CASE 14 THEN v := 14
    CASE 15 THEN v := 15
    CASE 16 THEN v := 16
    CASE 17 THEN v := 17
    CASE 18 THEN v := 18
    CASE 19 THEN v := 19
    CASE 20 THEN v := 20
    CASE 21 THEN v := 21
    CASE 22 THEN v := 22
    CASE 23 THEN v := 23
    CASE 24 THEN v := 24
    CASE 25 THEN v := 25
    CASE 26 THEN v := 26
    CASE 27 THEN v := 27
    CASE 28 THEN v := 28
    CASE 29 THEN v := 29
    CASE 30 THEN v := 30
    CASE 31 THEN v := 31
    CASE 32 THEN v := 32
    CASE 33 THEN v := 33
    CASE 34 THEN v := 34
    CASE 35 THEN v := 35
    CASE 36 THEN v := 36
    CASE 37 THEN v := 37
    CASE 38 THEN v := 38
    CASE 39 THEN v := 39
    CASE 40 THEN v := 40
    CASE 41 THEN v := 41
    CASE 42 THEN v := 42
    CASE 43 THEN v := 43
    CASE 44 THEN v := 44
    CASE 45 THEN v := 45
    CASE 46 THEN v := 46
    CASE 47 THEN v := 47
    CASE 48 THEN v := 48
    CASE 49 THEN v := 49
    CASE 50 THEN v := 50
    CASE 51 THEN v := 51
    CASE 52 THEN v := 52
    CASE 53 THEN v := 53
    CASE 54 THEN v := 54
    CASE 55 THEN v := 55
    CASE 56 THEN v := 56
    CASE 57 THEN v := 57
    CASE 58 THEN v := 58
    CASE 59 THEN v := 59
    CASE 60 THEN v := 60
    CASE 61 THEN v := 61
    CASE 62 THEN v := 62
    CASE 63 THEN v := 63
    CASE 64 THEN v := 64
    CASE 65 THEN v := 65
    CASE 66 THEN v := 66
    CASE 67 THEN v := 67
    CASE 68 THEN v := 68
    CASE 69 THEN v := 69
    CASE 70 THEN v := 70
    CASE 71 THEN v := 71
    CASE 72 THEN v := 72
    CASE 73 THEN v := 73
    CASE 74 THEN v := 74
    CASE 75 THEN v := 75
    CASE 76 THEN v := 76
    CASE 77 THEN v := 77
    CASE 78 THEN v := 78
    CASE 79 THEN v := 79
    CASE 80 THEN v := 80
    CASE 81 THEN v := 81
    CASE 82 THEN v := 82
    CASE 83 THEN v := 83
    CASE 84 THEN v := 84
    CASE 85 THEN v := 85
    CASE 86 THEN v := 86
    CASE 87 THEN v := 87
    CASE 88 THEN v := 88
    CASE 89 THEN v := 89
    CASE 90 THEN v := 90
    CASE 91 THEN v := 91
    CASE 92 THEN v := 92
    CASE 93 THEN v := 93
    CASE 94 THEN v := 94
    CASE 95 THEN v := 95
    CASE 96 THEN v := 96
    CASE 97 THEN v := 97
    CASE 98 THEN v := 98
    CASE 99 THEN v := 99
    CASE 100 THEN v := 100
    CASE 101 THEN v := 101
    CASE 102 THEN v := 102
    CASE 103 THEN v := 103
    CASE 104 THEN v := 104
    CASE 105 THEN v := 105
    CASE 106 THEN v := 106
    CASE 107 THEN v := 107
    CASE 108 THEN v := 108
    CASE 109 THEN v := 109
    CASE 110 THEN v := 110
    CASE 111 THEN v := 111
    CASE 112 THEN v := 112
    CASE 113 THEN v := 113
    CASE 114 THEN v := 114
    CASE 115 THEN v := 115
    CASE 116 THEN v := 116
    CASE 117 THEN v := 117
    CASE 118 THEN v := 118
    CASE 119 THEN v := 119
    FI
  END main

END m
