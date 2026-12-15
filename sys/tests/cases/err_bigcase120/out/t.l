plzsys 0.00                              
   1        m MODULE
   2        CONSTANT
   3          K := 5
   4        TYPE
   5          PR ^R
   6          R RECORD [a BYTE b WORD n PR]
   7          PB ^BYTE
   8          A ARRAY [5 WORD]
   9          A2 ARRAY [3 4 BYTE]
  10        EXTERNAL
  11          f0 PROCEDURE
  12          f1 PROCEDURE (WORD)
  13          f2 PROCEDURE (BYTE PB) RETURNS (WORD)
  14          f3 PROCEDURE RETURNS (WORD BYTE)
  15        GLOBAL
  16          b c BYTE
  17          w v WORD
  18          i INTEGER
  19          s SHORT_INTEGER
  20          l LONG
  21          j LONG_INTEGER
  22          p PB
  23          q PR
  24          r R
  25          a A
  26          t A2
  27        
  28          main PROCEDURE (pv WORD) RETURNS (rv WORD)
  29          LOCAL
  30            lv WORD
  31        
  32          ENTRY
  33   1        IF w
  34   2        CASE 0 THEN v := 0
  35   3        CASE 1 THEN v := 1
  36   4        CASE 2 THEN v := 2
  37   5        CASE 3 THEN v := 3
  38   6        CASE 4 THEN v := 4
  39   7        CASE 5 THEN v := 5
  40   8        CASE 6 THEN v := 6
  41   9        CASE 7 THEN v := 7
  42  10        CASE 8 THEN v := 8
  43  11        CASE 9 THEN v := 9
  44  12        CASE 10 THEN v := 10
  45  13        CASE 11 THEN v := 11
  46  14        CASE 12 THEN v := 12
  47  15        CASE 13 THEN v := 13
  48  16        CASE 14 THEN v := 14
  49  17        CASE 15 THEN v := 15
  50  18        CASE 16 THEN v := 16
  51  19        CASE 17 THEN v := 17
  52  20        CASE 18 THEN v := 18
  53  21        CASE 19 THEN v := 19
  54  22        CASE 20 THEN v := 20
  55  23        CASE 21 THEN v := 21
  56  24        CASE 22 THEN v := 22
  57  25        CASE 23 THEN v := 23
  58  26        CASE 24 THEN v := 24
  59  27        CASE 25 THEN v := 25
  60  28        CASE 26 THEN v := 26
  61  29        CASE 27 THEN v := 27
  62  30        CASE 28 THEN v := 28
  63  31        CASE 29 THEN v := 29
  64  32        CASE 30 THEN v := 30
  65  33        CASE 31 THEN v := 31
  66  34        CASE 32 THEN v := 32
  67  35        CASE 33 THEN v := 33
  68  36        CASE 34 THEN v := 34
  69  37        CASE 35 THEN v := 35
  70  38        CASE 36 THEN v := 36
  71  39        CASE 37 THEN v := 37
  72  40        CASE 38 THEN v := 38
  73  41        CASE 39 THEN v := 39
  74  42        CASE 40 THEN v := 40
  75  43        CASE 41 THEN v := 41
  76  44        CASE 42 THEN v := 42
  77  45        CASE 43 THEN v := 43
  78  46        CASE 44 THEN v := 44
  79  47        CASE 45 THEN v := 45
  80  48        CASE 46 THEN v := 46
  81  49        CASE 47 THEN v := 47
  82  50        CASE 48 THEN v := 48
  83  51        CASE 49 THEN v := 49
  84  52        CASE 50 THEN v := 50
  85  53        CASE 51 THEN v := 51
  86  54        CASE 52 THEN v := 52
  87  55        CASE 53 THEN v := 53
  88  56        CASE 54 THEN v := 54
  89  57        CASE 55 THEN v := 55
  90  58        CASE 56 THEN v := 56
  91  59        CASE 57 THEN v := 57
  92  60        CASE 58 THEN v := 58
  93  61        CASE 59 THEN v := 59
  94  62        CASE 60 THEN v := 60
  95  63        CASE 61 THEN v := 61
  96  64        CASE 62 THEN v := 62
  97  65        CASE 63 THEN v := 63
  98  66        CASE 64 THEN v := 64
  99  67        CASE 65 THEN v := 65
 100  68        CASE 66 THEN v := 66
                                   ^
***error(S)   232
 101  69        CASE 67 THEN v := 67
 102  70        CASE 68 THEN v := 68
 103  71        CASE 69 THEN v := 69
 104  72        CASE 70 THEN v := 70
 105  73        CASE 71 THEN v := 71
 106  74        CASE 72 THEN v := 72
 107  75        CASE 73 THEN v := 73
 108  76        CASE 74 THEN v := 74
 109  77        CASE 75 THEN v := 75
 110  78        CASE 76 THEN v := 76
 111  79        CASE 77 THEN v := 77
 112  80        CASE 78 THEN v := 78
 113  81        CASE 79 THEN v := 79
 114  82        CASE 80 THEN v := 80
 115  83        CASE 81 THEN v := 81
 116  84        CASE 82 THEN v := 82
 117  85        CASE 83 THEN v := 83
 118  86        CASE 84 THEN v := 84
 119  87        CASE 85 THEN v := 85
 120  88        CASE 86 THEN v := 86
 121  89        CASE 87 THEN v := 87
 122  90        CASE 88 THEN v := 88
 123  91        CASE 89 THEN v := 89
 124  92        CASE 90 THEN v := 90
 125  93        CASE 91 THEN v := 91
 126  94        CASE 92 THEN v := 92
 127  95        CASE 93 THEN v := 93
 128  96        CASE 94 THEN v := 94
 129  97        CASE 95 THEN v := 95
 130  98        CASE 96 THEN v := 96
 131  99        CASE 97 THEN v := 97
 132 100        CASE 98 THEN v := 98
 133 101        CASE 99 THEN v := 99
 134 102        CASE 100 THEN v := 100
 135 103        CASE 101 THEN v := 101
 136 104        CASE 102 THEN v := 102
 137 105        CASE 103 THEN v := 103
 138 106        CASE 104 THEN v := 104
 139 107        CASE 105 THEN v := 105
 140 108        CASE 106 THEN v := 106
                                     ^
***error(S)   232
 141 109        CASE 107 THEN v := 107
 142 110        CASE 108 THEN v := 108
 143 111        CASE 109 THEN v := 109
 144 112        CASE 110 THEN v := 110
 145 113        CASE 111 THEN v := 111
 146 114        CASE 112 THEN v := 112
 147 115        CASE 113 THEN v := 113
 148 116        CASE 114 THEN v := 114
 149 117        CASE 115 THEN v := 115
 150 118        CASE 116 THEN v := 116
 151 119        CASE 117 THEN v := 117
 152 120        CASE 118 THEN v := 118
 153 121        CASE 119 THEN v := 119
 154            FI
 155 122      END main
 156        
 157        END m
