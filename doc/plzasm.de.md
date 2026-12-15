# PLZ/ASM für den U8000/Z8000

*English version: [plzasm.md](plzasm.md)*

**Inhalt**

- [1. Ein erstes Modul](#1-ein-erstes-modul)
- [2. Anweisungen](#2-anweisungen)
- [3. Operanden](#3-operanden)
- [4. Ausdrücke zur Übersetzungszeit](#4-ausdrücke-zur-übersetzungszeit)
- [5. Sektionen, Adresszähler und Assemblersteueranweisungen](#5-sektionen-adresszähler-und-assemblersteueranweisungen)
- [6. Der Kern in PLZ/ASM](#6-der-kern-in-plzasm)
- [7. Die Befehle des U8000/Z8000](#7-die-befehle-des-u8000z8000)
- [8. Abweichungen vom Zilog-Handbuch](#8-abweichungen-vom-zilog-handbuch)

PLZ/ASM ist das Assembler-Mitglied der PLZ-Familie: Z8000-Maschinenbefehle, geschrieben innerhalb der Struktur des
PLZ-Kerns (doc/plz.de.md) mit seinen Modulen, Vereinbarungen, Prozeduren und strukturierten Anweisungen. Dieses
Dokument beschreibt, was PLZ/ASM zum Kern hinzufügt: die Anweisungen und Operanden des Prozessors, die Ausdrücke zur
Übersetzungszeit, die Assemblersteueranweisungen, Sektionen und den Adresszähler sowie die Liste der Befehle.

Beschrieben wird die Sprache, die `plzasmz8000` annimmt (z8000/plzasm; es verhält sich wie plzasm 1.6 des
WEGA-Systems). Wo es vom *Z8000 PLZ/ASM Assembly Language Programming Manual* von Zilog (1979) abweicht, gilt das
Programm; solche Stellen wurden gemessen und sind gekennzeichnet. Wie der Assembler aufgerufen wird (Optionen,
Listing, Objektformate), steht in z8000/plzasm/README.md.

Die Beispiele sind in Kleinbuchstaben geschrieben, wie die meisten PLZ/ASM-Quellen; Schlüsselwörter, Register und
Mnemoniks dürfen ganz in Groß- oder ganz in Kleinbuchstaben stehen (doc/plz.de.md 2.3).

## 1. Ein erstes Modul

    hello MODULE
    CONSTANT
      CR := %0D
    EXTERNAL
      putc PROCEDURE                 ! gibt das Byte in rl7 aus !
    INTERNAL
      text ARRAY [* BYTE] := 'Hello%R'
    GLOBAL
    main PROCEDURE
      ENTRY
        ld   r5,#text                ! r5: das nächste Byte !
        DO
          ldb  rl7,@r5
          call putc
          cpb  rl7,#CR
          IF EQ THEN EXIT FI
          inc  r5,#1
        OD
        ret
    END main
    END hello

Das Modul, seine Vereinbarungsgruppen, die Prozedur und DO/IF gehören zum Kern; die Zeilen darin sind
Z8000-Befehle mit ihren Operanden.

## 2. Anweisungen

### 2.1 Form

Im ausführbaren Teil einer Prozedur (nach ENTRY) ist eine Anweisung eine Kernanweisung (IF, DO, EXIT, REPEAT) oder
ein Befehl:

    [marke ':']* mnemonik [operand (',' operand)*]

    loop: ld   r0,@r1                ! eine Marke, ein Mnemonik, zwei Operanden !
          add  r0,#2
          djnz r3,loop

Wie überall in PLZ sind Zeilenenden Leerzeichen: Eine Zeile darf mehrere Anweisungen enthalten, eine Anweisung über
mehrere Zeilen gehen. Auch das Komma zwischen den Operanden ist ein Leerzeichen; man schreibt es für den Leser. Der
Zieloperand steht vor dem Quelloperanden.

### 2.2 Marken

Eine Marke kennzeichnet die Adresse der folgenden Anweisung: ein Bezeichner mit nachgestelltem Doppelpunkt,
`name:`; vor einer Anweisung dürfen mehrere Marken stehen, und ein DO darf eine tragen (doc/plz.de.md 8.3).

Gültigkeitsbereich: Eine Marke ist INTERNAL (im ganzen Modul bekannt), sofern nicht anders vereinbart. Eine
Markenvereinbarung mit `LABEL` gibt ihr einen anderen Gültigkeitsbereich:

    GLOBAL
      restart LABEL                  ! anderen Modulen bekannt !
    INTERNAL
    p PROCEDURE
      LOCAL
        retry LABEL                  ! nur in p bekannt !
      ENTRY
        ...

Eine Marke darf vor ihrer Definition benutzt werden, außer einer LOCAL-Marke, die erst im LOCAL-Teil vereinbart sein
muss. Marken der Form `$n` (ein Dollarzeichen und eine Dezimalzahl, `$1:`, `$20:`) sind immer lokal zu ihrer
Prozedur und brauchen keine Vereinbarung:

    $1: dec  r2,#1
        jr   nz,$1

Auch der Name einer Prozedur ist eine Marke: die Adresse der ersten Anweisung ihres ausführbaren Teils.

### 2.3 Daten im Code: BVAL, WVAL, LVAL

    BVAL konstanter_ausdruck         ein Byte
    WVAL konstanter_ausdruck         ein Wort
    LVAL konstanter_ausdruck         ein Langwort

Diese erweiterten Befehle legen einen Wert an der aktuellen Stelle zwischen die Befehle; nützlich für Tabellen im
Code oder für einen Befehl, für den der Assembler kein Mnemonik kennt. WVAL und LVAL werden auf eine gerade Adresse
ausgerichtet.

### 2.4 JPR und CALLR

Zwei Pseudobefehle wählen die kürzeste Form eines Sprungs oder Aufrufs:

    JPR [cc ','] ziel                JR, wenn das Ziel in Reichweite ist, sonst JP
    CALLR ziel                       CALR, wenn das Ziel in Reichweite ist, sonst CALL

Die Wahl fällt, wenn alle Marken der Sektion ihre Adressen haben. Ein Ziel in einer anderen Sektion oder einem anderen
Modul erhält immer die lange Form.

## 3. Operanden

### 3.1 Register

| Geschrieben | Bedeutung |
|---|---|
| `R0` … `R15` | die 16-Bit-Register; R15 ist der Stackpointer (im segmentierten Betrieb RR14) |
| `RH0` … `RH7`, `RL0` … `RL7` | das höherwertige und das niederwertige Byte von R0 … R7 |
| `RR0`, `RR2`, … `RR14` | 32-Bit-Registerpaare (RR0 = R0:R1) |
| `RQ0`, `RQ4`, `RQ8`, `RQ12` | 64-Bit-Registerquadrupel (für MULTL und DIVL) |
| `FLAGS`, `FCW`, `REFRESH`, `PSAP`, `PSAPSEG`, `PSAPOFF`, `NSP`, `NSPSEG`, `NSPOFF` | Steuerregister (LDCTL) |

Die Bytebefehle (Endung B) nehmen Byteregister, die Langwortbefehle (Endung L) Registerpaare.

### 3.2 Adressierungsarten

| Adressierungsart | Geschrieben | Operand |
|---|---|---|
| unmittelbar | `#ausdruck` | der Wert selbst |
| Register | `R5`, `RL2`, `RR4` | das Register |
| indirekte Register | `@R5` (segmentiert `@RR4`) | das Speicherwort, auf das das Register zeigt |
| direkt | `ausdruck` | der Speicher auf dieser Adresse |
| Index | `ausdruck(R5)` | der Speicher auf der Adresse plus R5 |
| relativ | `ausdruck` | eine Adresse nahe beim Befehl (JR, DJNZ, CALR, LDR, LDAR) |
| Basis | `R5(#ausdruck)` (segmentiert `RR4(#…)`) | der Speicher auf R5 plus einer Konstanten |
| Basis-Index | `R5(R6)` (segmentiert `RR4(R6)`) | der Speicher auf R5 plus R6 |

R0 kann nicht das Adressregister der indirekten, der Index- oder der Basis-Adressierung sein. Welche
Adressierungsarten ein Befehl annimmt, geben die Zilog-Handbücher je Befehl an; einen Operanden, den ein Befehl nicht
annimmt, meldet der Assembler als Fehler.

Eine Variable als Operand ist ihre *Adresse* (direkte Adressierung): `ld r0,count` lädt das Wort, das in count steht.
Mit `#` ist es die Adresse als Wert: `ld r0,#count` lädt die Adresse selbst. Komponenten werden zur Übersetzungszeit
ausgewählt: `table[3]`, `rec.field`, `grid[1 2]` (doc/plz.de.md 6.4); die Adresse eines Elements, das erst zur
Laufzeit feststeht, erreicht man über die Index- oder Basis-Adressierung, `table(r3)`.

`$` ist der Befehlszähler, die Adresse des ersten Bytes des aktuellen Befehls: `jr $` springt auf sich selbst.

### 3.3 Bedingungscodes

JP, JR, RET, TCC und das IF des Kerns nehmen einen Bedingungscode (CALL nimmt keinen):

| Code | Wahr bei | | Code | Wahr bei |
|---|---|---|---|---|
| `Z` `EQ` | null, gleich | | `NZ` `NE` | nicht null, ungleich |
| `C` `ULT` | Übertrag, vorzeichenlos kleiner | | `NC` `UGE` | kein Übertrag, vorzeichenlos größer oder gleich |
| `PL` | plus (Vorzeichen gelöscht) | | `MI` | minus (Vorzeichen gesetzt) |
| `OV` `PE` | Überlauf, Parität gerade | | `NOV` `PO` | kein Überlauf, Parität ungerade |
| `LT` | kleiner (mit Vorzeichen) | | `GE` | größer oder gleich (mit Vorzeichen) |
| `LE` | kleiner oder gleich (mit Vorzeichen) | | `GT` | größer (mit Vorzeichen) |
| `ULE` | vorzeichenlos kleiner oder gleich | | `UGT` | vorzeichenlos größer |
| `NT` | immer (kein Test; dasselbe wie keine Bedingung) | | | |

Die Flags für SETFLG, RESFLG und COMFLG sind `C Z S P V`, die Interruptbits für EI und DI `VI NVI`. Alle diese Namen
sind reserviert, groß und klein geschrieben: Eine Variable kann nicht `c`, `p` oder `z` heißen.

### 3.4 Segmentierte Adressen

Im segmentierten Betrieb (`$SEGMENTED`, 5.6) hat eine Adresse eine 7-Bit-Segmentnummer und einen 16-Bit-Offset. Der
Assembler schreibt eine direkte Adresse in der langen Form, zwei Wörter `8s00 offset` (s das Segment), oder, bei
einem Offset unter 256, in der kurzen Form eines Wortes `ss oo`, wenn der Operand zwischen senkrechten Strichen steht:

    ld   r5,var                      ! lange Form: zwei Wörter !
    ld   r5,|var|                    ! kurze Form: ein Wort !
    ldl  rr2,#var                    ! die segmentierte Adresse als Langwort !
    ld   r2,#SEG var                 ! nur das Segmentwort: %8s00 !
    ld   r3,#OFFSET var              ! nur der Offset !
    ldl  rr4,#<<3>>%1234             ! Segment 3, Offset %1234 ausgeschrieben !

`SEG` und `OFFSET` gelten für einen ganzen Adressausdruck; ihnen darf kein Operator folgen (`SEG (p+4)` ist richtig,
`(SEG p)+4` nicht). Die Segmente teilt der Linker den Sektionen zu.

## 4. Ausdrücke zur Übersetzungszeit

### 4.1 Werte und Operatoren

Jeder Ausdruck, den der Assembler berechnet (Konstanten, unmittelbare Werte, Adressen mit Abstand, Arraygrößen), ist
ein 32-Bit-Wert, vorzeichenlos modulo 2^32 berechnet; der Befehl nimmt davon die unteren 4, 8, 16 oder 32 Bit und
meldet einen Wert, der nicht passt (Fehler 120 für einen zu großen Anfangswert).

| Vorrang | Operatoren |
|---|---|
| höchster | einstellig `+ -`, `LNOT` (bitweises Komplement) |
| | `* / MOD` (vorzeichenlos), `SHL SHR` (logische Verschiebung), `LAND` (bitweises Und) |
| | `+ -`, `LOR` (bitweises Oder), `LXOR` (bitweises exklusives Oder) |
| niedrigster | Vergleiche `= <> < <= > >=` (vorzeichenlos) |

Operatoren gleichen Vorrangs werden von links nach rechts ausgewertet; runde Klammern fassen zusammen. `SIZEOF`
liefert die Größe eines Typs oder einer Variablen (doc/plz.de.md 6.5).

    LIMIT := 4 * REC_LEN + 2
    MASK  := LNOT %0F LAND %FF        ! %F0 !
    HIGH  := VALUE SHR 8
    ld    r0,#(BUF_END - BUF_START) / 2

Anmerkungen zu den Operatoren, gemessen mit plzasmz8000:

- `/` und `MOD` durch 0 ergeben den linken Operanden bzw. 0.
- Ein negativer Schiebezähler schiebt in die andere Richtung (`16 SHR -1` ist 32); ein Zähler von 32 oder mehr ergibt
  0 (plzasm 1.6 selbst behandelt Zähler von 0 und von 32 oder mehr falsch; z8000/plzasm/README.md führt auf, was
  plzasmz8000 behebt).
- Ein Vergleich ergibt 0, wenn er falsch ist. Wahr ist −1 (alle Bits gesetzt) in dem, was beim Lesen der Quelle
  berechnet wird (CONSTANT-Definitionen, Arraygrößen), aber `%00FF00FF` in einem Anfangswert oder Operanden
  (`x LONG := (2 < 5)` speichert `00FF 00FF`).
- Die Schlüsselwörter AND, OR, XOR und NOT von PLZ/SYS sind hier Befehlsmnemoniks, keine Operatoren (`3 AND 1` ist ein
  Fehler).

### 4.2 Absolute, verschiebliche und externe Ausdrücke

Ein Ausdruck hat eine *Art*, die angibt, wie der Linker ihn vervollständigen muss:

- **absolut**: Konstanten und absolute Marken, beliebig verknüpft; auch die Differenz zweier Marken einer Sektion.
- **verschieblich**: eine Marke einer verschieblichen Sektion plus oder minus einem absoluten Wert (`loop+2`,
  `table+2*4`).
- **extern**: ein EXTERNAL-Name plus oder minus einem absoluten Wert (`count+2`).

Alles andere (zwei Marken addiert, eine Marke multipliziert, ein externer Name mit einer Marke verknüpft) ist ein
Fehler, weil der Linker es nicht mit einer einzigen Addition vervollständigen könnte.

    jp   z,loop+6                    ! verschieblich: richtig !
    ld   r5,#(end_tab - tab)         ! absolut: richtig !
    ld   r5,#tab * 2                 ! verschieblicher Wert multipliziert: Fehler !

Ein Anfangswert darf eine Adresse sein: `ptr WORD := buffer` speichert die Adresse von buffer (die Form `:= #buffer`
des Handbuchs ist in plzasm 1.6 Fehler 112).

## 5. Sektionen, Adresszähler und Assemblersteueranweisungen

### 5.1 Sektionen

Jedes Byte, das der Assembler erzeugt, gehört zu einer *Sektion*, die der Linker im Speicher anordnet. Ohne
Steueranweisungen hat ein Modul zwei: die Datensektion NAME_d für die Variablen und die Programmsektion NAME_p für die
Prozeduren (NAME der Name des Moduls; `_D` und `_P`, wenn der Name mit einem Großbuchstaben beginnt).

`$SECTION name` leitet alles Folgende in die Sektion dieses Namens, die bei ihrer ersten Verwendung entsteht; das gilt
bis zum nächsten $SECTION oder $SDEFAULT. Ob eine Sektion Code, Daten oder bss enthält, zeigt das Ende ihres Namens:

| Name endet auf | Art |
|---|---|
| `_p` oder `_P` | Code |
| `_b` oder `_B` | bss: nur Platz, keine Werte (dort geschriebene Werte entfallen) |
| alles andere | Daten |

    $SECTION vectors_p               ! Code !
    $SECTION tables                  ! Daten !
    $SECTION buffers_b               ! nicht initialisierter Platz !
    $SDEFAULT                        ! zurück zu NAME_d und NAME_p !

Ein Modul hat höchstens 15 Sektionen (Fehler 186 bei mehr). Ein relativer Sprung (JR, DJNZ, CALR) muss in seiner
Sektion bleiben.

### 5.2 Der Adresszähler: $ABS und $REL

Jede Sektion hat einen Adresszähler: die Adresse, auf die das nächste Byte kommt. Er zählt normalerweise ab 0 des
Teils der Sektion in diesem Modul (*verschieblich*: Der Linker addiert, wohin die Sektion schließlich kommt).

    $ABS [adresse]                   absolut: die folgenden Bytes kommen auf diese Adresse
    $REL [offset]                    wieder verschieblich, auf dem angegebenen Offset oder wo er stand

$ABS und $REL gelten für die aktuelle Sektion; auf Modulebene mit den Standardsektionen ist das die Datensektion, im
ausführbaren Teil einer Prozedur der Code. Unter $ABS gesetzte Marken sind absolut.

    vectors PROCEDURE
    ENTRY
      $ABS %0000
      WVAL 0  WVAL %4000  WVAL start
      $REL
    END vectors

Nur das Zilog-Objektformat (`plzasmz8000 -z`) kann Bytes auf absoluten Adressen aufnehmen; plzld legt sie ab
(ld/README.md), nicht aber die eines segmentierten Moduls (der Satz enthält kein Segment). Mit dem s.out-Format ist eine Anweisung, die unter $ABS Bytes erzeugt, Fehler 8, und ihre Bytes
werden trotzdem auf diesem Offset der Sektion geschrieben, über das, was dort steht (gemessen: `$ABS %0000` mit
WVALs in einer Prozedur überschreibt die ersten Wörter des Codes des Moduls).

### 5.3 $EVEN

`$EVEN` setzt den Adresszähler auf die nächste gerade Adresse. Wörter, Langwörter und Strukturen werden ohnehin
ausgerichtet (doc/plz.de.md 6.1); $EVEN ist für ein Byte oder eine Marke, die gerade sein müssen.

### 5.4 $CODE und $DATA

- `$CODE … $DATA` auf Modulebene: Die Anweisungen dazwischen sind Code außerhalb jeder Prozedur (Marken und
  Befehle), abgelegt in der aktuellen Sektion; mit den Standardsektionen ist das die Datensektion (gemessen), daher
  bringt ein vorangestelltes `$SECTION name_p` den Code zum Code:

      $CODE
      reset: ld r15,#stack_top
             jp main
      $DATA

- `$DATA … $CODE` im ausführbaren Teil einer Prozedur: plzasm 1.6 nimmt dort Anweisungen an (BVAL, WVAL, Befehle) und
  legt sie an dieser Stelle in den Code, wie ohne die Steueranweisungen; Vereinbarungen sind Fehler 62 (gemessen).

### 5.5 Bedingte Übersetzung

    $IF bedingung $THEN
      ...
    [$ELSE
      ...]
    $FI

Die Zeilen dazwischen werden nur übersetzt, wenn die Bedingung erfüllt ist; $IF-Blöcke lassen sich schachteln, und
$THEN darf fehlen. Die Bedingung ist eine von:

- der Name einer Konstanten: wahr, wenn ihr Wert nicht 0 ist;
- ein anderer Name: wahr, wenn er definiert ist;
- `$SEGMENTED` oder `$NONSEGMENTED`: die Betriebsart des Moduls.

      CONSTANT
        DEBUG := 1
      $IF DEBUG $THEN
        call trace
      $FI

### 5.6 $SEGMENTED und $NONSEGMENTED

`$SEGMENTED` übersetzt das Modul für den segmentierten U8001/Z8001 (Adressen mit Segmentnummern, Registerpaare als
Adressregister, 3.4); `$NONSEGMENTED` (die Voreinstellung) für den nichtsegmentierten U8002/Z8002 oder den
nichtsegmentierten Betrieb des Z8001. Die Steueranweisung muss vor dem ersten Code stehen (danach Fehler 184).

### 5.7 Das Listing

Diese Steueranweisungen ändern nur das Listing (`-l`):

| Steueranweisung | Wirkung |
|---|---|
| `$LISTOFF` | Listing anhalten; sie lassen sich schachteln, jedes `$LISTON` hebt eines auf |
| `$LISTON` | wieder listen |
| `$PAGE` | neue Seite beginnen |
| `$LISTON $TTY` / `$LISTOFF $TTY` | ein schmales Listing für ein Terminal (ohne Zeilennummern, zwei Bytes je Zeile) / das normale |
| `$LISTOFF $BEX` / `$LISTON $BEX` | nur die erste Bytezeile jeder Anweisung / alle |

### 5.8 Stellung der Steueranweisungen

Eine Assemblersteueranweisung beginnt eine Zeile (sonst Fehler 185). Steueranweisungen sind reservierte Wörter mit dem
Dollarzeichen, groß oder klein geschrieben.

## 6. Der Kern in PLZ/ASM

Der Kern (doc/plz.de.md) nimmt in PLZ/ASM diese Formen an:

- **Konstanten** haben 32 Bit und kein Vorzeichen; eine Konstante darf ein Schlüsselwort umbenennen (`ACC := R5`).
- **Typen** geben nur Größen an; BYTE und SHORT_INTEGER, WORD und INTEGER, LONG und LONG_INTEGER sind austauschbar.
  Es gibt keine Zeigertypen; Adressen sind WORDs (im segmentierten Betrieb LONGs), und `#name` ist die Adresse eines
  Namens.
- **Variablen** aller Klassen sind statisch, auch LOCAL-Variablen (ihr Name ist lokal, ihr Speicher liegt in der
  Datensektion); LOCAL-Variablen dürfen Anfangswerte haben. Die Komponentennamen von Records teilen sich das Modul.
- **Anfangswerte** kennen keine Wiederholung `...` und keine Liste von Konstruktoren für mehrere strukturierte
  Variablen (Fehler 42 in plzasm 1.6, obwohl das Handbuch beides hat).
- **Prozeduren** haben keine Parameter oder Ergebnisse. Der Name markiert den ersten Befehl; eine Prozedur wird mit
  CALL (oder CALR, CALLR) aufgerufen und kehrt mit RET zurück, das geschrieben werden muss: Ohne es läuft die
  Ausführung in das weiter, was nach END folgt. Parameter übergibt das Programm in Registern oder im Speicher, wie es
  will.
- **IF** prüft einen Bedingungscode (3.3); daraus wird ein Sprung mit der entgegengesetzten Bedingung und ein Sprung
  über den ELSE-Zweig.
- **IF … CASE**: Der Selektor ist ein Register (Byte, Wort oder Langwort), jeder Wert ein Quelloperand von CP, CPB oder
  CPL; der Assembler erzeugt je Wert einen Vergleich und einen Sprung. Ein Wert ohne `#` ist eine Speicheradresse
  (`CASE 1` vergleicht mit dem Wort auf Adresse 1).
- **DO, EXIT, REPEAT** werden zu Sprüngen, JR, wo die Entfernung es erlaubt, sonst JP.

## 7. Die Befehle des U8000/Z8000

Die Endung `B` ist die Byteform, `L` die Langwortform, keine Endung die Wortform. Operanden: `dst` Ziel, `src`
Quelle, `r` ein Zählregister, `cc` ein Bedingungscode. Mit † gekennzeichnete Befehle sind privilegiert (nur im
Systembetrieb).

### 7.1 Laden und Austauschen

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| CLR CLRB CLRL | dst | Das Ziel auf null setzen. |
| EX EXB | dst,src | Die Inhalte der beiden Operanden austauschen. |
| LD LDB LDL | dst,src | Die Quelle in das Ziel kopieren. |
| LDA | dst,src | Die Adresse des Quelloperanden in ein Register laden. |
| LDAR | dst,src | Die Adresse einer Stelle relativ zum Befehlszähler laden. |
| LDK | dst,src | Eine Konstante von 0 bis 15 in ein Wortregister laden. |
| LDM | dst,src,num | num Wörter zwischen aufeinanderfolgenden Registern und dem Speicher kopieren. |
| LDR LDRB LDRL | dst,src | Eine relativ zum Befehlszähler adressierte Stelle laden oder speichern. |
| POP POPL | dst,src | Ein Wort (Langwort) vom durch src adressierten Stack nach dst holen. |
| PUSH PUSHL | dst,src | Ein Wort (Langwort) auf den durch dst adressierten Stack legen. |

### 7.2 Arithmetik

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| ADC ADCB | dst,src | Quelle und Übertragsflag zum Ziel addieren. |
| ADD ADDB ADDL | dst,src | Die Quelle zum Ziel addieren. |
| CP CPB CPL | dst,src | Vergleichen: die Quelle vom Ziel subtrahieren, nur für die Flags. |
| DAB | dst | Ein Byte nach einer Addition oder Subtraktion auf zwei BCD-Ziffern korrigieren. |
| DEC DECB | dst,src | Eine Konstante von 1 bis 16 vom Ziel subtrahieren. |
| DIV DIVL | dst,src | Ein Langwort- (Quadrupel-)Register durch die Quelle teilen: Quotient und Rest. |
| EXTS EXTSB EXTSL | dst | Das Vorzeichen der unteren Hälfte eines Registers in die obere übertragen. |
| INC INCB | dst,src | Eine Konstante von 1 bis 16 zum Ziel addieren. |
| MULT MULTL | dst,src | Multiplizieren, mit einem Langwort- (Quadrupel-)Ergebnis im Register. |
| NEG NEGB | dst | Das Ziel negieren (Zweierkomplement). |
| SBC SBCB | dst,src | Quelle und Übertragsflag vom Ziel subtrahieren. |
| SUB SUBB SUBL | dst,src | Die Quelle vom Ziel subtrahieren. |

### 7.3 Logik

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| AND ANDB | dst,src | Bitweises Und von Quelle und Ziel. |
| COM COMB | dst | Jedes Bit des Ziels komplementieren. |
| OR ORB | dst,src | Bitweises Oder von Quelle und Ziel. |
| TCC TCCB | cc,dst | Bit 0 des Ziels setzen, wenn die Bedingung erfüllt ist. |
| TEST TESTB TESTL | dst | Die Flags nach dem Wert des Ziels setzen (Oder mit null). |
| XOR XORB | dst,src | Bitweises exklusives Oder von Quelle und Ziel. |

### 7.4 Programmsteuerung

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| CALL | dst | Die Rückkehradresse auf den Stack legen und zum Ziel springen. |
| CALR | dst | Eine Prozedur auf einer relativen Adresse aufrufen (±4 KiB). |
| DJNZ DBJNZ | r,dst | Ein Wort- (Byte-)Register verringern und zurückspringen, solange es nicht null ist. |
| IRET † | | Rückkehr aus einem Interrupt oder Trap: Status und Befehlszähler wiederherstellen. |
| JP | [cc,]dst | Zum Ziel springen (wenn die Bedingung erfüllt ist). |
| JR | [cc,]dst | Zu einer relativen Adresse springen (−256 … +254 Byte), wenn die Bedingung erfüllt ist. |
| RET | [cc] | Aus einer Prozedur zurückkehren (wenn die Bedingung erfüllt ist). |
| SC | src | Systemaufruf: ein Trap mit der Nummer src (0 … 255). |

### 7.5 Bitmanipulation

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| BIT BITB | dst,src | Ein Bit des Ziels prüfen: Z gesetzt, wenn es 0 ist. |
| RES RESB | dst,src | Ein Bit des Ziels löschen. |
| SET SETB | dst,src | Ein Bit des Ziels setzen. |
| TSET TSETB | dst | Das höchste Bit prüfen (nach S) und alle Bits setzen: ein Semaphor. |

### 7.6 Rotieren und Schieben

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| RL RLB | dst,src | Um 1 oder 2 Bit nach links rotieren. |
| RLC RLCB | dst,src | Um 1 oder 2 Bit durch den Übertrag nach links rotieren. |
| RLDB | dst,src | Eine BCD-Ziffer zwischen zwei Bytes nach links rotieren. |
| RR RRB | dst,src | Um 1 oder 2 Bit nach rechts rotieren. |
| RRC RRCB | dst,src | Um 1 oder 2 Bit durch den Übertrag nach rechts rotieren. |
| RRDB | dst,src | Eine BCD-Ziffer zwischen zwei Bytes nach rechts rotieren. |
| SDA SDAB SDAL | dst,src | Arithmetisch um den Zähler in einem Register schieben (positiv links, negativ rechts). |
| SDL SDLB SDLL | dst,src | Logisch um den Zähler in einem Register schieben. |
| SLA SLAB SLAL | dst,src | Arithmetisch um einen konstanten Zähler nach links schieben. |
| SLL SLLB SLLL | dst,src | Logisch um einen konstanten Zähler nach links schieben. |
| SRA SRAB SRAL | dst,src | Arithmetisch (mit Erhalt des Vorzeichens) um einen konstanten Zähler nach rechts schieben. |
| SRL SRLB SRLL | dst,src | Logisch um einen konstanten Zähler nach rechts schieben. |

### 7.7 Blocktransfer und Zeichenketten

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| CPD CPDB | dst,src,r,cc | Ein Register mit dem Speicher vergleichen, die Adresse verringern, r herunterzählen. |
| CPDR CPDRB | dst,src,r,cc | CPD wiederholen, bis die Bedingung erfüllt oder r null ist. |
| CPI CPIB | dst,src,r,cc | Ein Register mit dem Speicher vergleichen, die Adresse erhöhen, r herunterzählen. |
| CPIR CPIRB | dst,src,r,cc | CPI wiederholen, bis die Bedingung erfüllt oder r null ist (eine Suche). |
| CPSD CPSDB | dst,src,r,cc | Zwei Zeichenketten im Speicher vergleichen, beide Adressen verringern. |
| CPSDR CPSDRB | dst,src,r,cc | CPSD wiederholen, bis die Bedingung erfüllt oder r null ist. |
| CPSI CPSIB | dst,src,r,cc | Zwei Zeichenketten im Speicher vergleichen, beide Adressen erhöhen. |
| CPSIR CPSIRB | dst,src,r,cc | CPSI wiederholen, bis die Bedingung erfüllt oder r null ist. |
| LDD LDDB | dst,src,r | Ein Element kopieren, beide Adressen verringern, r herunterzählen. |
| LDDR LDDRB | dst,src,r | Einen Block abwärts kopieren (r Elemente). |
| LDI LDIB | dst,src,r | Ein Element kopieren, beide Adressen erhöhen, r herunterzählen. |
| LDIR LDIRB | dst,src,r | Einen Block aufwärts kopieren (r Elemente). |
| TRDB | dst,src,r | Ein Byte über eine Tabelle übersetzen, die Adresse verringern. |
| TRDRB | dst,src,r | Einen Byteblock über eine Tabelle übersetzen, abwärts. |
| TRIB | dst,src,r | Ein Byte über eine Tabelle übersetzen, die Adresse erhöhen. |
| TRIRB | dst,src,r | Einen Byteblock über eine Tabelle übersetzen, aufwärts. |
| TRTDB | src1,src2,r | Ein Byte in einer Tabelle nachschlagen (nach RH1), die Adresse verringern. |
| TRTDRB | src1,src2,r | TRTDB wiederholen, bis ein Tabelleneintrag nicht null oder r null ist. |
| TRTIB | src1,src2,r | Ein Byte in einer Tabelle nachschlagen (nach RH1), die Adresse erhöhen. |
| TRTIRB | src1,src2,r | TRTIB wiederholen, bis ein Tabelleneintrag nicht null oder r null ist. |

### 7.8 Ein- und Ausgabe (alle privilegiert)

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| IN INB † | dst,src | Ein Wort (Byte) von einem E/A-Port lesen. |
| IND INDB † | dst,src,r | Von einem Port in den Speicher lesen, die Adresse verringern. |
| INDR INDRB † | dst,src,r | Einen Block von einem Port in den Speicher lesen, abwärts. |
| INI INIB † | dst,src,r | Von einem Port in den Speicher lesen, die Adresse erhöhen. |
| INIR INIRB † | dst,src,r | Einen Block von einem Port in den Speicher lesen, aufwärts. |
| OUT OUTB † | dst,src | Ein Wort (Byte) an einen E/A-Port schreiben. |
| OUTD OUTDB † | dst,src,r | Aus dem Speicher an einen Port schreiben, die Adresse verringern. |
| OTDR OTDRB † | dst,src,r | Einen Block aus dem Speicher an einen Port schreiben, abwärts. |
| OUTI OUTIB † | dst,src,r | Aus dem Speicher an einen Port schreiben, die Adresse erhöhen. |
| OTIR OTIRB † | dst,src,r | Einen Block aus dem Speicher an einen Port schreiben, aufwärts. |
| SIN SINB † | dst,src | Von einem Spezial-E/A-Port lesen (wie IN). |
| SIND SINDB, SINDR SINDRB, SINI SINIB, SINIR SINIRB † | dst,src,r | Die Blockformen von IND … INIR für Spezial-E/A-Ports. |
| SOUT SOUTB † | dst,src | An einen Spezial-E/A-Port schreiben (wie OUT). |
| SOUTD SOUTDB, SOTDR SOTDRB, SOUTI SOUTIB, SOTIR SOTIRB † | dst,src,r | Die Blockformen von OUTD … OTIR für Spezial-E/A-Ports. |

### 7.9 CPU-Steuerung

| Mnemonik | Operanden | Wirkung |
|---|---|---|
| COMFLG | flags | Die genannten Flags komplementieren (C Z S P V). |
| DI † | int | Die vektorisierten (VI) und/oder nichtvektorisierten (NVI) Interrupts sperren. |
| EI † | int | Die vektorisierten und/oder nichtvektorisierten Interrupts freigeben. |
| HALT † | | Anhalten bis zu einem Interrupt oder Reset. |
| LDCTL LDCTLB † | dst,src | Aus einem oder in ein Steuerregister laden (FLAGS mit LDCTLB). |
| LDPS † | src | Den Programmstatus (FCW und PC) aus dem Speicher laden. |
| MBIT † | | Die Multi-Mikro-Eingangsleitung prüfen (nach S). |
| MREQ † | dst | Den Multi-Mikro-Bus anfordern; das Ergebnis in Z und S. |
| MRES † | | Die Multi-Mikro-Ausgangsleitung zurücksetzen. |
| MSET † | | Die Multi-Mikro-Ausgangsleitung setzen. |
| NOP | | Nichts tun. |
| RESFLG | flags | Die genannten Flags löschen. |
| SETFLG | flags | Die genannten Flags setzen. |

### 7.10 Die Gleitkommaeinheit (EPU, Option -f)

Mit `-f` nimmt der Assembler die Befehle der Gleitkommaeinheit Z8070 an, einer *Erweiterungsprozessoreinheit* (EPU)
des Z8000. Hat das System keinen Z8070, führt die CPU bei diesen Befehlen einen Trap aus, und Software führt sie aus;
unter WEGA tut das der Gleitkomma-Emulator des Kerns. Quelle dieses Abschnitts ist Zilogs Beschreibung des Z8070 und
seines Software-Emulationspakets (*1983/84 Components Data Book*, S. 665 und 831–837); die Operandenformen sind die,
die plzasmz8000 annimmt.

Die Einheit hat acht 80-Bit-Register `F0` … `F7`, die Zahlen im erweiterten (80-Bit-)Format halten, in dem sie
rechnet. Ein Befehl `Fxxx` nimmt eine erweiterte Quelle, `FxxxS` eine einfach (32 Bit) und `FxxxD` eine doppelt
(64 Bit) genaue; die Quelle darf ein F-Register, ein CPU-Register (`Rn`, `RRn`, `RQn`) oder Speicher sein (`@Rn`,
segmentiert `@RRn`), das Ziel ist ein F-Register, sofern die Tabelle nichts anderes sagt.

| Mnemoniks | Operanden | Wirkung |
|---|---|---|
| FADD FADDS FADDD | dst,src | dst := dst + src. |
| FSUB FSUBS FSUBD | dst,src | dst := dst − src. |
| FMUL FMULS FMULD | dst,src | dst := dst × src. |
| FDIV FDIVS FDIVD | dst,src | dst := dst / src. |
| FSQR FSQRS FSQRD | dst,src | dst := die Quadratwurzel von src. |
| FREMSTEP | dst,src | Ein Schritt des Rests dst REM src (beide F); ein Flag im FCW der CPU zeigt, ob weitere Schritte nötig sind. |
| FABS FABSS FABSD | dst,src | dst := der Betrag von src. |
| FNEG FNEGS FNEGD | dst,src | dst := −src. |
| FINT FINTS FINTD | dst,src | dst := src, auf eine ganze Zahl gerundet, als Gleitkommazahl. |
| FCLR | dst | dst := +0. |
| FLD FLDS FLDD | dst,src | Ein F-Register laden oder in ein CPU-Register bzw. den Speicher schreiben (mit Wandlung in einfache oder doppelte Genauigkeit). |
| FLDBCD | dst,src | Eine Dezimalzahl (80-Bit-BCD) laden und in Gleitkomma wandeln, oder ein F-Register als BCD schreiben. |
| FLDIL FLDIQ | dst,src | Eine binäre ganze Zahl (Langwort, Quadwort) laden und in Gleitkomma wandeln, oder ein F-Register als solche Zahl schreiben (gerundet nach dem Rundungsmodus). |
| FLDTL FLDTQ | dst,src | Ein F-Register als ganze Zahl (Langwort, Quadwort) schreiben, abgeschnitten. |
| FLDM | dst,src,n | n F-Register laden oder schreiben. |
| FCP FCPS FCPD | dst,src | dst mit src vergleichen; die Vergleichsflags der Einheit setzen. |
| FCPX FCPXS FCPXD | dst,src | Wie FCP, und die Ausnahme „ungültig“ auslösen, wenn die Operanden ungeordnet sind (ein NaN). |
| FCPF | dst,src | Zwei F-Register vergleichen und das Ergebnis in die Flags des FCW der CPU bringen. |
| FCPFX | dst,src | Wie FCPF, mit Ausnahme „ungültig“ bei ungeordneten Operanden. |
| FCPZ | dst | Ein F-Register mit 0 vergleichen und das Ergebnis in die Flags der CPU bringen. |
| FCPZX | dst | Wie FCPZ, mit Ausnahme „ungültig“ bei ungeordneten Operanden. |
| FLDCTL | dst,src | Ein Steuer- oder Statusregister der Einheit aus einem CPU-Register oder dem Speicher laden oder es schreiben. |
| FLDCTLB | dst | Die Vergleichsflags in die Flags des FCW der CPU laden. |
| FSETFLG FRESFLG | flags | Die genannten Ausnahmeflags setzen (löschen). |
| FSETTRAP FRESTRAP | traps | Die Traps der genannten Ausnahmen freigeben (sperren). |
| FSETMODE | modi | Die Rechenmodi setzen. |
| FNORM FNORMS FNORMD | dst,src | src normalisiert nach dst (aus dem Namen gelesen; nicht in Zilogs Tabellen). |
| FEXM | dst | Ein F-Register untersuchen (aus dem Namen gelesen; nicht in Zilogs Tabellen). |

Weitere Namen, die der Assembler für diese Befehle kennt:

- Steuer- und Statusregister (FLDCTL): `FFLAGS` (die Flags), `USER` (das Anwendersteuerregister: Modi und
  Trapfreigaben), `PC1` (die Adresse des Befehls, der den Trap auslöste), `FOP1`, `FOP2` (die Operandenregister des
  Emulators); der Assembler kennt außerdem `PC2`, `SCON` und die Registerpaare `FF0`, `FF2`, `FF4`, `FF6`, die das
  Datenbuch nicht beschreibt;
- Ausnahmen (FSETFLG, FSETTRAP, …): `INV` ungültig, `FOV` Überlauf, `UN` Unterlauf, `DZ` Division durch null, `INX`
  ungenaues Ergebnis, `DE` denormalisierter Operand, `NAN` signalisierendes NaN, `IX` Ganzzahlüberlauf; der Assembler
  kennt außerdem `INVFLG`, `OUFLG`, `INTFLG`, `SYSFLG`, `CMPFLG`, `TRAPS`, die das Datenbuch nicht beschreibt;
- Modi (FSETMODE): Rundung `RN` (zur nächsten), `RZ` (gegen null), `RP` (gegen +unendlich), `RM` (gegen −unendlich);
  Unendlich `AFF` (affin) oder `PROJ` (projektiv); `SGL` und `DBL`, die einfache und doppelte Genauigkeit benennen;
- Bedingungscodes für das Ergebnis von FCPF, FCPZ und FLDCTLB in den Flags der CPU, verwendbar mit JP, JR, IF:

| Code | Wie | Wahr bei |
|---|---|---|
| `FEQ` | EQ | gleich |
| `FNEU` | NE | ungleich oder ungeordnet |
| `FLT` | ULT | kleiner |
| `FLE` | ULE | kleiner oder gleich |
| `FGT` | GT | größer |
| `FGE` | GE | größer oder gleich |
| `FLU` | LT | kleiner oder ungeordnet |
| `FLEU` | LE | kleiner, gleich oder ungeordnet |
| `FGU` | UGT | größer oder ungeordnet |
| `FGEU` | UGE | größer, gleich oder ungeordnet |
| `FORD` | NOV | geordnet |
| `FUN` | OV | ungeordnet |

## 8. Abweichungen vom Zilog-Handbuch

Gemessen mit plzasmz8000, das bis auf die behobenen Fehler plzasm 1.6 von WEGA entspricht:

| Das Handbuch | plzasm |
|---|---|
| `...` wiederholt einen Wert in Anfangswerten | Fehler 42 |
| mehrere strukturierte Variablen mit einer Liste von Konstruktoren | Fehler 42 |
| Recordkomponenten richtet der Programmierer aus | automatisch ausgerichtet (WORD-Komponenten auf geraden Abständen) |
| eine Adresse als Anfangswert schreibt man `#name` | man schreibt `name`; `#name` ist Fehler 112 |
| Vergleiche ergeben lauter Einsen | −1 beim Lesen der Quelle; `%00FF00FF` in Anfangswerten und Operanden |
| `$ABS` erzeugt absoluten Code | nur mit `-z`; mit s.out Fehler 8, und die Bytes kommen auf diesen Offset der Sektion |
| `$CODE` (nicht im Handbuch) | sein Code kommt in die aktuelle Sektion (standardmäßig die Datensektion) |
| — | `$EVEN`, `$CODE`/`$DATA`, `$IF`/`$ELSE`/`$FI`, `$SEGMENTED`/`$NONSEGMENTED`, `$LISTON`/`$LISTOFF`/`$PAGE`/`$TTY`/`$BEX`, `JPR`, `CALLR`, `NT`, `DJNZB`, die EPU-Befehle (nicht im Handbuch von 1979) |
