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
  c000 := 0 LAND 0
  c001 := 0 LAND 1
  c002 := 0 LAND 5
  c003 := 0 LAND -5
  c004 := 0 LAND %7F
  c005 := 0 LAND %FF
  c006 := 0 LAND %7FFF
  c007 := 0 LAND %FFFF
  c008 := 0 LAND %8000
  c009 := 0 LAND %12345678
  c010 := 0 LAND %FFFFFFFF
  c011 := 0 LAND 'A'
  c012 := 0 LAND 'AB'
  c013 := 0 LAND K
  c014 := 0 LAND KN
  c015 := 0 LAND SIZEOF REC
  c016 := 0 LAND xdat
  c017 := 0 LAND other
  c018 := 0 LAND 33
  c019 := 0 LAND 16
  c020 := 0 LAND 32
  c021 := 0 LAND dA
  c022 := 0 LAND dB
  c023 := 0 LAND dZ
  c024 := 0 LAND SIZEOF dB
  c025 := 1 LAND 0
  c026 := 1 LAND 1
  c027 := 1 LAND 5
  c028 := 1 LAND -5
  c029 := 1 LAND %7F
  c030 := 1 LAND %FF
  c031 := 1 LAND %7FFF
  c032 := 1 LAND %FFFF
  c033 := 1 LAND %8000
  c034 := 1 LAND %12345678
  c035 := 1 LAND %FFFFFFFF
  c036 := 1 LAND 'A'
  c037 := 1 LAND 'AB'
  c038 := 1 LAND K
  c039 := 1 LAND KN
  c040 := 1 LAND SIZEOF REC
  c041 := 1 LAND xdat
  c042 := 1 LAND other
  c043 := 1 LAND 33
  c044 := 1 LAND 16
  c045 := 1 LAND 32
  c046 := 1 LAND dA
  c047 := 1 LAND dB
  c048 := 1 LAND dZ
  c049 := 1 LAND SIZEOF dB
  c050 := 5 LAND 0
  c051 := 5 LAND 1
  c052 := 5 LAND 5
  c053 := 5 LAND -5
  c054 := 5 LAND %7F
  c055 := 5 LAND %FF
  c056 := 5 LAND %7FFF
  c057 := 5 LAND %FFFF
  c058 := 5 LAND %8000
  c059 := 5 LAND %12345678
  c060 := 5 LAND %FFFFFFFF
  c061 := 5 LAND 'A'
  c062 := 5 LAND 'AB'
  c063 := 5 LAND K
  c064 := 5 LAND KN
  c065 := 5 LAND SIZEOF REC
  c066 := 5 LAND xdat
  c067 := 5 LAND other
  c068 := 5 LAND 33
  c069 := 5 LAND 16
  c070 := 5 LAND 32
  c071 := 5 LAND dA
  c072 := 5 LAND dB
  c073 := 5 LAND dZ
  c074 := 5 LAND SIZEOF dB
  c075 := -5 LAND 0
  c076 := -5 LAND 1
  c077 := -5 LAND 5
  c078 := -5 LAND -5
  c079 := -5 LAND %7F
  c080 := -5 LAND %FF
  c081 := -5 LAND %7FFF
  c082 := -5 LAND %FFFF
  c083 := -5 LAND %8000
  c084 := -5 LAND %12345678
  c085 := -5 LAND %FFFFFFFF
  c086 := -5 LAND 'A'
  c087 := -5 LAND 'AB'
  c088 := -5 LAND K
  c089 := -5 LAND KN
  c090 := -5 LAND SIZEOF REC
  c091 := -5 LAND xdat
  c092 := -5 LAND other
  c093 := -5 LAND 33
  c094 := -5 LAND 16
  c095 := -5 LAND 32
  c096 := -5 LAND dA
  c097 := -5 LAND dB
  c098 := -5 LAND dZ
  c099 := -5 LAND SIZEOF dB
  c100 := %7F LAND 0
  c101 := %7F LAND 1
  c102 := %7F LAND 5
  c103 := %7F LAND -5
  c104 := %7F LAND %7F
  c105 := %7F LAND %FF
  c106 := %7F LAND %7FFF
  c107 := %7F LAND %FFFF
  c108 := %7F LAND %8000
  c109 := %7F LAND %12345678
  c110 := %7F LAND %FFFFFFFF
  c111 := %7F LAND 'A'
  c112 := %7F LAND 'AB'
  c113 := %7F LAND K
  c114 := %7F LAND KN
  c115 := %7F LAND SIZEOF REC
  c116 := %7F LAND xdat
  c117 := %7F LAND other
  c118 := %7F LAND 33
  c119 := %7F LAND 16
  c120 := %7F LAND 32
  c121 := %7F LAND dA
  c122 := %7F LAND dB
  c123 := %7F LAND dZ
  c124 := %7F LAND SIZEOF dB
  c125 := %FF LAND 0
  c126 := %FF LAND 1
  c127 := %FF LAND 5
  c128 := %FF LAND -5
  c129 := %FF LAND %7F
  c130 := %FF LAND %FF
  c131 := %FF LAND %7FFF
  c132 := %FF LAND %FFFF
  c133 := %FF LAND %8000
  c134 := %FF LAND %12345678
  c135 := %FF LAND %FFFFFFFF
  c136 := %FF LAND 'A'
  c137 := %FF LAND 'AB'
  c138 := %FF LAND K
  c139 := %FF LAND KN
  c140 := %FF LAND SIZEOF REC
  c141 := %FF LAND xdat
  c142 := %FF LAND other
  c143 := %FF LAND 33
  c144 := %FF LAND 16
  c145 := %FF LAND 32
  c146 := %FF LAND dA
  c147 := %FF LAND dB
  c148 := %FF LAND dZ
  c149 := %FF LAND SIZEOF dB
  c150 := %7FFF LAND 0
  c151 := %7FFF LAND 1
  c152 := %7FFF LAND 5
  c153 := %7FFF LAND -5
  c154 := %7FFF LAND %7F
  c155 := %7FFF LAND %FF
  c156 := %7FFF LAND %7FFF
  c157 := %7FFF LAND %FFFF
  c158 := %7FFF LAND %8000
  c159 := %7FFF LAND %12345678
  c160 := %7FFF LAND %FFFFFFFF
  c161 := %7FFF LAND 'A'
  c162 := %7FFF LAND 'AB'
  c163 := %7FFF LAND K
  c164 := %7FFF LAND KN
  c165 := %7FFF LAND SIZEOF REC
  c166 := %7FFF LAND xdat
  c167 := %7FFF LAND other
  c168 := %7FFF LAND 33
  c169 := %7FFF LAND 16
  c170 := %7FFF LAND 32
  c171 := %7FFF LAND dA
  c172 := %7FFF LAND dB
  c173 := %7FFF LAND dZ
  c174 := %7FFF LAND SIZEOF dB
  c175 := %FFFF LAND 0
  c176 := %FFFF LAND 1
  c177 := %FFFF LAND 5
  c178 := %FFFF LAND -5
  c179 := %FFFF LAND %7F
  c180 := %FFFF LAND %FF
  c181 := %FFFF LAND %7FFF
  c182 := %FFFF LAND %FFFF
  c183 := %FFFF LAND %8000
  c184 := %FFFF LAND %12345678
  c185 := %FFFF LAND %FFFFFFFF
  c186 := %FFFF LAND 'A'
  c187 := %FFFF LAND 'AB'
  c188 := %FFFF LAND K
  c189 := %FFFF LAND KN
  c190 := %FFFF LAND SIZEOF REC
  c191 := %FFFF LAND xdat
  c192 := %FFFF LAND other
  c193 := %FFFF LAND 33
  c194 := %FFFF LAND 16
  c195 := %FFFF LAND 32
  c196 := %FFFF LAND dA
  c197 := %FFFF LAND dB
  c198 := %FFFF LAND dZ
  c199 := %FFFF LAND SIZEOF dB
  c200 := %8000 LAND 0
  c201 := %8000 LAND 1
  c202 := %8000 LAND 5
  c203 := %8000 LAND -5
  c204 := %8000 LAND %7F
  c205 := %8000 LAND %FF
  c206 := %8000 LAND %7FFF
  c207 := %8000 LAND %FFFF
  c208 := %8000 LAND %8000
  c209 := %8000 LAND %12345678
  c210 := %8000 LAND %FFFFFFFF
  c211 := %8000 LAND 'A'
  c212 := %8000 LAND 'AB'
  c213 := %8000 LAND K
  c214 := %8000 LAND KN
  c215 := %8000 LAND SIZEOF REC
  c216 := %8000 LAND xdat
  c217 := %8000 LAND other
  c218 := %8000 LAND 33
  c219 := %8000 LAND 16
  c220 := %8000 LAND 32
  c221 := %8000 LAND dA
  c222 := %8000 LAND dB
  c223 := %8000 LAND dZ
  c224 := %8000 LAND SIZEOF dB
  c225 := %12345678 LAND 0
  c226 := %12345678 LAND 1
  c227 := %12345678 LAND 5
  c228 := %12345678 LAND -5
  c229 := %12345678 LAND %7F
  c230 := %12345678 LAND %FF
  c231 := %12345678 LAND %7FFF
  c232 := %12345678 LAND %FFFF
  c233 := %12345678 LAND %8000
  c234 := %12345678 LAND %12345678
  c235 := %12345678 LAND %FFFFFFFF
  c236 := %12345678 LAND 'A'
  c237 := %12345678 LAND 'AB'
  c238 := %12345678 LAND K
  c239 := %12345678 LAND KN
  c240 := %12345678 LAND SIZEOF REC
  c241 := %12345678 LAND xdat
  c242 := %12345678 LAND other
  c243 := %12345678 LAND 33
  c244 := %12345678 LAND 16
  c245 := %12345678 LAND 32
  c246 := %12345678 LAND dA
  c247 := %12345678 LAND dB
  c248 := %12345678 LAND dZ
  c249 := %12345678 LAND SIZEOF dB
  c250 := %FFFFFFFF LAND 0
  c251 := %FFFFFFFF LAND 1
  c252 := %FFFFFFFF LAND 5
  c253 := %FFFFFFFF LAND -5
  c254 := %FFFFFFFF LAND %7F
  c255 := %FFFFFFFF LAND %FF
  c256 := %FFFFFFFF LAND %7FFF
  c257 := %FFFFFFFF LAND %FFFF
  c258 := %FFFFFFFF LAND %8000
  c259 := %FFFFFFFF LAND %12345678
  c260 := %FFFFFFFF LAND %FFFFFFFF
  c261 := %FFFFFFFF LAND 'A'
  c262 := %FFFFFFFF LAND 'AB'
  c263 := %FFFFFFFF LAND K
  c264 := %FFFFFFFF LAND KN
  c265 := %FFFFFFFF LAND SIZEOF REC
  c266 := %FFFFFFFF LAND xdat
  c267 := %FFFFFFFF LAND other
  c268 := %FFFFFFFF LAND 33
  c269 := %FFFFFFFF LAND 16
  c270 := %FFFFFFFF LAND 32
  c271 := %FFFFFFFF LAND dA
  c272 := %FFFFFFFF LAND dB
  c273 := %FFFFFFFF LAND dZ
  c274 := %FFFFFFFF LAND SIZEOF dB
  c275 := 'A' LAND 0
  c276 := 'A' LAND 1
  c277 := 'A' LAND 5
  c278 := 'A' LAND -5
  c279 := 'A' LAND %7F
  c280 := 'A' LAND %FF
  c281 := 'A' LAND %7FFF
  c282 := 'A' LAND %FFFF
  c283 := 'A' LAND %8000
  c284 := 'A' LAND %12345678
  c285 := 'A' LAND %FFFFFFFF
  c286 := 'A' LAND 'A'
  c287 := 'A' LAND 'AB'
  c288 := 'A' LAND K
  c289 := 'A' LAND KN
  c290 := 'A' LAND SIZEOF REC
  c291 := 'A' LAND xdat
  c292 := 'A' LAND other
  c293 := 'A' LAND 33
  c294 := 'A' LAND 16
  c295 := 'A' LAND 32
  c296 := 'A' LAND dA
  c297 := 'A' LAND dB
  c298 := 'A' LAND dZ
  c299 := 'A' LAND SIZEOF dB
  c300 := 'AB' LAND 0
  c301 := 'AB' LAND 1
  c302 := 'AB' LAND 5
  c303 := 'AB' LAND -5
  c304 := 'AB' LAND %7F
  c305 := 'AB' LAND %FF
  c306 := 'AB' LAND %7FFF
  c307 := 'AB' LAND %FFFF
  c308 := 'AB' LAND %8000
  c309 := 'AB' LAND %12345678
  c310 := 'AB' LAND %FFFFFFFF
  c311 := 'AB' LAND 'A'
  c312 := 'AB' LAND 'AB'
  c313 := 'AB' LAND K
  c314 := 'AB' LAND KN
  c315 := 'AB' LAND SIZEOF REC
  c316 := 'AB' LAND xdat
  c317 := 'AB' LAND other
  c318 := 'AB' LAND 33
  c319 := 'AB' LAND 16
  c320 := 'AB' LAND 32
  c321 := 'AB' LAND dA
  c322 := 'AB' LAND dB
  c323 := 'AB' LAND dZ
  c324 := 'AB' LAND SIZEOF dB
  c325 := K LAND 0
  c326 := K LAND 1
  c327 := K LAND 5
  c328 := K LAND -5
  c329 := K LAND %7F
  c330 := K LAND %FF
  c331 := K LAND %7FFF
  c332 := K LAND %FFFF
  c333 := K LAND %8000
  c334 := K LAND %12345678
  c335 := K LAND %FFFFFFFF
  c336 := K LAND 'A'
  c337 := K LAND 'AB'
  c338 := K LAND K
  c339 := K LAND KN
  c340 := K LAND SIZEOF REC
  c341 := K LAND xdat
  c342 := K LAND other
  c343 := K LAND 33
  c344 := K LAND 16
  c345 := K LAND 32
  c346 := K LAND dA
  c347 := K LAND dB
  c348 := K LAND dZ
  c349 := K LAND SIZEOF dB
  c350 := KN LAND 0
  c351 := KN LAND 1
  c352 := KN LAND 5
  c353 := KN LAND -5
  c354 := KN LAND %7F
  c355 := KN LAND %FF
  c356 := KN LAND %7FFF
  c357 := KN LAND %FFFF
  c358 := KN LAND %8000
  c359 := KN LAND %12345678
  c360 := KN LAND %FFFFFFFF
  c361 := KN LAND 'A'
  c362 := KN LAND 'AB'
  c363 := KN LAND K
  c364 := KN LAND KN
  c365 := KN LAND SIZEOF REC
  c366 := KN LAND xdat
  c367 := KN LAND other
  c368 := KN LAND 33
  c369 := KN LAND 16
  c370 := KN LAND 32
  c371 := KN LAND dA
  c372 := KN LAND dB
  c373 := KN LAND dZ
  c374 := KN LAND SIZEOF dB
  c375 := SIZEOF REC LAND 0
  c376 := SIZEOF REC LAND 1
  c377 := SIZEOF REC LAND 5
  c378 := SIZEOF REC LAND -5
  c379 := SIZEOF REC LAND %7F
  c380 := SIZEOF REC LAND %FF
  c381 := SIZEOF REC LAND %7FFF
  c382 := SIZEOF REC LAND %FFFF
  c383 := SIZEOF REC LAND %8000
  c384 := SIZEOF REC LAND %12345678
  c385 := SIZEOF REC LAND %FFFFFFFF
  c386 := SIZEOF REC LAND 'A'
  c387 := SIZEOF REC LAND 'AB'
  c388 := SIZEOF REC LAND K
  c389 := SIZEOF REC LAND KN
  c390 := SIZEOF REC LAND SIZEOF REC
  c391 := SIZEOF REC LAND xdat
  c392 := SIZEOF REC LAND other
  c393 := SIZEOF REC LAND 33
  c394 := SIZEOF REC LAND 16
  c395 := SIZEOF REC LAND 32
  c396 := SIZEOF REC LAND dA
  c397 := SIZEOF REC LAND dB
  c398 := SIZEOF REC LAND dZ
  c399 := SIZEOF REC LAND SIZEOF dB
  c400 := xdat LAND 0
  c401 := xdat LAND 1
  c402 := xdat LAND 5
  c403 := xdat LAND -5
  c404 := xdat LAND %7F
  c405 := xdat LAND %FF
  c406 := xdat LAND %7FFF
  c407 := xdat LAND %FFFF
  c408 := xdat LAND %8000
  c409 := xdat LAND %12345678
  c410 := xdat LAND %FFFFFFFF
  c411 := xdat LAND 'A'
  c412 := xdat LAND 'AB'
  c413 := xdat LAND K
  c414 := xdat LAND KN
  c415 := xdat LAND SIZEOF REC
  c416 := xdat LAND xdat
  c417 := xdat LAND other
  c418 := xdat LAND 33
  c419 := xdat LAND 16
  c420 := xdat LAND 32
  c421 := xdat LAND dA
  c422 := xdat LAND dB
  c423 := xdat LAND dZ
  c424 := xdat LAND SIZEOF dB
  c425 := other LAND 0
  c426 := other LAND 1
  c427 := other LAND 5
  c428 := other LAND -5
  c429 := other LAND %7F
  c430 := other LAND %FF
  c431 := other LAND %7FFF
  c432 := other LAND %FFFF
  c433 := other LAND %8000
  c434 := other LAND %12345678
  c435 := other LAND %FFFFFFFF
  c436 := other LAND 'A'
  c437 := other LAND 'AB'
  c438 := other LAND K
  c439 := other LAND KN
  c440 := other LAND SIZEOF REC
  c441 := other LAND xdat
  c442 := other LAND other
  c443 := other LAND 33
  c444 := other LAND 16
  c445 := other LAND 32
  c446 := other LAND dA
  c447 := other LAND dB
  c448 := other LAND dZ
  c449 := other LAND SIZEOF dB
  c450 := 33 LAND 0
  c451 := 33 LAND 1
  c452 := 33 LAND 5
  c453 := 33 LAND -5
  c454 := 33 LAND %7F
  c455 := 33 LAND %FF
  c456 := 33 LAND %7FFF
  c457 := 33 LAND %FFFF
  c458 := 33 LAND %8000
  c459 := 33 LAND %12345678
  c460 := 33 LAND %FFFFFFFF
  c461 := 33 LAND 'A'
  c462 := 33 LAND 'AB'
  c463 := 33 LAND K
  c464 := 33 LAND KN
  c465 := 33 LAND SIZEOF REC
  c466 := 33 LAND xdat
  c467 := 33 LAND other
  c468 := 33 LAND 33
  c469 := 33 LAND 16
  c470 := 33 LAND 32
  c471 := 33 LAND dA
  c472 := 33 LAND dB
  c473 := 33 LAND dZ
  c474 := 33 LAND SIZEOF dB
  c475 := 16 LAND 0
  c476 := 16 LAND 1
  c477 := 16 LAND 5
  c478 := 16 LAND -5
  c479 := 16 LAND %7F
  c480 := 16 LAND %FF
  c481 := 16 LAND %7FFF
  c482 := 16 LAND %FFFF
  c483 := 16 LAND %8000
  c484 := 16 LAND %12345678
  c485 := 16 LAND %FFFFFFFF
  c486 := 16 LAND 'A'
  c487 := 16 LAND 'AB'
  c488 := 16 LAND K
  c489 := 16 LAND KN
  c490 := 16 LAND SIZEOF REC
  c491 := 16 LAND xdat
  c492 := 16 LAND other
  c493 := 16 LAND 33
  c494 := 16 LAND 16
  c495 := 16 LAND 32
  c496 := 16 LAND dA
  c497 := 16 LAND dB
  c498 := 16 LAND dZ
  c499 := 16 LAND SIZEOF dB
  c500 := 32 LAND 0
  c501 := 32 LAND 1
  c502 := 32 LAND 5
  c503 := 32 LAND -5
  c504 := 32 LAND %7F
  c505 := 32 LAND %FF
  c506 := 32 LAND %7FFF
  c507 := 32 LAND %FFFF
  c508 := 32 LAND %8000
  c509 := 32 LAND %12345678
  c510 := 32 LAND %FFFFFFFF
  c511 := 32 LAND 'A'
  c512 := 32 LAND 'AB'
  c513 := 32 LAND K
  c514 := 32 LAND KN
  c515 := 32 LAND SIZEOF REC
  c516 := 32 LAND xdat
  c517 := 32 LAND other
  c518 := 32 LAND 33
  c519 := 32 LAND 16
  c520 := 32 LAND 32
  c521 := 32 LAND dA
  c522 := 32 LAND dB
  c523 := 32 LAND dZ
  c524 := 32 LAND SIZEOF dB
  c525 := dA LAND 0
  c526 := dA LAND 1
  c527 := dA LAND 5
  c528 := dA LAND -5
  c529 := dA LAND %7F
  c530 := dA LAND %FF
  c531 := dA LAND %7FFF
  c532 := dA LAND %FFFF
  c533 := dA LAND %8000
  c534 := dA LAND %12345678
  c535 := dA LAND %FFFFFFFF
  c536 := dA LAND 'A'
  c537 := dA LAND 'AB'
  c538 := dA LAND K
  c539 := dA LAND KN
  c540 := dA LAND SIZEOF REC
  c541 := dA LAND xdat
  c542 := dA LAND other
  c543 := dA LAND 33
  c544 := dA LAND 16
  c545 := dA LAND 32
  c546 := dA LAND dA
  c547 := dA LAND dB
  c548 := dA LAND dZ
  c549 := dA LAND SIZEOF dB
  c550 := dB LAND 0
  c551 := dB LAND 1
  c552 := dB LAND 5
  c553 := dB LAND -5
  c554 := dB LAND %7F
  c555 := dB LAND %FF
  c556 := dB LAND %7FFF
  c557 := dB LAND %FFFF
  c558 := dB LAND %8000
  c559 := dB LAND %12345678
  c560 := dB LAND %FFFFFFFF
  c561 := dB LAND 'A'
  c562 := dB LAND 'AB'
  c563 := dB LAND K
  c564 := dB LAND KN
  c565 := dB LAND SIZEOF REC
  c566 := dB LAND xdat
  c567 := dB LAND other
  c568 := dB LAND 33
  c569 := dB LAND 16
  c570 := dB LAND 32
  c571 := dB LAND dA
  c572 := dB LAND dB
  c573 := dB LAND dZ
  c574 := dB LAND SIZEOF dB
  c575 := dZ LAND 0
  c576 := dZ LAND 1
  c577 := dZ LAND 5
  c578 := dZ LAND -5
  c579 := dZ LAND %7F
  c580 := dZ LAND %FF
  c581 := dZ LAND %7FFF
  c582 := dZ LAND %FFFF
  c583 := dZ LAND %8000
  c584 := dZ LAND %12345678
  c585 := dZ LAND %FFFFFFFF
  c586 := dZ LAND 'A'
  c587 := dZ LAND 'AB'
  c588 := dZ LAND K
  c589 := dZ LAND KN
  c590 := dZ LAND SIZEOF REC
  c591 := dZ LAND xdat
  c592 := dZ LAND other
  c593 := dZ LAND 33
  c594 := dZ LAND 16
  c595 := dZ LAND 32
  c596 := dZ LAND dA
  c597 := dZ LAND dB
  c598 := dZ LAND dZ
  c599 := dZ LAND SIZEOF dB
  c600 := SIZEOF dB LAND 0
  c601 := SIZEOF dB LAND 1
  c602 := SIZEOF dB LAND 5
  c603 := SIZEOF dB LAND -5
  c604 := SIZEOF dB LAND %7F
  c605 := SIZEOF dB LAND %FF
  c606 := SIZEOF dB LAND %7FFF
  c607 := SIZEOF dB LAND %FFFF
  c608 := SIZEOF dB LAND %8000
  c609 := SIZEOF dB LAND %12345678
  c610 := SIZEOF dB LAND %FFFFFFFF
  c611 := SIZEOF dB LAND 'A'
  c612 := SIZEOF dB LAND 'AB'
  c613 := SIZEOF dB LAND K
  c614 := SIZEOF dB LAND KN
  c615 := SIZEOF dB LAND SIZEOF REC
  c616 := SIZEOF dB LAND xdat
  c617 := SIZEOF dB LAND other
  c618 := SIZEOF dB LAND 33
  c619 := SIZEOF dB LAND 16
  c620 := SIZEOF dB LAND 32
  c621 := SIZEOF dB LAND dA
  c622 := SIZEOF dB LAND dB
  c623 := SIZEOF dB LAND dZ
  c624 := SIZEOF dB LAND SIZEOF dB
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
  ldl rr4,#c550
  ldl rr4,#c551
  ldl rr4,#c552
  ldl rr4,#c553
  ldl rr4,#c554
  ldl rr4,#c555
  ldl rr4,#c556
  ldl rr4,#c557
  ldl rr4,#c558
  ldl rr4,#c559
  ldl rr4,#c560
  ldl rr4,#c561
  ldl rr4,#c562
  ldl rr4,#c563
  ldl rr4,#c564
  ldl rr4,#c565
  ldl rr4,#c566
  ldl rr4,#c567
  ldl rr4,#c568
  ldl rr4,#c569
  ldl rr4,#c570
  ldl rr4,#c571
  ldl rr4,#c572
  ldl rr4,#c573
  ldl rr4,#c574
  ldl rr4,#c575
  ldl rr4,#c576
  ldl rr4,#c577
  ldl rr4,#c578
  ldl rr4,#c579
  ldl rr4,#c580
  ldl rr4,#c581
  ldl rr4,#c582
  ldl rr4,#c583
  ldl rr4,#c584
  ldl rr4,#c585
  ldl rr4,#c586
  ldl rr4,#c587
  ldl rr4,#c588
  ldl rr4,#c589
  ldl rr4,#c590
  ldl rr4,#c591
  ldl rr4,#c592
  ldl rr4,#c593
  ldl rr4,#c594
  ldl rr4,#c595
  ldl rr4,#c596
  ldl rr4,#c597
  ldl rr4,#c598
  ldl rr4,#c599
  ldl rr4,#c600
  ldl rr4,#c601
  ldl rr4,#c602
  ldl rr4,#c603
  ldl rr4,#c604
  ldl rr4,#c605
  ldl rr4,#c606
  ldl rr4,#c607
  ldl rr4,#c608
  ldl rr4,#c609
  ldl rr4,#c610
  ldl rr4,#c611
  ldl rr4,#c612
  ldl rr4,#c613
  ldl rr4,#c614
  ldl rr4,#c615
  ldl rr4,#c616
  ldl rr4,#c617
  ldl rr4,#c618
  ldl rr4,#c619
  ldl rr4,#c620
  ldl rr4,#c621
  ldl rr4,#c622
  ldl rr4,#c623
  ldl rr4,#c624
fwd:
  ret
END tproc
GLOBAL
  dZ WORD
END t
