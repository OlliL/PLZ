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
  c000 := 0 LOR 0
  c001 := 0 LOR 1
  c002 := 0 LOR 5
  c003 := 0 LOR -5
  c004 := 0 LOR %7F
  c005 := 0 LOR %FF
  c006 := 0 LOR %7FFF
  c007 := 0 LOR %FFFF
  c008 := 0 LOR %8000
  c009 := 0 LOR %12345678
  c010 := 0 LOR %FFFFFFFF
  c011 := 0 LOR 'A'
  c012 := 0 LOR 'AB'
  c013 := 0 LOR K
  c014 := 0 LOR KN
  c015 := 0 LOR SIZEOF REC
  c016 := 0 LOR xdat
  c017 := 0 LOR other
  c018 := 0 LOR 33
  c019 := 0 LOR 16
  c020 := 0 LOR 32
  c021 := 0 LOR dA
  c022 := 0 LOR dB
  c023 := 0 LOR dZ
  c024 := 0 LOR SIZEOF dB
  c025 := 1 LOR 0
  c026 := 1 LOR 1
  c027 := 1 LOR 5
  c028 := 1 LOR -5
  c029 := 1 LOR %7F
  c030 := 1 LOR %FF
  c031 := 1 LOR %7FFF
  c032 := 1 LOR %FFFF
  c033 := 1 LOR %8000
  c034 := 1 LOR %12345678
  c035 := 1 LOR %FFFFFFFF
  c036 := 1 LOR 'A'
  c037 := 1 LOR 'AB'
  c038 := 1 LOR K
  c039 := 1 LOR KN
  c040 := 1 LOR SIZEOF REC
  c041 := 1 LOR xdat
  c042 := 1 LOR other
  c043 := 1 LOR 33
  c044 := 1 LOR 16
  c045 := 1 LOR 32
  c046 := 1 LOR dA
  c047 := 1 LOR dB
  c048 := 1 LOR dZ
  c049 := 1 LOR SIZEOF dB
  c050 := 5 LOR 0
  c051 := 5 LOR 1
  c052 := 5 LOR 5
  c053 := 5 LOR -5
  c054 := 5 LOR %7F
  c055 := 5 LOR %FF
  c056 := 5 LOR %7FFF
  c057 := 5 LOR %FFFF
  c058 := 5 LOR %8000
  c059 := 5 LOR %12345678
  c060 := 5 LOR %FFFFFFFF
  c061 := 5 LOR 'A'
  c062 := 5 LOR 'AB'
  c063 := 5 LOR K
  c064 := 5 LOR KN
  c065 := 5 LOR SIZEOF REC
  c066 := 5 LOR xdat
  c067 := 5 LOR other
  c068 := 5 LOR 33
  c069 := 5 LOR 16
  c070 := 5 LOR 32
  c071 := 5 LOR dA
  c072 := 5 LOR dB
  c073 := 5 LOR dZ
  c074 := 5 LOR SIZEOF dB
  c075 := -5 LOR 0
  c076 := -5 LOR 1
  c077 := -5 LOR 5
  c078 := -5 LOR -5
  c079 := -5 LOR %7F
  c080 := -5 LOR %FF
  c081 := -5 LOR %7FFF
  c082 := -5 LOR %FFFF
  c083 := -5 LOR %8000
  c084 := -5 LOR %12345678
  c085 := -5 LOR %FFFFFFFF
  c086 := -5 LOR 'A'
  c087 := -5 LOR 'AB'
  c088 := -5 LOR K
  c089 := -5 LOR KN
  c090 := -5 LOR SIZEOF REC
  c091 := -5 LOR xdat
  c092 := -5 LOR other
  c093 := -5 LOR 33
  c094 := -5 LOR 16
  c095 := -5 LOR 32
  c096 := -5 LOR dA
  c097 := -5 LOR dB
  c098 := -5 LOR dZ
  c099 := -5 LOR SIZEOF dB
  c100 := %7F LOR 0
  c101 := %7F LOR 1
  c102 := %7F LOR 5
  c103 := %7F LOR -5
  c104 := %7F LOR %7F
  c105 := %7F LOR %FF
  c106 := %7F LOR %7FFF
  c107 := %7F LOR %FFFF
  c108 := %7F LOR %8000
  c109 := %7F LOR %12345678
  c110 := %7F LOR %FFFFFFFF
  c111 := %7F LOR 'A'
  c112 := %7F LOR 'AB'
  c113 := %7F LOR K
  c114 := %7F LOR KN
  c115 := %7F LOR SIZEOF REC
  c116 := %7F LOR xdat
  c117 := %7F LOR other
  c118 := %7F LOR 33
  c119 := %7F LOR 16
  c120 := %7F LOR 32
  c121 := %7F LOR dA
  c122 := %7F LOR dB
  c123 := %7F LOR dZ
  c124 := %7F LOR SIZEOF dB
  c125 := %FF LOR 0
  c126 := %FF LOR 1
  c127 := %FF LOR 5
  c128 := %FF LOR -5
  c129 := %FF LOR %7F
  c130 := %FF LOR %FF
  c131 := %FF LOR %7FFF
  c132 := %FF LOR %FFFF
  c133 := %FF LOR %8000
  c134 := %FF LOR %12345678
  c135 := %FF LOR %FFFFFFFF
  c136 := %FF LOR 'A'
  c137 := %FF LOR 'AB'
  c138 := %FF LOR K
  c139 := %FF LOR KN
  c140 := %FF LOR SIZEOF REC
  c141 := %FF LOR xdat
  c142 := %FF LOR other
  c143 := %FF LOR 33
  c144 := %FF LOR 16
  c145 := %FF LOR 32
  c146 := %FF LOR dA
  c147 := %FF LOR dB
  c148 := %FF LOR dZ
  c149 := %FF LOR SIZEOF dB
  c150 := %7FFF LOR 0
  c151 := %7FFF LOR 1
  c152 := %7FFF LOR 5
  c153 := %7FFF LOR -5
  c154 := %7FFF LOR %7F
  c155 := %7FFF LOR %FF
  c156 := %7FFF LOR %7FFF
  c157 := %7FFF LOR %FFFF
  c158 := %7FFF LOR %8000
  c159 := %7FFF LOR %12345678
  c160 := %7FFF LOR %FFFFFFFF
  c161 := %7FFF LOR 'A'
  c162 := %7FFF LOR 'AB'
  c163 := %7FFF LOR K
  c164 := %7FFF LOR KN
  c165 := %7FFF LOR SIZEOF REC
  c166 := %7FFF LOR xdat
  c167 := %7FFF LOR other
  c168 := %7FFF LOR 33
  c169 := %7FFF LOR 16
  c170 := %7FFF LOR 32
  c171 := %7FFF LOR dA
  c172 := %7FFF LOR dB
  c173 := %7FFF LOR dZ
  c174 := %7FFF LOR SIZEOF dB
  c175 := %FFFF LOR 0
  c176 := %FFFF LOR 1
  c177 := %FFFF LOR 5
  c178 := %FFFF LOR -5
  c179 := %FFFF LOR %7F
  c180 := %FFFF LOR %FF
  c181 := %FFFF LOR %7FFF
  c182 := %FFFF LOR %FFFF
  c183 := %FFFF LOR %8000
  c184 := %FFFF LOR %12345678
  c185 := %FFFF LOR %FFFFFFFF
  c186 := %FFFF LOR 'A'
  c187 := %FFFF LOR 'AB'
  c188 := %FFFF LOR K
  c189 := %FFFF LOR KN
  c190 := %FFFF LOR SIZEOF REC
  c191 := %FFFF LOR xdat
  c192 := %FFFF LOR other
  c193 := %FFFF LOR 33
  c194 := %FFFF LOR 16
  c195 := %FFFF LOR 32
  c196 := %FFFF LOR dA
  c197 := %FFFF LOR dB
  c198 := %FFFF LOR dZ
  c199 := %FFFF LOR SIZEOF dB
  c200 := %8000 LOR 0
  c201 := %8000 LOR 1
  c202 := %8000 LOR 5
  c203 := %8000 LOR -5
  c204 := %8000 LOR %7F
  c205 := %8000 LOR %FF
  c206 := %8000 LOR %7FFF
  c207 := %8000 LOR %FFFF
  c208 := %8000 LOR %8000
  c209 := %8000 LOR %12345678
  c210 := %8000 LOR %FFFFFFFF
  c211 := %8000 LOR 'A'
  c212 := %8000 LOR 'AB'
  c213 := %8000 LOR K
  c214 := %8000 LOR KN
  c215 := %8000 LOR SIZEOF REC
  c216 := %8000 LOR xdat
  c217 := %8000 LOR other
  c218 := %8000 LOR 33
  c219 := %8000 LOR 16
  c220 := %8000 LOR 32
  c221 := %8000 LOR dA
  c222 := %8000 LOR dB
  c223 := %8000 LOR dZ
  c224 := %8000 LOR SIZEOF dB
  c225 := %12345678 LOR 0
  c226 := %12345678 LOR 1
  c227 := %12345678 LOR 5
  c228 := %12345678 LOR -5
  c229 := %12345678 LOR %7F
  c230 := %12345678 LOR %FF
  c231 := %12345678 LOR %7FFF
  c232 := %12345678 LOR %FFFF
  c233 := %12345678 LOR %8000
  c234 := %12345678 LOR %12345678
  c235 := %12345678 LOR %FFFFFFFF
  c236 := %12345678 LOR 'A'
  c237 := %12345678 LOR 'AB'
  c238 := %12345678 LOR K
  c239 := %12345678 LOR KN
  c240 := %12345678 LOR SIZEOF REC
  c241 := %12345678 LOR xdat
  c242 := %12345678 LOR other
  c243 := %12345678 LOR 33
  c244 := %12345678 LOR 16
  c245 := %12345678 LOR 32
  c246 := %12345678 LOR dA
  c247 := %12345678 LOR dB
  c248 := %12345678 LOR dZ
  c249 := %12345678 LOR SIZEOF dB
  c250 := %FFFFFFFF LOR 0
  c251 := %FFFFFFFF LOR 1
  c252 := %FFFFFFFF LOR 5
  c253 := %FFFFFFFF LOR -5
  c254 := %FFFFFFFF LOR %7F
  c255 := %FFFFFFFF LOR %FF
  c256 := %FFFFFFFF LOR %7FFF
  c257 := %FFFFFFFF LOR %FFFF
  c258 := %FFFFFFFF LOR %8000
  c259 := %FFFFFFFF LOR %12345678
  c260 := %FFFFFFFF LOR %FFFFFFFF
  c261 := %FFFFFFFF LOR 'A'
  c262 := %FFFFFFFF LOR 'AB'
  c263 := %FFFFFFFF LOR K
  c264 := %FFFFFFFF LOR KN
  c265 := %FFFFFFFF LOR SIZEOF REC
  c266 := %FFFFFFFF LOR xdat
  c267 := %FFFFFFFF LOR other
  c268 := %FFFFFFFF LOR 33
  c269 := %FFFFFFFF LOR 16
  c270 := %FFFFFFFF LOR 32
  c271 := %FFFFFFFF LOR dA
  c272 := %FFFFFFFF LOR dB
  c273 := %FFFFFFFF LOR dZ
  c274 := %FFFFFFFF LOR SIZEOF dB
  c275 := 'A' LOR 0
  c276 := 'A' LOR 1
  c277 := 'A' LOR 5
  c278 := 'A' LOR -5
  c279 := 'A' LOR %7F
  c280 := 'A' LOR %FF
  c281 := 'A' LOR %7FFF
  c282 := 'A' LOR %FFFF
  c283 := 'A' LOR %8000
  c284 := 'A' LOR %12345678
  c285 := 'A' LOR %FFFFFFFF
  c286 := 'A' LOR 'A'
  c287 := 'A' LOR 'AB'
  c288 := 'A' LOR K
  c289 := 'A' LOR KN
  c290 := 'A' LOR SIZEOF REC
  c291 := 'A' LOR xdat
  c292 := 'A' LOR other
  c293 := 'A' LOR 33
  c294 := 'A' LOR 16
  c295 := 'A' LOR 32
  c296 := 'A' LOR dA
  c297 := 'A' LOR dB
  c298 := 'A' LOR dZ
  c299 := 'A' LOR SIZEOF dB
  c300 := 'AB' LOR 0
  c301 := 'AB' LOR 1
  c302 := 'AB' LOR 5
  c303 := 'AB' LOR -5
  c304 := 'AB' LOR %7F
  c305 := 'AB' LOR %FF
  c306 := 'AB' LOR %7FFF
  c307 := 'AB' LOR %FFFF
  c308 := 'AB' LOR %8000
  c309 := 'AB' LOR %12345678
  c310 := 'AB' LOR %FFFFFFFF
  c311 := 'AB' LOR 'A'
  c312 := 'AB' LOR 'AB'
  c313 := 'AB' LOR K
  c314 := 'AB' LOR KN
  c315 := 'AB' LOR SIZEOF REC
  c316 := 'AB' LOR xdat
  c317 := 'AB' LOR other
  c318 := 'AB' LOR 33
  c319 := 'AB' LOR 16
  c320 := 'AB' LOR 32
  c321 := 'AB' LOR dA
  c322 := 'AB' LOR dB
  c323 := 'AB' LOR dZ
  c324 := 'AB' LOR SIZEOF dB
  c325 := K LOR 0
  c326 := K LOR 1
  c327 := K LOR 5
  c328 := K LOR -5
  c329 := K LOR %7F
  c330 := K LOR %FF
  c331 := K LOR %7FFF
  c332 := K LOR %FFFF
  c333 := K LOR %8000
  c334 := K LOR %12345678
  c335 := K LOR %FFFFFFFF
  c336 := K LOR 'A'
  c337 := K LOR 'AB'
  c338 := K LOR K
  c339 := K LOR KN
  c340 := K LOR SIZEOF REC
  c341 := K LOR xdat
  c342 := K LOR other
  c343 := K LOR 33
  c344 := K LOR 16
  c345 := K LOR 32
  c346 := K LOR dA
  c347 := K LOR dB
  c348 := K LOR dZ
  c349 := K LOR SIZEOF dB
  c350 := KN LOR 0
  c351 := KN LOR 1
  c352 := KN LOR 5
  c353 := KN LOR -5
  c354 := KN LOR %7F
  c355 := KN LOR %FF
  c356 := KN LOR %7FFF
  c357 := KN LOR %FFFF
  c358 := KN LOR %8000
  c359 := KN LOR %12345678
  c360 := KN LOR %FFFFFFFF
  c361 := KN LOR 'A'
  c362 := KN LOR 'AB'
  c363 := KN LOR K
  c364 := KN LOR KN
  c365 := KN LOR SIZEOF REC
  c366 := KN LOR xdat
  c367 := KN LOR other
  c368 := KN LOR 33
  c369 := KN LOR 16
  c370 := KN LOR 32
  c371 := KN LOR dA
  c372 := KN LOR dB
  c373 := KN LOR dZ
  c374 := KN LOR SIZEOF dB
  c375 := SIZEOF REC LOR 0
  c376 := SIZEOF REC LOR 1
  c377 := SIZEOF REC LOR 5
  c378 := SIZEOF REC LOR -5
  c379 := SIZEOF REC LOR %7F
  c380 := SIZEOF REC LOR %FF
  c381 := SIZEOF REC LOR %7FFF
  c382 := SIZEOF REC LOR %FFFF
  c383 := SIZEOF REC LOR %8000
  c384 := SIZEOF REC LOR %12345678
  c385 := SIZEOF REC LOR %FFFFFFFF
  c386 := SIZEOF REC LOR 'A'
  c387 := SIZEOF REC LOR 'AB'
  c388 := SIZEOF REC LOR K
  c389 := SIZEOF REC LOR KN
  c390 := SIZEOF REC LOR SIZEOF REC
  c391 := SIZEOF REC LOR xdat
  c392 := SIZEOF REC LOR other
  c393 := SIZEOF REC LOR 33
  c394 := SIZEOF REC LOR 16
  c395 := SIZEOF REC LOR 32
  c396 := SIZEOF REC LOR dA
  c397 := SIZEOF REC LOR dB
  c398 := SIZEOF REC LOR dZ
  c399 := SIZEOF REC LOR SIZEOF dB
  c400 := xdat LOR 0
  c401 := xdat LOR 1
  c402 := xdat LOR 5
  c403 := xdat LOR -5
  c404 := xdat LOR %7F
  c405 := xdat LOR %FF
  c406 := xdat LOR %7FFF
  c407 := xdat LOR %FFFF
  c408 := xdat LOR %8000
  c409 := xdat LOR %12345678
  c410 := xdat LOR %FFFFFFFF
  c411 := xdat LOR 'A'
  c412 := xdat LOR 'AB'
  c413 := xdat LOR K
  c414 := xdat LOR KN
  c415 := xdat LOR SIZEOF REC
  c416 := xdat LOR xdat
  c417 := xdat LOR other
  c418 := xdat LOR 33
  c419 := xdat LOR 16
  c420 := xdat LOR 32
  c421 := xdat LOR dA
  c422 := xdat LOR dB
  c423 := xdat LOR dZ
  c424 := xdat LOR SIZEOF dB
  c425 := other LOR 0
  c426 := other LOR 1
  c427 := other LOR 5
  c428 := other LOR -5
  c429 := other LOR %7F
  c430 := other LOR %FF
  c431 := other LOR %7FFF
  c432 := other LOR %FFFF
  c433 := other LOR %8000
  c434 := other LOR %12345678
  c435 := other LOR %FFFFFFFF
  c436 := other LOR 'A'
  c437 := other LOR 'AB'
  c438 := other LOR K
  c439 := other LOR KN
  c440 := other LOR SIZEOF REC
  c441 := other LOR xdat
  c442 := other LOR other
  c443 := other LOR 33
  c444 := other LOR 16
  c445 := other LOR 32
  c446 := other LOR dA
  c447 := other LOR dB
  c448 := other LOR dZ
  c449 := other LOR SIZEOF dB
  c450 := 33 LOR 0
  c451 := 33 LOR 1
  c452 := 33 LOR 5
  c453 := 33 LOR -5
  c454 := 33 LOR %7F
  c455 := 33 LOR %FF
  c456 := 33 LOR %7FFF
  c457 := 33 LOR %FFFF
  c458 := 33 LOR %8000
  c459 := 33 LOR %12345678
  c460 := 33 LOR %FFFFFFFF
  c461 := 33 LOR 'A'
  c462 := 33 LOR 'AB'
  c463 := 33 LOR K
  c464 := 33 LOR KN
  c465 := 33 LOR SIZEOF REC
  c466 := 33 LOR xdat
  c467 := 33 LOR other
  c468 := 33 LOR 33
  c469 := 33 LOR 16
  c470 := 33 LOR 32
  c471 := 33 LOR dA
  c472 := 33 LOR dB
  c473 := 33 LOR dZ
  c474 := 33 LOR SIZEOF dB
  c475 := 16 LOR 0
  c476 := 16 LOR 1
  c477 := 16 LOR 5
  c478 := 16 LOR -5
  c479 := 16 LOR %7F
  c480 := 16 LOR %FF
  c481 := 16 LOR %7FFF
  c482 := 16 LOR %FFFF
  c483 := 16 LOR %8000
  c484 := 16 LOR %12345678
  c485 := 16 LOR %FFFFFFFF
  c486 := 16 LOR 'A'
  c487 := 16 LOR 'AB'
  c488 := 16 LOR K
  c489 := 16 LOR KN
  c490 := 16 LOR SIZEOF REC
  c491 := 16 LOR xdat
  c492 := 16 LOR other
  c493 := 16 LOR 33
  c494 := 16 LOR 16
  c495 := 16 LOR 32
  c496 := 16 LOR dA
  c497 := 16 LOR dB
  c498 := 16 LOR dZ
  c499 := 16 LOR SIZEOF dB
  c500 := 32 LOR 0
  c501 := 32 LOR 1
  c502 := 32 LOR 5
  c503 := 32 LOR -5
  c504 := 32 LOR %7F
  c505 := 32 LOR %FF
  c506 := 32 LOR %7FFF
  c507 := 32 LOR %FFFF
  c508 := 32 LOR %8000
  c509 := 32 LOR %12345678
  c510 := 32 LOR %FFFFFFFF
  c511 := 32 LOR 'A'
  c512 := 32 LOR 'AB'
  c513 := 32 LOR K
  c514 := 32 LOR KN
  c515 := 32 LOR SIZEOF REC
  c516 := 32 LOR xdat
  c517 := 32 LOR other
  c518 := 32 LOR 33
  c519 := 32 LOR 16
  c520 := 32 LOR 32
  c521 := 32 LOR dA
  c522 := 32 LOR dB
  c523 := 32 LOR dZ
  c524 := 32 LOR SIZEOF dB
  c525 := dA LOR 0
  c526 := dA LOR 1
  c527 := dA LOR 5
  c528 := dA LOR -5
  c529 := dA LOR %7F
  c530 := dA LOR %FF
  c531 := dA LOR %7FFF
  c532 := dA LOR %FFFF
  c533 := dA LOR %8000
  c534 := dA LOR %12345678
  c535 := dA LOR %FFFFFFFF
  c536 := dA LOR 'A'
  c537 := dA LOR 'AB'
  c538 := dA LOR K
  c539 := dA LOR KN
  c540 := dA LOR SIZEOF REC
  c541 := dA LOR xdat
  c542 := dA LOR other
  c543 := dA LOR 33
  c544 := dA LOR 16
  c545 := dA LOR 32
  c546 := dA LOR dA
  c547 := dA LOR dB
  c548 := dA LOR dZ
  c549 := dA LOR SIZEOF dB
  c550 := dB LOR 0
  c551 := dB LOR 1
  c552 := dB LOR 5
  c553 := dB LOR -5
  c554 := dB LOR %7F
  c555 := dB LOR %FF
  c556 := dB LOR %7FFF
  c557 := dB LOR %FFFF
  c558 := dB LOR %8000
  c559 := dB LOR %12345678
  c560 := dB LOR %FFFFFFFF
  c561 := dB LOR 'A'
  c562 := dB LOR 'AB'
  c563 := dB LOR K
  c564 := dB LOR KN
  c565 := dB LOR SIZEOF REC
  c566 := dB LOR xdat
  c567 := dB LOR other
  c568 := dB LOR 33
  c569 := dB LOR 16
  c570 := dB LOR 32
  c571 := dB LOR dA
  c572 := dB LOR dB
  c573 := dB LOR dZ
  c574 := dB LOR SIZEOF dB
  c575 := dZ LOR 0
  c576 := dZ LOR 1
  c577 := dZ LOR 5
  c578 := dZ LOR -5
  c579 := dZ LOR %7F
  c580 := dZ LOR %FF
  c581 := dZ LOR %7FFF
  c582 := dZ LOR %FFFF
  c583 := dZ LOR %8000
  c584 := dZ LOR %12345678
  c585 := dZ LOR %FFFFFFFF
  c586 := dZ LOR 'A'
  c587 := dZ LOR 'AB'
  c588 := dZ LOR K
  c589 := dZ LOR KN
  c590 := dZ LOR SIZEOF REC
  c591 := dZ LOR xdat
  c592 := dZ LOR other
  c593 := dZ LOR 33
  c594 := dZ LOR 16
  c595 := dZ LOR 32
  c596 := dZ LOR dA
  c597 := dZ LOR dB
  c598 := dZ LOR dZ
  c599 := dZ LOR SIZEOF dB
  c600 := SIZEOF dB LOR 0
  c601 := SIZEOF dB LOR 1
  c602 := SIZEOF dB LOR 5
  c603 := SIZEOF dB LOR -5
  c604 := SIZEOF dB LOR %7F
  c605 := SIZEOF dB LOR %FF
  c606 := SIZEOF dB LOR %7FFF
  c607 := SIZEOF dB LOR %FFFF
  c608 := SIZEOF dB LOR %8000
  c609 := SIZEOF dB LOR %12345678
  c610 := SIZEOF dB LOR %FFFFFFFF
  c611 := SIZEOF dB LOR 'A'
  c612 := SIZEOF dB LOR 'AB'
  c613 := SIZEOF dB LOR K
  c614 := SIZEOF dB LOR KN
  c615 := SIZEOF dB LOR SIZEOF REC
  c616 := SIZEOF dB LOR xdat
  c617 := SIZEOF dB LOR other
  c618 := SIZEOF dB LOR 33
  c619 := SIZEOF dB LOR 16
  c620 := SIZEOF dB LOR 32
  c621 := SIZEOF dB LOR dA
  c622 := SIZEOF dB LOR dB
  c623 := SIZEOF dB LOR dZ
  c624 := SIZEOF dB LOR SIZEOF dB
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
