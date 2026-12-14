t MODULE
CONSTANT
  K := 7
  KN := -3
TYPE
  REC RECORD [a b BYTE w WORD l LONG]
EXTERNAL
  xdat WORD
GLOBAL
  other WORD
CONSTANT
  c000 := 0 / 0
  c001 := 0 / 1
  c002 := 0 / 5
  c003 := 0 / %7F
  c004 := 0 / %FF
  c005 := 0 / %7FFF
  c006 := 0 / %FFFF
  c007 := 0 / %8000
  c008 := 0 / %12345678
  c009 := 0 / 'A'
  c010 := 0 / 'AB'
  c011 := 0 / K
  c012 := 0 / SIZEOF REC
  c013 := 0 / xdat
  c014 := 0 / other
  c015 := 0 / 33
  c016 := 0 / 16
  c017 := 0 / 32
  c018 := 0 / dA
  c019 := 0 / dB
  c020 := 0 / dZ
  c021 := 0 / SIZEOF dB
  c022 := 1 / 0
  c023 := 1 / 1
  c024 := 1 / 5
  c025 := 1 / %7F
  c026 := 1 / %FF
  c027 := 1 / %7FFF
  c028 := 1 / %FFFF
  c029 := 1 / %8000
  c030 := 1 / %12345678
  c031 := 1 / 'A'
  c032 := 1 / 'AB'
  c033 := 1 / K
  c034 := 1 / SIZEOF REC
  c035 := 1 / xdat
  c036 := 1 / other
  c037 := 1 / 33
  c038 := 1 / 16
  c039 := 1 / 32
  c040 := 1 / dA
  c041 := 1 / dB
  c042 := 1 / dZ
  c043 := 1 / SIZEOF dB
  c044 := 5 / 0
  c045 := 5 / 1
  c046 := 5 / 5
  c047 := 5 / %7F
  c048 := 5 / %FF
  c049 := 5 / %7FFF
  c050 := 5 / %FFFF
  c051 := 5 / %8000
  c052 := 5 / %12345678
  c053 := 5 / 'A'
  c054 := 5 / 'AB'
  c055 := 5 / K
  c056 := 5 / SIZEOF REC
  c057 := 5 / xdat
  c058 := 5 / other
  c059 := 5 / 33
  c060 := 5 / 16
  c061 := 5 / 32
  c062 := 5 / dA
  c063 := 5 / dB
  c064 := 5 / dZ
  c065 := 5 / SIZEOF dB
  c066 := -5 / 0
  c067 := -5 / 1
  c068 := -5 / 5
  c069 := -5 / %7F
  c070 := -5 / %FF
  c071 := -5 / %7FFF
  c072 := -5 / %FFFF
  c073 := -5 / %8000
  c074 := -5 / %12345678
  c075 := -5 / 'A'
  c076 := -5 / 'AB'
  c077 := -5 / K
  c078 := -5 / SIZEOF REC
  c079 := -5 / xdat
  c080 := -5 / other
  c081 := -5 / 33
  c082 := -5 / 16
  c083 := -5 / 32
  c084 := -5 / dA
  c085 := -5 / dB
  c086 := -5 / dZ
  c087 := -5 / SIZEOF dB
  c088 := %7F / 0
  c089 := %7F / 1
  c090 := %7F / 5
  c091 := %7F / %7F
  c092 := %7F / %FF
  c093 := %7F / %7FFF
  c094 := %7F / %FFFF
  c095 := %7F / %8000
  c096 := %7F / %12345678
  c097 := %7F / 'A'
  c098 := %7F / 'AB'
  c099 := %7F / K
  c100 := %7F / SIZEOF REC
  c101 := %7F / xdat
  c102 := %7F / other
  c103 := %7F / 33
  c104 := %7F / 16
  c105 := %7F / 32
  c106 := %7F / dA
  c107 := %7F / dB
  c108 := %7F / dZ
  c109 := %7F / SIZEOF dB
  c110 := %FF / 0
  c111 := %FF / 1
  c112 := %FF / 5
  c113 := %FF / %7F
  c114 := %FF / %FF
  c115 := %FF / %7FFF
  c116 := %FF / %FFFF
  c117 := %FF / %8000
  c118 := %FF / %12345678
  c119 := %FF / 'A'
  c120 := %FF / 'AB'
  c121 := %FF / K
  c122 := %FF / SIZEOF REC
  c123 := %FF / xdat
  c124 := %FF / other
  c125 := %FF / 33
  c126 := %FF / 16
  c127 := %FF / 32
  c128 := %FF / dA
  c129 := %FF / dB
  c130 := %FF / dZ
  c131 := %FF / SIZEOF dB
  c132 := %7FFF / 0
  c133 := %7FFF / 1
  c134 := %7FFF / 5
  c135 := %7FFF / %7F
  c136 := %7FFF / %FF
  c137 := %7FFF / %7FFF
  c138 := %7FFF / %FFFF
  c139 := %7FFF / %8000
  c140 := %7FFF / %12345678
  c141 := %7FFF / 'A'
  c142 := %7FFF / 'AB'
  c143 := %7FFF / K
  c144 := %7FFF / SIZEOF REC
  c145 := %7FFF / xdat
  c146 := %7FFF / other
  c147 := %7FFF / 33
  c148 := %7FFF / 16
  c149 := %7FFF / 32
  c150 := %7FFF / dA
  c151 := %7FFF / dB
  c152 := %7FFF / dZ
  c153 := %7FFF / SIZEOF dB
  c154 := %FFFF / 0
  c155 := %FFFF / 1
  c156 := %FFFF / 5
  c157 := %FFFF / %7F
  c158 := %FFFF / %FF
  c159 := %FFFF / %7FFF
  c160 := %FFFF / %FFFF
  c161 := %FFFF / %8000
  c162 := %FFFF / %12345678
  c163 := %FFFF / 'A'
  c164 := %FFFF / 'AB'
  c165 := %FFFF / K
  c166 := %FFFF / SIZEOF REC
  c167 := %FFFF / xdat
  c168 := %FFFF / other
  c169 := %FFFF / 33
  c170 := %FFFF / 16
  c171 := %FFFF / 32
  c172 := %FFFF / dA
  c173 := %FFFF / dB
  c174 := %FFFF / dZ
  c175 := %FFFF / SIZEOF dB
  c176 := %8000 / 0
  c177 := %8000 / 1
  c178 := %8000 / 5
  c179 := %8000 / %7F
  c180 := %8000 / %FF
  c181 := %8000 / %7FFF
  c182 := %8000 / %FFFF
  c183 := %8000 / %8000
  c184 := %8000 / %12345678
  c185 := %8000 / 'A'
  c186 := %8000 / 'AB'
  c187 := %8000 / K
  c188 := %8000 / SIZEOF REC
  c189 := %8000 / xdat
  c190 := %8000 / other
  c191 := %8000 / 33
  c192 := %8000 / 16
  c193 := %8000 / 32
  c194 := %8000 / dA
  c195 := %8000 / dB
  c196 := %8000 / dZ
  c197 := %8000 / SIZEOF dB
  c198 := %12345678 / 0
  c199 := %12345678 / 1
  c200 := %12345678 / 5
  c201 := %12345678 / %7F
  c202 := %12345678 / %FF
  c203 := %12345678 / %7FFF
  c204 := %12345678 / %FFFF
  c205 := %12345678 / %8000
  c206 := %12345678 / %12345678
  c207 := %12345678 / 'A'
  c208 := %12345678 / 'AB'
  c209 := %12345678 / K
  c210 := %12345678 / SIZEOF REC
  c211 := %12345678 / xdat
  c212 := %12345678 / other
  c213 := %12345678 / 33
  c214 := %12345678 / 16
  c215 := %12345678 / 32
  c216 := %12345678 / dA
  c217 := %12345678 / dB
  c218 := %12345678 / dZ
  c219 := %12345678 / SIZEOF dB
  c220 := %FFFFFFFF / 0
  c221 := %FFFFFFFF / 1
  c222 := %FFFFFFFF / 5
  c223 := %FFFFFFFF / %7F
  c224 := %FFFFFFFF / %FF
  c225 := %FFFFFFFF / %7FFF
  c226 := %FFFFFFFF / %FFFF
  c227 := %FFFFFFFF / %8000
  c228 := %FFFFFFFF / %12345678
  c229 := %FFFFFFFF / 'A'
  c230 := %FFFFFFFF / 'AB'
  c231 := %FFFFFFFF / K
  c232 := %FFFFFFFF / SIZEOF REC
  c233 := %FFFFFFFF / xdat
  c234 := %FFFFFFFF / other
  c235 := %FFFFFFFF / 33
  c236 := %FFFFFFFF / 16
  c237 := %FFFFFFFF / 32
  c238 := %FFFFFFFF / dA
  c239 := %FFFFFFFF / dB
  c240 := %FFFFFFFF / dZ
  c241 := %FFFFFFFF / SIZEOF dB
  c242 := 'A' / 0
  c243 := 'A' / 1
  c244 := 'A' / 5
  c245 := 'A' / %7F
  c246 := 'A' / %FF
  c247 := 'A' / %7FFF
  c248 := 'A' / %FFFF
  c249 := 'A' / %8000
  c250 := 'A' / %12345678
  c251 := 'A' / 'A'
  c252 := 'A' / 'AB'
  c253 := 'A' / K
  c254 := 'A' / SIZEOF REC
  c255 := 'A' / xdat
  c256 := 'A' / other
  c257 := 'A' / 33
  c258 := 'A' / 16
  c259 := 'A' / 32
  c260 := 'A' / dA
  c261 := 'A' / dB
  c262 := 'A' / dZ
  c263 := 'A' / SIZEOF dB
  c264 := 'AB' / 0
  c265 := 'AB' / 1
  c266 := 'AB' / 5
  c267 := 'AB' / %7F
  c268 := 'AB' / %FF
  c269 := 'AB' / %7FFF
  c270 := 'AB' / %FFFF
  c271 := 'AB' / %8000
  c272 := 'AB' / %12345678
  c273 := 'AB' / 'A'
  c274 := 'AB' / 'AB'
  c275 := 'AB' / K
  c276 := 'AB' / SIZEOF REC
  c277 := 'AB' / xdat
  c278 := 'AB' / other
  c279 := 'AB' / 33
  c280 := 'AB' / 16
  c281 := 'AB' / 32
  c282 := 'AB' / dA
  c283 := 'AB' / dB
  c284 := 'AB' / dZ
  c285 := 'AB' / SIZEOF dB
  c286 := K / 0
  c287 := K / 1
  c288 := K / 5
  c289 := K / %7F
  c290 := K / %FF
  c291 := K / %7FFF
  c292 := K / %FFFF
  c293 := K / %8000
  c294 := K / %12345678
  c295 := K / 'A'
  c296 := K / 'AB'
  c297 := K / K
  c298 := K / SIZEOF REC
  c299 := K / xdat
  c300 := K / other
  c301 := K / 33
  c302 := K / 16
  c303 := K / 32
  c304 := K / dA
  c305 := K / dB
  c306 := K / dZ
  c307 := K / SIZEOF dB
  c308 := KN / 0
  c309 := KN / 1
  c310 := KN / 5
  c311 := KN / %7F
  c312 := KN / %FF
  c313 := KN / %7FFF
  c314 := KN / %FFFF
  c315 := KN / %8000
  c316 := KN / %12345678
  c317 := KN / 'A'
  c318 := KN / 'AB'
  c319 := KN / K
  c320 := KN / SIZEOF REC
  c321 := KN / xdat
  c322 := KN / other
  c323 := KN / 33
  c324 := KN / 16
  c325 := KN / 32
  c326 := KN / dA
  c327 := KN / dB
  c328 := KN / dZ
  c329 := KN / SIZEOF dB
  c330 := SIZEOF REC / 0
  c331 := SIZEOF REC / 1
  c332 := SIZEOF REC / 5
  c333 := SIZEOF REC / %7F
  c334 := SIZEOF REC / %FF
  c335 := SIZEOF REC / %7FFF
  c336 := SIZEOF REC / %FFFF
  c337 := SIZEOF REC / %8000
  c338 := SIZEOF REC / %12345678
  c339 := SIZEOF REC / 'A'
  c340 := SIZEOF REC / 'AB'
  c341 := SIZEOF REC / K
  c342 := SIZEOF REC / SIZEOF REC
  c343 := SIZEOF REC / xdat
  c344 := SIZEOF REC / other
  c345 := SIZEOF REC / 33
  c346 := SIZEOF REC / 16
  c347 := SIZEOF REC / 32
  c348 := SIZEOF REC / dA
  c349 := SIZEOF REC / dB
  c350 := SIZEOF REC / dZ
  c351 := SIZEOF REC / SIZEOF dB
  c352 := xdat / 0
  c353 := xdat / 1
  c354 := xdat / 5
  c355 := xdat / %7F
  c356 := xdat / %FF
  c357 := xdat / %7FFF
  c358 := xdat / %FFFF
  c359 := xdat / %8000
  c360 := xdat / %12345678
  c361 := xdat / 'A'
  c362 := xdat / 'AB'
  c363 := xdat / K
  c364 := xdat / SIZEOF REC
  c365 := xdat / xdat
  c366 := xdat / other
  c367 := xdat / 33
  c368 := xdat / 16
  c369 := xdat / 32
  c370 := xdat / dA
  c371 := xdat / dB
  c372 := xdat / dZ
  c373 := xdat / SIZEOF dB
  c374 := other / 0
  c375 := other / 1
  c376 := other / 5
  c377 := other / %7F
  c378 := other / %FF
  c379 := other / %7FFF
  c380 := other / %FFFF
  c381 := other / %8000
  c382 := other / %12345678
  c383 := other / 'A'
  c384 := other / 'AB'
  c385 := other / K
  c386 := other / SIZEOF REC
  c387 := other / xdat
  c388 := other / other
  c389 := other / 33
  c390 := other / 16
  c391 := other / 32
  c392 := other / dA
  c393 := other / dB
  c394 := other / dZ
  c395 := other / SIZEOF dB
  c396 := 33 / 0
  c397 := 33 / 1
  c398 := 33 / 5
  c399 := 33 / %7F
  c400 := 33 / %FF
  c401 := 33 / %7FFF
  c402 := 33 / %FFFF
  c403 := 33 / %8000
  c404 := 33 / %12345678
  c405 := 33 / 'A'
  c406 := 33 / 'AB'
  c407 := 33 / K
  c408 := 33 / SIZEOF REC
  c409 := 33 / xdat
  c410 := 33 / other
  c411 := 33 / 33
  c412 := 33 / 16
  c413 := 33 / 32
  c414 := 33 / dA
  c415 := 33 / dB
  c416 := 33 / dZ
  c417 := 33 / SIZEOF dB
  c418 := 16 / 0
  c419 := 16 / 1
  c420 := 16 / 5
  c421 := 16 / %7F
  c422 := 16 / %FF
  c423 := 16 / %7FFF
  c424 := 16 / %FFFF
  c425 := 16 / %8000
  c426 := 16 / %12345678
  c427 := 16 / 'A'
  c428 := 16 / 'AB'
  c429 := 16 / K
  c430 := 16 / SIZEOF REC
  c431 := 16 / xdat
  c432 := 16 / other
  c433 := 16 / 33
  c434 := 16 / 16
  c435 := 16 / 32
  c436 := 16 / dA
  c437 := 16 / dB
  c438 := 16 / dZ
  c439 := 16 / SIZEOF dB
  c440 := 32 / 0
  c441 := 32 / 1
  c442 := 32 / 5
  c443 := 32 / %7F
  c444 := 32 / %FF
  c445 := 32 / %7FFF
  c446 := 32 / %FFFF
  c447 := 32 / %8000
  c448 := 32 / %12345678
  c449 := 32 / 'A'
  c450 := 32 / 'AB'
  c451 := 32 / K
  c452 := 32 / SIZEOF REC
  c453 := 32 / xdat
  c454 := 32 / other
  c455 := 32 / 33
  c456 := 32 / 16
  c457 := 32 / 32
  c458 := 32 / dA
  c459 := 32 / dB
  c460 := 32 / dZ
  c461 := 32 / SIZEOF dB
  c462 := dA / 0
  c463 := dA / 1
  c464 := dA / 5
  c465 := dA / %7F
  c466 := dA / %FF
  c467 := dA / %7FFF
  c468 := dA / %FFFF
  c469 := dA / %8000
  c470 := dA / %12345678
  c471 := dA / 'A'
  c472 := dA / 'AB'
  c473 := dA / K
  c474 := dA / SIZEOF REC
  c475 := dA / xdat
  c476 := dA / other
  c477 := dA / 33
  c478 := dA / 16
  c479 := dA / 32
  c480 := dA / dA
  c481 := dA / dB
  c482 := dA / dZ
  c483 := dA / SIZEOF dB
  c484 := dB / 0
  c485 := dB / 1
  c486 := dB / 5
  c487 := dB / %7F
  c488 := dB / %FF
  c489 := dB / %7FFF
  c490 := dB / %FFFF
  c491 := dB / %8000
  c492 := dB / %12345678
  c493 := dB / 'A'
  c494 := dB / 'AB'
  c495 := dB / K
  c496 := dB / SIZEOF REC
  c497 := dB / xdat
  c498 := dB / other
  c499 := dB / 33
  c500 := dB / 16
  c501 := dB / 32
  c502 := dB / dA
  c503 := dB / dB
  c504 := dB / dZ
  c505 := dB / SIZEOF dB
  c506 := dZ / 0
  c507 := dZ / 1
  c508 := dZ / 5
  c509 := dZ / %7F
  c510 := dZ / %FF
  c511 := dZ / %7FFF
  c512 := dZ / %FFFF
  c513 := dZ / %8000
  c514 := dZ / %12345678
  c515 := dZ / 'A'
  c516 := dZ / 'AB'
  c517 := dZ / K
  c518 := dZ / SIZEOF REC
  c519 := dZ / xdat
  c520 := dZ / other
  c521 := dZ / 33
  c522 := dZ / 16
  c523 := dZ / 32
  c524 := dZ / dA
  c525 := dZ / dB
  c526 := dZ / dZ
  c527 := dZ / SIZEOF dB
  c528 := SIZEOF dB / 0
  c529 := SIZEOF dB / 1
  c530 := SIZEOF dB / 5
  c531 := SIZEOF dB / %7F
  c532 := SIZEOF dB / %FF
  c533 := SIZEOF dB / %7FFF
  c534 := SIZEOF dB / %FFFF
  c535 := SIZEOF dB / %8000
  c536 := SIZEOF dB / %12345678
  c537 := SIZEOF dB / 'A'
  c538 := SIZEOF dB / 'AB'
  c539 := SIZEOF dB / K
  c540 := SIZEOF dB / SIZEOF REC
  c541 := SIZEOF dB / xdat
  c542 := SIZEOF dB / other
  c543 := SIZEOF dB / 33
  c544 := SIZEOF dB / 16
  c545 := SIZEOF dB / 32
  c546 := SIZEOF dB / dA
  c547 := SIZEOF dB / dB
  c548 := SIZEOF dB / dZ
  c549 := SIZEOF dB / SIZEOF dB
GLOBAL
  dA WORD
  dB ARRAY [3 WORD]
GLOBAL
tproc PROCEDURE
ENTRY
back:
  ldl rr4,#c000
  ldl rr4,#c001
  ldl rr4,#c002
  ldl rr4,#c003
  ldl rr4,#c004
  ldl rr4,#c005
  ldl rr4,#c006
  ldl rr4,#c007
  ldl rr4,#c008
  ldl rr4,#c009
  ldl rr4,#c010
  ldl rr4,#c011
  ldl rr4,#c012
  ldl rr4,#c013
  ldl rr4,#c014
  ldl rr4,#c015
  ldl rr4,#c016
  ldl rr4,#c017
  ldl rr4,#c018
  ldl rr4,#c019
  ldl rr4,#c020
  ldl rr4,#c021
  ldl rr4,#c022
  ldl rr4,#c023
  ldl rr4,#c024
  ldl rr4,#c025
  ldl rr4,#c026
  ldl rr4,#c027
  ldl rr4,#c028
  ldl rr4,#c029
  ldl rr4,#c030
  ldl rr4,#c031
  ldl rr4,#c032
  ldl rr4,#c033
  ldl rr4,#c034
  ldl rr4,#c035
  ldl rr4,#c036
  ldl rr4,#c037
  ldl rr4,#c038
  ldl rr4,#c039
  ldl rr4,#c040
  ldl rr4,#c041
  ldl rr4,#c042
  ldl rr4,#c043
  ldl rr4,#c044
  ldl rr4,#c045
  ldl rr4,#c046
  ldl rr4,#c047
  ldl rr4,#c048
  ldl rr4,#c049
  ldl rr4,#c050
  ldl rr4,#c051
  ldl rr4,#c052
  ldl rr4,#c053
  ldl rr4,#c054
  ldl rr4,#c055
  ldl rr4,#c056
  ldl rr4,#c057
  ldl rr4,#c058
  ldl rr4,#c059
  ldl rr4,#c060
  ldl rr4,#c061
  ldl rr4,#c062
  ldl rr4,#c063
  ldl rr4,#c064
  ldl rr4,#c065
  ldl rr4,#c066
  ldl rr4,#c067
  ldl rr4,#c068
  ldl rr4,#c069
  ldl rr4,#c070
  ldl rr4,#c071
  ldl rr4,#c072
  ldl rr4,#c073
  ldl rr4,#c074
  ldl rr4,#c075
  ldl rr4,#c076
  ldl rr4,#c077
  ldl rr4,#c078
  ldl rr4,#c079
  ldl rr4,#c080
  ldl rr4,#c081
  ldl rr4,#c082
  ldl rr4,#c083
  ldl rr4,#c084
  ldl rr4,#c085
  ldl rr4,#c086
  ldl rr4,#c087
  ldl rr4,#c088
  ldl rr4,#c089
  ldl rr4,#c090
  ldl rr4,#c091
  ldl rr4,#c092
  ldl rr4,#c093
  ldl rr4,#c094
  ldl rr4,#c095
  ldl rr4,#c096
  ldl rr4,#c097
  ldl rr4,#c098
  ldl rr4,#c099
  ldl rr4,#c100
  ldl rr4,#c101
  ldl rr4,#c102
  ldl rr4,#c103
  ldl rr4,#c104
  ldl rr4,#c105
  ldl rr4,#c106
  ldl rr4,#c107
  ldl rr4,#c108
  ldl rr4,#c109
  ldl rr4,#c110
  ldl rr4,#c111
  ldl rr4,#c112
  ldl rr4,#c113
  ldl rr4,#c114
  ldl rr4,#c115
  ldl rr4,#c116
  ldl rr4,#c117
  ldl rr4,#c118
  ldl rr4,#c119
  ldl rr4,#c120
  ldl rr4,#c121
  ldl rr4,#c122
  ldl rr4,#c123
  ldl rr4,#c124
  ldl rr4,#c125
  ldl rr4,#c126
  ldl rr4,#c127
  ldl rr4,#c128
  ldl rr4,#c129
  ldl rr4,#c130
  ldl rr4,#c131
  ldl rr4,#c132
  ldl rr4,#c133
  ldl rr4,#c134
  ldl rr4,#c135
  ldl rr4,#c136
  ldl rr4,#c137
  ldl rr4,#c138
  ldl rr4,#c139
  ldl rr4,#c140
  ldl rr4,#c141
  ldl rr4,#c142
  ldl rr4,#c143
  ldl rr4,#c144
  ldl rr4,#c145
  ldl rr4,#c146
  ldl rr4,#c147
  ldl rr4,#c148
  ldl rr4,#c149
  ldl rr4,#c150
  ldl rr4,#c151
  ldl rr4,#c152
  ldl rr4,#c153
  ldl rr4,#c154
  ldl rr4,#c155
  ldl rr4,#c156
  ldl rr4,#c157
  ldl rr4,#c158
  ldl rr4,#c159
  ldl rr4,#c160
  ldl rr4,#c161
  ldl rr4,#c162
  ldl rr4,#c163
  ldl rr4,#c164
  ldl rr4,#c165
  ldl rr4,#c166
  ldl rr4,#c167
  ldl rr4,#c168
  ldl rr4,#c169
  ldl rr4,#c170
  ldl rr4,#c171
  ldl rr4,#c172
  ldl rr4,#c173
  ldl rr4,#c174
  ldl rr4,#c175
  ldl rr4,#c176
  ldl rr4,#c177
  ldl rr4,#c178
  ldl rr4,#c179
  ldl rr4,#c180
  ldl rr4,#c181
  ldl rr4,#c182
  ldl rr4,#c183
  ldl rr4,#c184
  ldl rr4,#c185
  ldl rr4,#c186
  ldl rr4,#c187
  ldl rr4,#c188
  ldl rr4,#c189
  ldl rr4,#c190
  ldl rr4,#c191
  ldl rr4,#c192
  ldl rr4,#c193
  ldl rr4,#c194
  ldl rr4,#c195
  ldl rr4,#c196
  ldl rr4,#c197
  ldl rr4,#c198
  ldl rr4,#c199
  ldl rr4,#c200
  ldl rr4,#c201
  ldl rr4,#c202
  ldl rr4,#c203
  ldl rr4,#c204
  ldl rr4,#c205
  ldl rr4,#c206
  ldl rr4,#c207
  ldl rr4,#c208
  ldl rr4,#c209
  ldl rr4,#c210
  ldl rr4,#c211
  ldl rr4,#c212
  ldl rr4,#c213
  ldl rr4,#c214
  ldl rr4,#c215
  ldl rr4,#c216
  ldl rr4,#c217
  ldl rr4,#c218
  ldl rr4,#c219
  ldl rr4,#c220
  ldl rr4,#c221
  ldl rr4,#c222
  ldl rr4,#c223
  ldl rr4,#c224
  ldl rr4,#c225
  ldl rr4,#c226
  ldl rr4,#c227
  ldl rr4,#c228
  ldl rr4,#c229
  ldl rr4,#c230
  ldl rr4,#c231
  ldl rr4,#c232
  ldl rr4,#c233
  ldl rr4,#c234
  ldl rr4,#c235
  ldl rr4,#c236
  ldl rr4,#c237
  ldl rr4,#c238
  ldl rr4,#c239
  ldl rr4,#c240
  ldl rr4,#c241
  ldl rr4,#c242
  ldl rr4,#c243
  ldl rr4,#c244
  ldl rr4,#c245
  ldl rr4,#c246
  ldl rr4,#c247
  ldl rr4,#c248
  ldl rr4,#c249
  ldl rr4,#c250
  ldl rr4,#c251
  ldl rr4,#c252
  ldl rr4,#c253
  ldl rr4,#c254
  ldl rr4,#c255
  ldl rr4,#c256
  ldl rr4,#c257
  ldl rr4,#c258
  ldl rr4,#c259
  ldl rr4,#c260
  ldl rr4,#c261
  ldl rr4,#c262
  ldl rr4,#c263
  ldl rr4,#c264
  ldl rr4,#c265
  ldl rr4,#c266
  ldl rr4,#c267
  ldl rr4,#c268
  ldl rr4,#c269
  ldl rr4,#c270
  ldl rr4,#c271
  ldl rr4,#c272
  ldl rr4,#c273
  ldl rr4,#c274
  ldl rr4,#c275
  ldl rr4,#c276
  ldl rr4,#c277
  ldl rr4,#c278
  ldl rr4,#c279
  ldl rr4,#c280
  ldl rr4,#c281
  ldl rr4,#c282
  ldl rr4,#c283
  ldl rr4,#c284
  ldl rr4,#c285
  ldl rr4,#c286
  ldl rr4,#c287
  ldl rr4,#c288
  ldl rr4,#c289
  ldl rr4,#c290
  ldl rr4,#c291
  ldl rr4,#c292
  ldl rr4,#c293
  ldl rr4,#c294
  ldl rr4,#c295
  ldl rr4,#c296
  ldl rr4,#c297
  ldl rr4,#c298
  ldl rr4,#c299
  ldl rr4,#c300
  ldl rr4,#c301
  ldl rr4,#c302
  ldl rr4,#c303
  ldl rr4,#c304
  ldl rr4,#c305
  ldl rr4,#c306
  ldl rr4,#c307
  ldl rr4,#c308
  ldl rr4,#c309
  ldl rr4,#c310
  ldl rr4,#c311
  ldl rr4,#c312
  ldl rr4,#c313
  ldl rr4,#c314
  ldl rr4,#c315
  ldl rr4,#c316
  ldl rr4,#c317
  ldl rr4,#c318
  ldl rr4,#c319
  ldl rr4,#c320
  ldl rr4,#c321
  ldl rr4,#c322
  ldl rr4,#c323
  ldl rr4,#c324
  ldl rr4,#c325
  ldl rr4,#c326
  ldl rr4,#c327
  ldl rr4,#c328
  ldl rr4,#c329
  ldl rr4,#c330
  ldl rr4,#c331
  ldl rr4,#c332
  ldl rr4,#c333
  ldl rr4,#c334
  ldl rr4,#c335
  ldl rr4,#c336
  ldl rr4,#c337
  ldl rr4,#c338
  ldl rr4,#c339
  ldl rr4,#c340
  ldl rr4,#c341
  ldl rr4,#c342
  ldl rr4,#c343
  ldl rr4,#c344
  ldl rr4,#c345
  ldl rr4,#c346
  ldl rr4,#c347
  ldl rr4,#c348
  ldl rr4,#c349
  ldl rr4,#c350
  ldl rr4,#c351
  ldl rr4,#c352
  ldl rr4,#c353
  ldl rr4,#c354
  ldl rr4,#c355
  ldl rr4,#c356
  ldl rr4,#c357
  ldl rr4,#c358
  ldl rr4,#c359
  ldl rr4,#c360
  ldl rr4,#c361
  ldl rr4,#c362
  ldl rr4,#c363
  ldl rr4,#c364
  ldl rr4,#c365
  ldl rr4,#c366
  ldl rr4,#c367
  ldl rr4,#c368
  ldl rr4,#c369
  ldl rr4,#c370
  ldl rr4,#c371
  ldl rr4,#c372
  ldl rr4,#c373
  ldl rr4,#c374
  ldl rr4,#c375
  ldl rr4,#c376
  ldl rr4,#c377
  ldl rr4,#c378
  ldl rr4,#c379
  ldl rr4,#c380
  ldl rr4,#c381
  ldl rr4,#c382
  ldl rr4,#c383
  ldl rr4,#c384
  ldl rr4,#c385
  ldl rr4,#c386
  ldl rr4,#c387
  ldl rr4,#c388
  ldl rr4,#c389
  ldl rr4,#c390
  ldl rr4,#c391
  ldl rr4,#c392
  ldl rr4,#c393
  ldl rr4,#c394
  ldl rr4,#c395
  ldl rr4,#c396
  ldl rr4,#c397
  ldl rr4,#c398
  ldl rr4,#c399
  ldl rr4,#c400
  ldl rr4,#c401
  ldl rr4,#c402
  ldl rr4,#c403
  ldl rr4,#c404
  ldl rr4,#c405
  ldl rr4,#c406
  ldl rr4,#c407
  ldl rr4,#c408
  ldl rr4,#c409
  ldl rr4,#c410
  ldl rr4,#c411
  ldl rr4,#c412
  ldl rr4,#c413
  ldl rr4,#c414
  ldl rr4,#c415
  ldl rr4,#c416
  ldl rr4,#c417
  ldl rr4,#c418
  ldl rr4,#c419
  ldl rr4,#c420
  ldl rr4,#c421
  ldl rr4,#c422
  ldl rr4,#c423
  ldl rr4,#c424
  ldl rr4,#c425
  ldl rr4,#c426
  ldl rr4,#c427
  ldl rr4,#c428
  ldl rr4,#c429
  ldl rr4,#c430
  ldl rr4,#c431
  ldl rr4,#c432
  ldl rr4,#c433
  ldl rr4,#c434
  ldl rr4,#c435
  ldl rr4,#c436
  ldl rr4,#c437
  ldl rr4,#c438
  ldl rr4,#c439
  ldl rr4,#c440
  ldl rr4,#c441
  ldl rr4,#c442
  ldl rr4,#c443
  ldl rr4,#c444
  ldl rr4,#c445
  ldl rr4,#c446
  ldl rr4,#c447
  ldl rr4,#c448
  ldl rr4,#c449
  ldl rr4,#c450
  ldl rr4,#c451
  ldl rr4,#c452
  ldl rr4,#c453
  ldl rr4,#c454
  ldl rr4,#c455
  ldl rr4,#c456
  ldl rr4,#c457
  ldl rr4,#c458
  ldl rr4,#c459
  ldl rr4,#c460
  ldl rr4,#c461
  ldl rr4,#c462
  ldl rr4,#c463
  ldl rr4,#c464
  ldl rr4,#c465
  ldl rr4,#c466
  ldl rr4,#c467
  ldl rr4,#c468
  ldl rr4,#c469
  ldl rr4,#c470
  ldl rr4,#c471
  ldl rr4,#c472
  ldl rr4,#c473
  ldl rr4,#c474
  ldl rr4,#c475
  ldl rr4,#c476
  ldl rr4,#c477
  ldl rr4,#c478
  ldl rr4,#c479
  ldl rr4,#c480
  ldl rr4,#c481
  ldl rr4,#c482
  ldl rr4,#c483
  ldl rr4,#c484
  ldl rr4,#c485
  ldl rr4,#c486
  ldl rr4,#c487
  ldl rr4,#c488
  ldl rr4,#c489
  ldl rr4,#c490
  ldl rr4,#c491
  ldl rr4,#c492
  ldl rr4,#c493
  ldl rr4,#c494
  ldl rr4,#c495
  ldl rr4,#c496
  ldl rr4,#c497
  ldl rr4,#c498
  ldl rr4,#c499
  ldl rr4,#c500
  ldl rr4,#c501
  ldl rr4,#c502
  ldl rr4,#c503
  ldl rr4,#c504
  ldl rr4,#c505
  ldl rr4,#c506
  ldl rr4,#c507
  ldl rr4,#c508
  ldl rr4,#c509
  ldl rr4,#c510
  ldl rr4,#c511
  ldl rr4,#c512
  ldl rr4,#c513
  ldl rr4,#c514
  ldl rr4,#c515
  ldl rr4,#c516
  ldl rr4,#c517
  ldl rr4,#c518
  ldl rr4,#c519
  ldl rr4,#c520
  ldl rr4,#c521
  ldl rr4,#c522
  ldl rr4,#c523
  ldl rr4,#c524
  ldl rr4,#c525
  ldl rr4,#c526
  ldl rr4,#c527
  ldl rr4,#c528
  ldl rr4,#c529
  ldl rr4,#c530
  ldl rr4,#c531
  ldl rr4,#c532
  ldl rr4,#c533
  ldl rr4,#c534
  ldl rr4,#c535
  ldl rr4,#c536
  ldl rr4,#c537
  ldl rr4,#c538
  ldl rr4,#c539
  ldl rr4,#c540
  ldl rr4,#c541
  ldl rr4,#c542
  ldl rr4,#c543
  ldl rr4,#c544
  ldl rr4,#c545
  ldl rr4,#c546
  ldl rr4,#c547
  ldl rr4,#c548
  ldl rr4,#c549
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
