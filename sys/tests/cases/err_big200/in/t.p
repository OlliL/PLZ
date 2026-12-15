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
    w := w + 0 * v
    w := w + 1 * v
    w := w + 2 * v
    w := w + 3 * v
    w := w + 4 * v
    w := w + 5 * v
    w := w + 6 * v
    w := w + 7 * v
    w := w + 8 * v
    w := w + 9 * v
    w := w + 10 * v
    w := w + 11 * v
    w := w + 12 * v
    w := w + 13 * v
    w := w + 14 * v
    w := w + 15 * v
    w := w + 16 * v
    w := w + 17 * v
    w := w + 18 * v
    w := w + 19 * v
    w := w + 20 * v
    w := w + 21 * v
    w := w + 22 * v
    w := w + 23 * v
    w := w + 24 * v
    w := w + 25 * v
    w := w + 26 * v
    w := w + 27 * v
    w := w + 28 * v
    w := w + 29 * v
    w := w + 30 * v
    w := w + 31 * v
    w := w + 32 * v
    w := w + 33 * v
    w := w + 34 * v
    w := w + 35 * v
    w := w + 36 * v
    w := w + 37 * v
    w := w + 38 * v
    w := w + 39 * v
    w := w + 40 * v
    w := w + 41 * v
    w := w + 42 * v
    w := w + 43 * v
    w := w + 44 * v
    w := w + 45 * v
    w := w + 46 * v
    w := w + 47 * v
    w := w + 48 * v
    w := w + 49 * v
    w := w + 50 * v
    w := w + 51 * v
    w := w + 52 * v
    w := w + 53 * v
    w := w + 54 * v
    w := w + 55 * v
    w := w + 56 * v
    w := w + 57 * v
    w := w + 58 * v
    w := w + 59 * v
    w := w + 60 * v
    w := w + 61 * v
    w := w + 62 * v
    w := w + 63 * v
    w := w + 64 * v
    w := w + 65 * v
    w := w + 66 * v
    w := w + 67 * v
    w := w + 68 * v
    w := w + 69 * v
    w := w + 70 * v
    w := w + 71 * v
    w := w + 72 * v
    w := w + 73 * v
    w := w + 74 * v
    w := w + 75 * v
    w := w + 76 * v
    w := w + 77 * v
    w := w + 78 * v
    w := w + 79 * v
    w := w + 80 * v
    w := w + 81 * v
    w := w + 82 * v
    w := w + 83 * v
    w := w + 84 * v
    w := w + 85 * v
    w := w + 86 * v
    w := w + 87 * v
    w := w + 88 * v
    w := w + 89 * v
    w := w + 90 * v
    w := w + 91 * v
    w := w + 92 * v
    w := w + 93 * v
    w := w + 94 * v
    w := w + 95 * v
    w := w + 96 * v
    w := w + 97 * v
    w := w + 98 * v
    w := w + 99 * v
    w := w + 100 * v
    w := w + 101 * v
    w := w + 102 * v
    w := w + 103 * v
    w := w + 104 * v
    w := w + 105 * v
    w := w + 106 * v
    w := w + 107 * v
    w := w + 108 * v
    w := w + 109 * v
    w := w + 110 * v
    w := w + 111 * v
    w := w + 112 * v
    w := w + 113 * v
    w := w + 114 * v
    w := w + 115 * v
    w := w + 116 * v
    w := w + 117 * v
    w := w + 118 * v
    w := w + 119 * v
    w := w + 120 * v
    w := w + 121 * v
    w := w + 122 * v
    w := w + 123 * v
    w := w + 124 * v
    w := w + 125 * v
    w := w + 126 * v
    w := w + 127 * v
    w := w + 128 * v
    w := w + 129 * v
    w := w + 130 * v
    w := w + 131 * v
    w := w + 132 * v
    w := w + 133 * v
    w := w + 134 * v
    w := w + 135 * v
    w := w + 136 * v
    w := w + 137 * v
    w := w + 138 * v
    w := w + 139 * v
    w := w + 140 * v
    w := w + 141 * v
    w := w + 142 * v
    w := w + 143 * v
    w := w + 144 * v
    w := w + 145 * v
    w := w + 146 * v
    w := w + 147 * v
    w := w + 148 * v
    w := w + 149 * v
    w := w + 150 * v
    w := w + 151 * v
    w := w + 152 * v
    w := w + 153 * v
    w := w + 154 * v
    w := w + 155 * v
    w := w + 156 * v
    w := w + 157 * v
    w := w + 158 * v
    w := w + 159 * v
    w := w + 160 * v
    w := w + 161 * v
    w := w + 162 * v
    w := w + 163 * v
    w := w + 164 * v
    w := w + 165 * v
    w := w + 166 * v
    w := w + 167 * v
    w := w + 168 * v
    w := w + 169 * v
    w := w + 170 * v
    w := w + 171 * v
    w := w + 172 * v
    w := w + 173 * v
    w := w + 174 * v
    w := w + 175 * v
    w := w + 176 * v
    w := w + 177 * v
    w := w + 178 * v
    w := w + 179 * v
    w := w + 180 * v
    w := w + 181 * v
    w := w + 182 * v
    w := w + 183 * v
    w := w + 184 * v
    w := w + 185 * v
    w := w + 186 * v
    w := w + 187 * v
    w := w + 188 * v
    w := w + 189 * v
    w := w + 190 * v
    w := w + 191 * v
    w := w + 192 * v
    w := w + 193 * v
    w := w + 194 * v
    w := w + 195 * v
    w := w + 196 * v
    w := w + 197 * v
    w := w + 198 * v
    w := w + 199 * v
  END main

END m
