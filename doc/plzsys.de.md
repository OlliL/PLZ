# PLZ/SYS

*English version: [plzsys.md](plzsys.md)*

**Inhalt**

- [1. Ein erstes Modul](#1-ein-erstes-modul)
- [2. Typen](#2-typen)
- [3. Variablen](#3-variablen)
- [4. Ausdrücke](#4-ausdrücke)
- [5. Konstante Ausdrücke](#5-konstante-ausdrücke)
- [6. Bedingungen](#6-bedingungen)
- [7. Anweisungen](#7-anweisungen)
- [8. Prozeduren](#8-prozeduren)
- [9. Anfangswerte](#9-anfangswerte)
- [10. Zielprozessoren und Grenzen](#10-zielprozessoren-und-grenzen)
- [11. Abweichungen vom Report](#11-abweichungen-vom-report)
- [Anhang A: die Meldungen](#anhang-a-die-meldungen)
- [Anhang B: die Syntax](#anhang-b-die-syntax)

PLZ/SYS ist die höhere Programmiersprache der PLZ-Familie: Ausdrücke über typisierte Variablen, Zeiger, Arrays und
Records, Zuweisungen sowie Prozeduren mit Parametern und Ergebnissen, alles innerhalb der Struktur des PLZ-Kerns
(doc/plz.de.md). Sie steht zwischen einem Assembler und einer Sprache wie Pascal: Jede Konstruktion wird zu wenigen
Maschinenbefehlen, und nichts geschieht hinter dem Rücken des Programmierers, aber die Typen werden geprüft, und es
gibt keine Marken, zu denen man springen könnte.

Dieses Dokument beschreibt, was PLZ/SYS zum Kern hinzufügt. Die lexikalischen Regeln, das Modul und seine
Vereinbarungsklassen, Arrays, Records, Anfangswerte und die Form von IF, CASE, DO, EXIT und REPEAT stehen in
doc/plz.de.md.

Beschrieben wird die Sprache, die `plzsys` aus diesem Repository annimmt (sys; es verhält sich wie plzsys 4.2 des
WEGA-Systems). Wo es von Zilogs *Report on the Programming Language PLZ/SYS* (1978) abweicht, gilt das Programm; solche
Stellen wurden mit kleinen Testmodulen gemessen und sind in Kapitel 11 zusammengestellt. Wie der Compiler aufgerufen
wird, steht in sys/README.md, der Codegenerator ist in z8000/plzcg/README.md beschrieben.

## 1. Ein erstes Modul

    count MODULE
    CONSTANT
      CR := %0D
    EXTERNAL
      putc PROCEDURE (c BYTE)
    INTERNAL
      text ARRAY [* BYTE] := 'Zeilen: %R'

    INTERNAL
    puttext PROCEDURE (p ^BYTE)
      ENTRY
        DO
          putc(p^)
          IF p^ = CR THEN EXIT FI
          p := INC p
        OD
    END puttext

    GLOBAL
    lines PROCEDURE (p ^BYTE, n WORD) RETURNS (found WORD)
      LOCAL
        i WORD
      ENTRY
        puttext(#text[0])
        found := 0
        i := 0
        DO
          IF i = n THEN EXIT FI
          IF p^ = CR THEN found += 1 FI
          p := INC p
          i += 1
        OD
    END lines
    END count

`#text[0]` ist die Adresse des ersten Zeichens, `p^` das, worauf p zeigt, `INC p` die Adresse des nächsten Elements.
`found` ist das Ergebnis: Der Wert, den es am END der Prozedur hat, wird zurückgegeben.

Ein Name muss vereinbart sein, bevor er benutzt wird; der Compiler liest das Modul nur einmal. Eine Prozedur kann
daher sich selbst aufrufen und die Prozeduren, die über ihr stehen. Zwei Prozeduren, die sich gegenseitig aufrufen,
müssen in zwei Modulen stehen, jede im anderen Modul EXTERNAL vereinbart.

## 2. Typen

### 2.1 Einfache Typen

Die arithmetischen Typen sind die des Kerns: BYTE, WORD, LONG (ohne Vorzeichen), SHORT_INTEGER, INTEGER, LONG_INTEGER
(mit Vorzeichen, Zweierkomplement). Der Typ der Operanden bestimmt die Operation: `/`, MOD und die Vergleiche `<`, `>`,
`<=`, `>=` rechnen bei den ersten drei ohne, bei den anderen mit Vorzeichen.

Einen logischen Typ gibt es nicht. Das Ergebnis eines Vergleichs lässt sich nur als Bedingung eines IF verwenden
(Kapitel 6).

### 2.2 Zeiger

    zeigertyp  =>  '^' typ

Ein Wert des Typs `^T` ist die Adresse einer Variablen vom Typ T oder NIL, das auf nichts zeigt.

    TYPE
      NODE  RECORD [key WORD  next ^NODE]
      PNODE ^NODE
    INTERNAL
      first PNODE := NIL

Der Zieltyp eines Zeigers darf ein Typ sein, dessen Definition erst später kommt, auch der Record, zu dessen
Komponenten der Zeiger gehört. Das ist die einzige Ausnahme von der Regel „Vereinbarung vor Benutzung“.

Ein Zeiger belegt 2 Byte, beim segmentierten Z8000 (`-t u8000s`) 4 Byte.

### 2.3 Strukturierte Typen

Arrays und Records sind die des Kerns (doc/plz.de.md 5.2, 5.3). Die Anordnung eines Records, gemessen: Beim Z8000
beginnt eine Komponente von 16 oder 32 Bit und ein Zeiger an einem geraden Offset, ebenso eine strukturierte
Komponente, die so etwas enthält; der Record wird dann auf eine gerade Länge gebracht. Ein Record nur aus Bytes wird
nicht aufgefüllt.

| Typ | Z8002 | Z8001 |
|---|---|---|
| `RECORD [a BYTE b WORD c BYTE]` | 6 | 6 |
| `RECORD [a b BYTE]` | 2 | 2 |
| `RECORD [a BYTE]` | 1 | 1 |
| `RECORD [a BYTE l LONG p ^R]` | 8 | 10 |

Ein WORD wird mit dem höherwertigen Byte auf der niedrigeren Adresse gespeichert (Z8000). Für den Z80 (`-t u80`) wird
nichts ausgerichtet.

### 2.4 Typverträglichkeit

Zwei Typen sind *verträglich*, wenn sie dem Namen nach derselbe Typ sind. Davon hängt ab, ob ein Wert zugewiesen, als
Parameter übergeben, verglichen oder mit einem anderen verknüpft werden darf:

- BYTE und WORD sind nicht verträglich: `w := b` ist Fehler 160. Erweitert oder gekürzt wird ein Wert nur durch eine
  Typumwandlung (4.4).
- Ein definierter Typ ist ein eigener Typ: Mit `TYPE CHAR BYTE` lassen sich CHAR und BYTE nicht mischen.
- Jeder ausgeschriebene Array- oder Recordtyp ist ein neuer Typ. Zwei Variablen sind verträglich, wenn sie mit demselben
  Typnamen oder in derselben Vereinbarung (`c2 c3 ARRAY [4 BYTE]`) vereinbart sind.
- Zeiger sind verträglich, wenn sie denselben Typnamen haben oder wenn beide keinen haben (ausgeschriebenes `^T`) und
  ihre Zieltypen verträglich sind. `^CHAR` und `^BYTE` lassen sich also nicht mischen, auch nicht `^WORD` und ein Typ
  `PW ^WORD`. NIL ist mit jedem Zeiger verträglich.
- Eine Konstante ist mit jedem arithmetischen Typ verträglich.
- `#x` ist verträglich mit dem Zeiger auf den Typ von x, `#'text'` mit einem Zeiger auf jeden Typ von einem Byte.

## 3. Variablen

### 3.1 Vereinbarungsklassen

GLOBAL-, INTERNAL- und EXTERNAL-Variablen gibt es einmal, für den ganzen Lauf des Programms. LOCAL-Variablen, Parameter
und Ergebnisse liegen auf dem Stack: Sie entstehen bei jedem Aufruf neu und haben zunächst keinen definierten Wert.
LOCAL-Variablen können keinen Anfangswert bekommen.

### 3.2 Bezeichnung einer Variablen

    variable  =>  bezeichner selektor*
    selektor  =>  '[' ausdruck+ ']' | '.' bezeichner | '^'

| Geschrieben | Bedeutung |
|---|---|
| `count` | eine einfache Variable oder eine ganze Struktur |
| `table[i + 1]` | ein Element eines Arrays |
| `grid[i j]` | ein Element eines Arrays mit zwei Dimensionen: beide Indizes in einer Klammer |
| `today.month` | eine Recordkomponente |
| `p^` | das, worauf p zeigt |
| `p^.next^.key`, `p^[i]` | eine Komponente, ein Element dessen, worauf ein Zeiger zeigt |

Ein Index hat einen arithmetischen Typ von 8 oder 16 Bit (LONG ist Fehler 154). Er wird nicht gegen die Größe des
Arrays geprüft, weder vom Compiler noch zur Laufzeit. `grid[i][j]` ist nur für ein Array von Arrays richtig, `grid[i j]`
nur für ein Array mit zwei Dimensionen.

Auf das Ergebnis einer Prozedur darf `^` folgen: `find(k)^.key`, auch ohne Parameter, `head^.key`. Elemente und
Komponenten eines *strukturierten* Ergebnisses lassen sich nicht auswählen (`f(3).b` ist ein Fehler); man weist es
zuerst einer Variablen zu.

## 4. Ausdrücke

### 4.1 Operanden und Vorrang

Operanden sind Konstanten, Variablen, Aufrufe von Prozeduren mit einem Ergebnis und Ausdrücke in Klammern.

| Stufe | Operatoren | Operanden |
|---|---|---|
| 1 (bindet am stärksten) | `+ - ABS NOT INC DEC #` SIZEOF, Typumwandlungen | einer |
| 2 | `* / MOD AND` | zwei |
| 3 | `+ - OR XOR` | zwei |
| 4 | `= <> < > <= >=` | zwei, nur in Bedingungen |
| 5 | `ANDIF` | zwei, nur in Bedingungen |
| 6 (bindet am schwächsten) | `ORIF` | zwei, nur in Bedingungen |

Operatoren derselben Stufe werden von links nach rechts ausgeführt. AND bindet wie `*`, daher ist `a AND 1 + b`
dasselbe wie `(a AND 1) + b`, und `IF a AND 1 = 0` prüft das niedrigste Bit ohne Klammern.

### 4.2 Zweistellige Operatoren

Beide Operanden müssen verträgliche arithmetische Typen haben, und das Ergebnis hat diesen Typ (Fehler 150). Gerechnet
wird modulo 2⁸, 2¹⁶ oder 2³²: Ein Überlauf wird nicht gemeldet.

- `/` liefert den zur Null hin abgeschnittenen Quotienten, MOD den Rest mit dem Vorzeichen des linken Operanden:
  `-7 / 2` ist −3 und `-7 MOD 2` ist −1 für ein INTEGER.
- AND, OR und XOR arbeiten auf den Bits.

Für Zeiger gelten die arithmetischen Operatoren nicht: `p + 1` ist Fehler 150, `p += 1` Fehler 44. Dafür gibt es INC
und DEC.

### 4.3 Einstellige Operatoren

| Operator | Operand | Ergebnis |
|---|---|---|
| `+ -` | arithmetisch | der Wert, sein Zweierkomplement; der Typ bleibt, auch wenn er kein Vorzeichen hat |
| `ABS` | arithmetisch | der Absolutbetrag |
| `NOT` | arithmetisch | alle Bits invertiert |
| `INC DEC` | Zeiger | die Adresse der nächsten, der vorigen Variablen des Zieltyps: die Adresse plus, minus deren Größe |
| `#` | Variable, Zeichenfolge | die Adresse |

`INC INC p` geht zwei Elemente weiter. INC und DEC berechnen einen Wert und verändern nichts; um einen Zeiger zu
bewegen, weist man ihn zu: `p := INC p`.

`#v` ist von jeder Variablen erlaubt, auch von einem Element, einer Komponente oder einer LOCAL-Variablen (deren
Adresse gilt nur, solange die Prozedur läuft). `#'text'` legt ein namenloses Array von Bytes an und liefert die Adresse
des ersten. Die Adresse einer Prozedur gibt es nicht (Fehler 159).

Das Vorzeichen vor einem Faktor ist einer dieser Operatoren, nicht Teil einer Zahl. In einer Liste, deren Elemente
durch Leerzeichen getrennt sind, ist das wichtig: `f(a -1)` hat einen Parameter, nämlich `a - 1`. Der Compiler gibt
Warnung 0, wenn vor einem `-` oder `+` ein Leerzeichen steht und dahinter keines.

### 4.4 Typumwandlung

    typumwandlung  =>  name_eines_einfachen_typs faktor

Der Name eines einfachen Typs vor einem Operanden wandelt ihn um. Wie alle einstelligen Operatoren erfasst er nur, was
direkt folgt: `WORD y * 2` ist `(WORD y) * 2`; das Produkt zweier Bytes als WORD ist `WORD y * WORD z`.

| Von | Nach | Wie |
|---|---|---|
| BYTE, WORD | einem längeren Typ | vorn mit Nullen ergänzt |
| SHORT_INTEGER, INTEGER | einem längeren Typ | vorn mit dem Vorzeichen ergänzt |
| jedem | einem kürzeren Typ | die unteren Bits; was verloren geht, wird nicht gemeldet |
| jedem | einem Typ gleicher Länge | dieselben Bits |
| einem Zeiger, `#v` | WORD oder einem anderen Zeigertyp | dieselbe Adresse |
| WORD | einem Zeigertyp | dieselbe Adresse |

Die Umwandlung braucht einen *Namen*: Für Zeiger definiert man einen, `TYPE PB ^BYTE`, und schreibt dann
`pb := PB #rec` für eine Variable `pb PB`. Eine Zahl ist nicht von selbst ein Zeiger: `p := 5` ist Fehler 160.

### 4.5 SIZEOF

`SIZEOF` eines Typnamens oder einer Variablen (mit Selektoren) ist eine Konstante (doc/plz.de.md 6.5).

## 5. Konstante Ausdrücke

Wo eine Konstante verlangt ist (CONSTANT, die Größe eines Arrays, der Wert eines CASE, ein Anfangswert), berechnet der
Compiler den Ausdruck selbst. Er kennt Zahlen, Zeichenfolgen aus einem oder zwei Zeichen, Namen von Konstanten, SIZEOF,
Klammern und die Operatoren `+ - ABS NOT * / MOD AND OR XOR`.

- Konstanten sind 16 Bit breit. Eine Zahl über 65535 ist Fehler 240, auch für ein LONG.
- Gerechnet wird wie mit WORD, ohne Meldung bei einem Überlauf: `4/2` ist 2, aber `4/-2` ist 0, weil −2 als 65534 gilt.
- Eine Division durch null liefert den Dividenden, MOD 0 liefert 0.
- Eine Zeichenfolge aus zwei Zeichen ist ein Wort mit dem ersten Zeichen im höherwertigen Byte.

Eine Konstante in einem gewöhnlichen Ausdruck nimmt den Typ dessen an, womit sie verknüpft wird. Für BYTE und
SHORT_INTEGER wird ihr unteres Byte verwendet; nur die Werte von CASE und Anfangswerte werden auf ihren Bereich geprüft
(Fehler 120, 141).

Bei LONG und LONG_INTEGER unterscheiden sich die beiden Fälle. Ein Anfangswert oder der Wert eines CASE wird in 16 Bit
berechnet und dann erweitert, für LONG mit Nullen, für LONG_INTEGER mit dem Vorzeichen. In einer Anweisung wird jede
Konstante zuerst mit Nullen erweitert, und die Operationen laufen zur Laufzeit in 32 Bit:

| | als Anfangswert | in einer Anweisung |
|---|---|---|
| LONG := −1 | %0000FFFF | %FFFFFFFF |
| LONG_INTEGER := −1 | %FFFFFFFF | %FFFFFFFF |
| LONG := %FFFF | %0000FFFF | %0000FFFF |
| LONG_INTEGER := %FFFF | %FFFFFFFF | %0000FFFF |
| LONG := −%FFFF | %00000001 | %FFFF0001 |

Eine 32-Bit-Konstante muss man daher in einer Anweisung zusammensetzen: `l := %12 * (%FFFF + 1) + %3456`.

In einem Vergleich, dessen *erster* Operand eine Konstante ist (`0 < x`), kennt der Compiler den Typ noch nicht. Er
plant 32 Bit und berichtigt den Code, wenn er zur Variablen kommt; dabei bleiben wirkungslose Befehle zurück. Das geht
für 16 Konstanten in einem Ausdruck (Fehler 236). Besser schreibt man `x > 0`.

## 6. Bedingungen

Eine Bedingung steht zwischen IF und THEN. Sie ist ein Vergleich oder mehrere, verknüpft mit ANDIF und ORIF:

    IF p <> NIL ANDIF p^.key = k THEN ... FI
    IF (a = 1 ORIF a = 2) ANDIF b < c THEN ... FI

- ANDIF wertet seine rechte Seite nur aus, wenn die linke wahr ist, ORIF nur, wenn sie falsch ist. Im ersten Beispiel
  wird `p^` nie über NIL gelesen.
- ANDIF bindet stärker als ORIF; Klammern sind erlaubt.
- Ein Vergleich hat auf jeder Seite einen arithmetischen Ausdruck. Ein bloßer Wert ist keine Bedingung: `IF a THEN` ist
  Fehler 111, man schreibt `IF a <> 0 THEN`.
- NOT ist der Operator auf Bits, kein logischer: `NOT a = 1` bedeutet `(NOT a) = 1`, und `NOT (a = 1)` ist Fehler 151.
  Statt dessen kehrt man den Vergleich um.
- Die Operanden müssen verträglich sein (Fehler 162). Zeiger lassen sich mit allen sechs Vergleichen vergleichen, als
  Adressen ohne Vorzeichen; ganze Arrays und Records verträglicher Typen mit `=` und `<>` (nicht für den Z80).

## 7. Anweisungen

### 7.1 Zuweisung

    variable := ausdruck
    variable += ausdruck
    variable -= ausdruck

Der Ausdruck muss mit der Variablen verträglich sein (Fehler 160). `v += e` ist `v := v + e`, aber die Adresse von v
wird nur einmal berechnet; es verlangt einen arithmetischen Typ. Eine Zuweisung hat keinen Wert und kann nicht
innerhalb eines Ausdrucks stehen.

Arrays und Records werden als Ganzes zugewiesen, wenn sie verträglich sind (nicht für den Z80): `r1 := r2`, `p^ := r1`.

Die Ergebnisse einer Prozedur mit mehr als einem werden der Reihe nach einer Liste von Variablen zugewiesen:

    quotient, rest := divide(a, b)

Die Liste muss so viele Variablen haben wie die Prozedur Ergebnisse (Fehler 133, 134), mit verträglichen Typen (158).
Rechts von einer Liste darf nur ein Aufruf stehen.

### 7.2 Prozeduraufruf

Eine Prozedur ohne Ergebnis wird durch ihren Namen als Anweisung aufgerufen: `flush`, `puts(#text[0])`. Eine Prozedur
mit Ergebnis ist keine Anweisung; ihr Ergebnis muss verwendet werden (Fehler 130, 159).

### 7.3 RETURN

RETURN verlässt die Prozedur, ebenso ihr END. Die Ergebnisse sind die Werte, die ihre Variablen in diesem Augenblick
haben.

### 7.4 IF, CASE, DO

Sie sind in doc/plz.de.md, Kapitel 8, beschrieben. Für PLZ/SYS gilt:

- Der Selektor von `IF e CASE ...` ist ein beliebiger arithmetischer Ausdruck von 8, 16 oder 32 Bit. Die Werte sind
  konstante Ausdrücke; bei einem Selektor von 8 Bit müssen sie in dessen Bereich liegen (Fehler 120). Ein doppelter
  Wert wird nicht gemeldet.
- EXIT und REPEAT gehören zur innersten Schleife, auch aus einem CASE heraus. Mit `FROM marke` verlassen oder
  wiederholen sie eine äußere Schleife.
- Was auf RETURN, EXIT, REPEAT oder eine Schleife ohne EXIT folgt, wird nie erreicht: Es wird mit Warnung 8 weggelassen.

## 8. Prozeduren

    prozedurkopf  =>  [ '(' (bezeichner+ typ)* ')' ] [ RETURNS '(' (bezeichner+ typ)* ')' ]

    GLOBAL
    divide PROCEDURE (a b WORD) RETURNS (q r WORD)
      ENTRY
        q := a / b
        r := a MOD b
    END divide

- Parameter werden als Werte übergeben. In der Prozedur ist ein Parameter eine Variable, die verändert werden darf,
  ohne Wirkung nach außen. Um eine Variable des Aufrufers zu ändern, übergibt man ihre Adresse.
- Parameter und Ergebnisse dürfen strukturierte Typen haben (nicht für den Z80); sie werden kopiert. Ein Zeiger ist
  billiger.
- Ein Aufruf hat genau so viele Argumente, wie es Parameter gibt (Fehler 135, 136), getrennt durch Leerzeichen oder
  Kommas, mit verträglichen Typen (156). Gibt es keine, entfallen die Klammern.
- Prozeduren dürfen sich selbst aufrufen.

Eine EXTERNAL-Prozedur wird mit ihrem Kopf vereinbart. Die Namen der Parameter dürfen fehlen:
`read PROCEDURE (WORD ^BYTE WORD) RETURNS (WORD)`. Der Compiler kann diesen Kopf nicht mit der Prozedur im anderen Modul
vergleichen, daher zeigt sich ein Fehler erst zur Laufzeit.

Für den Z8000 gelten die Aufrufvereinbarungen von C und PLZ/ASM unter ZEUS und WEGA, so dass Prozeduren der drei
Sprachen einander aufrufen können: Die Parameter kommen in r7, r6, … r2, ein LONG in ein gerades Paar, der Rest auf den
Stack; die Ergebnisse in r2, r3, …; r8 bis r15 bleiben erhalten. Ein GLOBAL- oder EXTERNAL-Name bekommt in der
Objektdatei ein `_` vorangestellt.

## 9. Anfangswerte

Anfangswerte sind in doc/plz.de.md 6.2 und 6.3 beschrieben. PLZ/SYS fügt hinzu:

- Ein Zeiger kann mit NIL oder einer Adresse vorbelegt werden: `p ^BYTE := #buf[4]`,
  `names ARRAY [2 ^BYTE] := [#'in' #'out']`. Auf die Adresse lassen sich INC und DEC anwenden. Die Variable muss schon
  vereinbart sein.
- Der Typ muss wie bei einer Zuweisung verträglich sein (Fehler 141); eine Typumwandlung ist erlaubt.
- Der Anfangswert einer Vereinbarung fasst etwa 1000 Byte in der Form, in der ihn der Compiler speichert (Fehler 234).
  Eine längere Tabelle teilt man auf mehrere Variablen auf; sie liegen hintereinander.

## 10. Zielprozessoren und Grenzen

| Option | Ziel | Zeiger | Ausrichtung | LONG, Strukturen als Werte |
|---|---|---|---|---|
| `-t u8000ns` (Standard) | Z8002, Z8001 nicht segmentiert | 2 Byte | gerade | ja |
| `-t u8000s` | Z8001 segmentiert | 4 Byte | gerade | ja |
| `-t u80` | Z80 | 2 Byte | keine | nein |

Das Ergebnis ist *Z-Code*, der Code einer Stackmaschine, in einer Datei `.z`; ein Codegenerator macht daraus den Code
des Prozessors. Dieses Repository enthält den für den Z8000.

| Grenze | Fehler |
|---|---|
| eine Zeichenfolge oder ein Bezeichner von 255 Zeichen; 127 Zeichen eines Bezeichners zählen | 230 |
| 120 Zeichen einer Quellzeile erscheinen im Listing; längere Zeilen werden gelesen | |
| der Z-Code einer Prozedur: 1000 Byte, zusammen mit den Werten der offenen CASE-Anweisungen | 232 |
| der Z-Code der linken Seite einer Zuweisung: 99 Byte; 16 Variablen in einer Liste | 233 |
| 60 Prozeduren in einem Modul | 239 |
| Namen und Typen: 24000 Byte, 10 für jedes Objekt und die Zeichen seines Namens | 231 |
| 1024 Namen auf Modulebene | 228 |
| 16 Konstanten vor der ersten Variablen eines Vergleichs | 236 |
| 65535 Byte Daten, Code | 237, 238 |

Die letzte Zeile von `-v` sagt, wie voll die Namentabelle war.

## 11. Abweichungen vom Report

In diesen Punkten weicht der Compiler vom Report von 1978 ab:

- Neu: die Typen LONG und LONG_INTEGER, Zuweisung und Vergleich ganzer Strukturen, strukturierte Parameter und
  Ergebnisse.
- Strukturen sind über den Namen ihres Typs verträglich oder innerhalb einer Vereinbarung.
- Die Vergleiche, ANDIF und ORIF sind nur in der Bedingung eines IF erlaubt; `a := b = c` ist Fehler 90.
- Konstanten werden wie WORD berechnet.
- `IF y = 300` mit einem BYTE y wird angenommen; die Konstante wird auf ihr unteres Byte gekürzt.
- Ein doppelter CASE-Wert wird nicht gemeldet, obwohl es eine Nummer dafür gibt (98).
- Eine Prozedur mit einem Ergebnis kann nicht als Anweisung aufgerufen werden.
- Die Adresse eines ganzen Arrays, `#a`, hat den Typ „Zeiger auf das Array“. Die Adresse seines ersten Elements, die die
  meisten Prozeduren haben wollen, ist `#a[0]`.

## Anhang A: die Meldungen

Der Compiler gibt die Zeile aus, darunter ein `^` an jeder falschen Stelle und darunter die Nummern. Nummern bis 9 sind
Warnungen. Zuerst sieht man sich den ersten Fehler einer Zeile an: Der Rest einer falschen Anweisung oder Vereinbarung
wird übersprungen, und ein Fehler kann andere nach sich ziehen.

| | Warnungen |
|---|---|
| 0 | ein `-` oder `+` mit einem Leerzeichen davor und keinem dahinter gilt als zweistelliger Operator |
| 1 | ein Wort oder eine Zahl ist nicht vom Folgenden getrennt |
| 2 | ein Array ohne Elemente |
| 3 | ein Record ohne Komponenten |
| 4, 5 | der Name hinter END ist nicht der der Prozedur, des Moduls |
| 6 | eine Konstante außerhalb ihres Bereichs |
| 8 | Code, der nie erreicht wird |

| | Zeichen und Wörter |
|---|---|
| 10, 16 | eine Dezimalzahl, eine Hexadezimalzahl ist zu groß (`-t u80`; sonst 240) |
| 11 | ein falscher Operator |
| 12 | ein falsches Sonderzeichen in einer Zeichenfolge |
| 13 | eine falsche Hexadezimalziffer |
| 14 | eine leere Zeichenfolge |
| 15 | ein ungültiges Zeichen |

| | Schleifen und IF |
|---|---|
| 20, 21 | ein OD ohne DO; OD erwartet |
| 22, 23, 24 | REPEAT, EXIT außerhalb einer Schleife; eine falsche Marke hinter FROM |
| 30, 31 | ein FI ohne IF; FI erwartet |
| 32 | THEN oder CASE erwartet |
| 33 | eine falsche Auswahlanweisung |

| | Etwas fehlt |
|---|---|
| 40, 41 | `)`, `(` erwartet |
| 42, 43 | `]`, `[` erwartet |
| 44, 45 | `:=`, `^` erwartet |
| 50, 51 | ein nicht vereinbarter Name, eine nicht vereinbarte Prozedur |

| | Vereinbarungen |
|---|---|
| 60 | ein Typ erwartet |
| 61, 62 | ein falsches Modul, eine falsche Vereinbarungsklasse |
| 63, 64 | `ARRAY [* ...]`, wo es nicht erlaubt ist, ohne Anfangswert |
| 65 | eine falsche Größe eines Arrays |
| 66, 67 | ein falscher Typ einer Recordkomponente, ein falscher Record |
| 68 | ein falscher Typ hinter `^` |
| 70, 71 | eine falsche Prozedur; ENTRY erwartet |
| 72 | der Name der Prozedur hinter END erwartet |
| 73, 74 | der Name eines Parameters erwartet; sein Typ ist falsch |
| 80, 82 | ein falscher Anfangswert, eine falsche Liste |
| 81 | mehr Anfangswerte als Variablen |
| 83 | eine leere Zeichenfolge für `ARRAY [* ...]` |
| 84 | diese Variable kann keinen Anfangswert haben |
| 97, 99 | eine Recordkomponente, ein Name ist doppelt vereinbart |

| | Anweisungen und Variablen |
|---|---|
| 90 | eine falsche Anweisung |
| 100 | keine Variable |
| 101 | ein falscher Operand von `#` oder SIZEOF |
| 102 | keine Komponente dieses Records |
| 103, 104, 105 | `[` hinter etwas, das kein Array ist, `.` hinter keinem Record, `^` hinter keinem Zeiger |

| | Ausdrücke |
|---|---|
| 110, 111 | ein falscher arithmetischer Ausdruck, eine falsche Bedingung |
| 112 | kein konstanter Ausdruck |
| 113 | ein falscher Auswahlausdruck |
| 114, 115 | ein falscher Index, eine falsche rechte Seite einer Zuweisung |
| 120, 121 | eine Konstante, die für 8 Bit, für 16 Bit zu groß ist |
| 122 | ein konstanter Index außerhalb der Grenzen |

| | Aufrufe |
|---|---|
| 130 | genau ein Ergebnis erwartet |
| 131, 132 | ein falscher Aufruf; eine Prozedur mit mehreren Ergebnissen erwartet |
| 133, 134 | zu wenige, zu viele Variablen für die Ergebnisse |
| 135, 136 | zu wenige, zu viele Argumente |

| | Typen, die nicht passen |
|---|---|
| 140 | eine Zeichenfolge für ein Array, dessen Elemente nicht 8 Bit breit sind |
| 141 | Anfangswert |
| 150 | Operanden eines arithmetischen Operators |
| 151, 152 | Operand eines einstelligen, eines zweistelligen Operators |
| 153 | dieser Typ kann nicht zugewiesen werden |
| 154 | Index |
| 156, 157 | Argument; ein falsches Argument |
| 158, 159 | Ergebnis; ein Name, der kein Wert ist |
| 160 | Zuweisung |
| 161, 162 | Operand eines Vergleichs; die beiden Seiten eines Vergleichs |
| 163 | diese Umwandlung gibt es nicht |
| 164 | Strukturen lassen sich nur mit `=` und `<>` vergleichen |

| | Datei und Grenzen |
|---|---|
| 198, 199 | Text hinter dem Ende des Moduls; die Datei endet zu früh (ein `!` oder `'` ist nicht geschlossen) |
| 228, 231 | zu viele Namen; die Namentabelle ist voll |
| 230 | eine Zeichenfolge oder ein Bezeichner ist zu lang |
| 232, 233 | eine Prozedur, die linke Seite einer Zuweisung ist zu groß |
| 234, 236 | zu viele Anfangswerte, zu viele Konstanten |
| 235 | der Stack des Compilers ist voll |
| 237, 238 | zu viele Daten, zu viel Code |
| 239 | zu viele Prozeduren |
| 240 | eine Konstante mit mehr als 16 Bit |

Nummern ab 241 sind Prüfungen des Compilers selbst; sie erscheinen nur, wenn kein anderer Fehler gefunden wurde.

## Anhang B: die Syntax

Die Syntax des Kerns steht in doc/plz.de.md; dies ist, was PLZ/SYS darin einsetzt.

    einfacher_typ    =>  BYTE | WORD | LONG | SHORT_INTEGER | INTEGER | LONG_INTEGER
                      |  '^' typ | bezeichner

    kopf             =>  [ '(' parameter ')' ] [ RETURNS '(' parameter ')' ]
    parameter        =>  ( [ bezeichner+ ] typ )*

    anweisung        =>  zuweisung | aufruf | RETURN | if | auswahl | schleife
                      |  EXIT [ FROM bezeichner ] | REPEAT [ FROM bezeichner ]
    zuweisung        =>  variable ( ':=' | '+=' | '-=' ) ausdruck
                      |  variable+ ':=' aufruf
    aufruf           =>  bezeichner [ '(' ausdruck* ')' ]

    if               =>  IF bedingung THEN anweisung* [ ELSE anweisung* ] FI
    auswahl          =>  IF ausdruck ( CASE konstanter_ausdruck+ THEN anweisung* )+
                         [ ELSE anweisung* ] FI
    schleife         =>  [ bezeichner [ ':' ] ] DO anweisung* OD

    bedingung        =>  und_bedingung ( ORIF und_bedingung )*
    und_bedingung    =>  vergleich ( ANDIF vergleich )*
    vergleich        =>  ausdruck vergleichsop ausdruck | '(' bedingung ')'
    vergleichsop     =>  '=' | '<>' | '<' | '>' | '<=' | '>='

    ausdruck         =>  term ( ( '+' | '-' | OR | XOR ) term )*
    term             =>  faktor ( ( '*' | '/' | MOD | AND ) faktor )*
    faktor           =>  ( '+' | '-' | ABS | NOT | INC | DEC ) faktor
                      |  typname faktor
                      |  '#' ( variable | zeichenfolge )
                      |  SIZEOF ( variable | typname )
                      |  zahl | zeichenfolge | NIL | variable | aufruf [ '^' selektor* ]
                      |  '(' ausdruck ')'
    variable         =>  bezeichner selektor*
    selektor         =>  '[' ausdruck+ ']' | '.' bezeichner | '^'
