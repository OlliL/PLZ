# PLZ: der gemeinsame Kern der Sprachfamilie

*English version: [plz.md](plz.md)*

**Inhalt**

- [1. Schreibweise](#1-schreibweise)
- [2. Lexikalische Struktur](#2-lexikalische-struktur)
- [3. Konstanten](#3-konstanten)
- [4. Das Modul](#4-das-modul)
- [5. Typen](#5-typen)
- [6. Variablen](#6-variablen)
- [7. Prozeduren](#7-prozeduren)
- [8. Anweisungen](#8-anweisungen)
- [9. Die Mitglieder im Vergleich](#9-die-mitglieder-im-vergleich)
- [Anhang: die Syntax des Kerns](#anhang-die-syntax-des-kerns)

PLZ (Programming Language Zilog) ist eine Familie von Programmiersprachen, die Zilog um 1978–1981 für seine
Mikroprozessoren entworfen hat. Alle Mitglieder teilen einen *Kern*: die Schreibweise eines Programms (die
lexikalischen Regeln), das Modul mit seinen Vereinbarungsklassen, Konstanten, Datentypen, Variablen mit ihren
Anfangswerten, Prozeduren sowie die strukturierten Anweisungen IF, CASE, DO, EXIT und REPEAT. Was ein Mitglied
hinzufügt, ist die Art der *Aktionen*, die diesen Rahmen füllen:

- **PLZ/SYS** (doc/plzsys.de.md, folgt) ist eine höhere Programmiersprache für Systemprogramme: Ausdrücke über
  Variablen, Zuweisungen, Zeiger, Prozeduren mit Parametern und Ergebnissen; ihre Bedingungen sind logische Ausdrücke.
- **PLZ/ASM** (doc/plzasm.de.md) ist ein strukturierter Assembler: Die Aktionen sind Maschinenbefehle des Prozessors,
  die Bedingungen von IF sind die Flags, der Selektor von CASE ist ein Register.

Dieses Dokument beschreibt den Kern vollständig, so dass ein Leser, der ihn kennt, nur noch das Kapitel eines
Mitglieds braucht, um darin zu programmieren. Wo sich die Mitglieder innerhalb des Kerns unterscheiden, steht der
Unterschied an Ort und Stelle, gekennzeichnet mit **ASM** oder **SYS**.

Beschrieben wird die Sprache so, wie die Werkzeuge sie annehmen: `plzasmz8000` aus diesem Repository für PLZ/ASM (es
verhält sich genau wie plzasm 1.6 des WEGA-Systems für den U8000/Z8000) und plzsys desselben Systems für PLZ/SYS. Wo
diese Programme von Zilogs Handbüchern abweichen (dem *Report on the Programming Language PLZ/SYS*, 1978, und dem
*Z8000 PLZ/ASM Assembly Language Programming Manual*, 1979), gilt das Programm, und die Form des Handbuchs ist
vermerkt; solche Stellen wurden mit kleinen Testmodulen gemessen.

## 1. Schreibweise

Syntaxregeln werden so geschrieben:

    konstruktion  =>  alternative
                  =>  alternative

Schlüsselwörter stehen in Großbuchstaben (`MODULE`), Symbole in Apostrophen (`':='`); `[x]` ist wahlweise, `x*`
null- oder mehrmals, `x+` ein- oder mehrmals, runde Klammern fassen zusammen. Beispiele stehen in `Schreibmaschinenschrift`.

## 2. Lexikalische Struktur

### 2.1 Zeichen, Trennzeichen und Kommentare

Ein PLZ-Text ist eine Folge von *Symbolen*: Bezeichner, Schlüsselwörter, Zahlen, Zeichenfolgen und Sonderzeichen.
Zwischen den Symbolen dürfen beliebig viele *Trennzeichen* stehen:

- Leerzeichen, Tabulator, Wagenrücklauf, Zeilenvorschub, Seitenvorschub;
- Komma `,` und Semikolon `;`;
- **SYS** auch der Doppelpunkt `:`. **ASM**: Der Doppelpunkt gehört zu einer Marke (`loop: ...`) und ist kein
  Trennzeichen.

Trennzeichen haben keine Bedeutung. Ein Zeilenende ist ein Leerzeichen wie jedes andere: Eine Anweisung darf über
mehrere Zeilen gehen, und eine Zeile darf mehrere Anweisungen enthalten. Ein Komma trennt *nicht* die Elemente einer
Liste; es ist ein Leerzeichen (siehe 2.6).

Ein *Kommentar* ist beliebiger Text zwischen zwei Ausrufezeichen, `! so etwa !`; er darf über mehrere Zeilen gehen,
darf selbst kein `!` enthalten und zählt als Trennzeichen. Kommentare lassen sich nicht schachteln.

    ! Modul des Konsoltreibers,
      geschrieben 1981 !

Zwischen zwei Wörtern (Bezeichnern, Schlüsselwörtern, Zahlen) muss mindestens ein Trennzeichen stehen; ein
Sonderzeichen trennt von selbst: `a:=b+1` ist so gut wie `a := b + 1`.

### 2.2 Bezeichner

    bezeichner  =>  buchstabe (buchstabe | ziffer | '_')*

Ein Bezeichner benennt ein Modul, eine Konstante, einen Typ, eine Variable, eine Recordkomponente, eine Prozedur oder
eine Marke. Groß- und Kleinbuchstaben sind verschieden, und jede Verwendung muss den Namen genau so schreiben wie
seine Vereinbarung: `Count`, `count` und `COUNT` sind drei Namen.

Länge: **ASM** bis zu 127 Zeichen; ein längerer Name ist Fehler 230. **SYS** beliebig lang, aber nur die ersten 127
Zeichen zählen: Zwei Namen, die darin übereinstimmen, sind derselbe Name.

### 2.3 Schlüsselwörter

Schlüsselwörter sind reserviert und können nicht als Namen verwendet werden. Ein Schlüsselwort wird entweder ganz
in Großbuchstaben oder ganz in Kleinbuchstaben geschrieben: `GLOBAL` und `global` sind das Schlüsselwort, `Global`
ist ein gewöhnlicher Bezeichner.

Die Schlüsselwörter des Kerns:

    ARRAY  BYTE  CASE  CONSTANT  DO  ELSE  END  ENTRY  EXIT  EXTERNAL  FI  FROM  GLOBAL  IF  INTEGER  INTERNAL
    LOCAL  LONG  LONG_INTEGER  MOD  MODULE  OD  PROCEDURE  RECORD  REPEAT  SHORT_INTEGER  SIZEOF  THEN  TYPE  WORD

Jedes Mitglied reserviert weitere Wörter. **SYS**: `ABS AND ANDIF DEC INC NIL NOT OR ORIF RETURN RETURNS XOR`.
**ASM**: die Operatoren `LAND LNOT LOR LXOR SHL SHR SEG OFFSET`, `LABEL`, die Registernamen (`R0`…`R15`, `RH0`…,
`RL0`…, `RR0`…, `RQ0`…), die Bedingungscodes und Flags (auch die einbuchstabigen Namen `C Z S P V`), alle
Befehlsmnemoniks und die Assemblersteueranweisungen. In PLZ/ASM sind sie auch in Kleinbuchstaben reserviert: Eine
Variable kann nicht `rr`, `sub`, `c` oder `f1` heißen.

### 2.4 Zahlen

    zahl  =>  ziffer+                          dezimal
          =>  '%' hexziffer+                   hexadezimal, Ziffern 0-9 A-F a-f
          =>  '%(2)' binärziffer+              binär         (nur ASM)
          =>  '%(8)' oktalziffer+              oktal         (nur ASM)

`255`, `%FF`, `%ff`, `%(2)11111111` und `%(8)377` sind derselbe Wert. Eine Zahl hat kein Vorzeichen; `-1` ist der
Ausdruck „minus eins“ (siehe 3.1).

### 2.5 Zeichenfolgen

Eine Zeichenfolge steht zwischen Apostrophen: `'Hallo'`. Darin leitet `%` ein Sonderzeichen ein:

| Geschrieben | Zeichen |
|---|---|
| `%R` `%r` | Wagenrücklauf |
| `%L` `%l` | Zeilenvorschub |
| `%T` `%t` | Tabulator |
| `%P` `%p` | Seitenvorschub |
| `%Q` `%q` | der Apostroph `'` |
| `%%` | das Prozentzeichen |
| `%hh` | das Zeichen mit dem hexadezimalen Code hh, z. B. `%1B` für ESC |

Eine Zeichenfolge aus einem Zeichen ist eine Zahl (ihr Zeichencode); wie eine Folge aus zwei Zeichen zur Zahl wird
und wo längere Folgen stehen dürfen, steht in 3.1 und 6.3.

### 2.6 Listen und das Minuszeichen

Weil das Komma ein Leerzeichen ist, liest sich die Liste `[4, -2, 1]` als die zwei Werte `4-2` und `1`. Ein negatives
Element schreibt man in Klammern oder als Differenz: `[4 (-2) 1]` oder `[4 0-2 1]`. Dasselbe gilt für die Werte nach
CASE.

## 3. Konstanten

### 3.1 Konstante Werte

Eine Konstante ist ein Wert, der beim Übersetzen des Moduls bekannt ist:

- eine Zahl oder eine Zeichenfolge;
- der Name einer Konstanten (3.2);
- `SIZEOF` eines Typs oder einer Variablen (6.5);
- ein Ausdruck, der Konstanten mit Operatoren verknüpft.

Breite und Operatoren konstanter Ausdrücke gehören zum Mitglied:

- **ASM**: Jede Konstante ist ein 32-Bit-Wert, vorzeichenlos modulo 2^32 berechnet (`70000` und `%FFFFFFFF` sind in
  Ordnung); wo sie verwendet wird, werden ihre unteren 4, 8, 16 oder 32 Bit genommen. Operatoren: `+ - * / MOD`,
  `LAND LOR LXOR LNOT`, `SHL SHR`, die Vergleiche (doc/plzasm.de.md).
- **SYS**: Konstanten sind 16-Bit-Werte; `70000` ist Fehler 240. Operatoren: die der PLZ/SYS-Ausdrücke
  (doc/plzsys.de.md).

Eine Zeichenfolge aus zwei Zeichen ist eine 16-Bit-Konstante (`'AB'`); **SYS** erlaubt höchstens zwei Zeichen in
einer Konstanten.

### 3.2 Konstantendefinitionen

    konstantendefinitionen  =>  CONSTANT (bezeichner ':=' konstanter_ausdruck)*

    CONSTANT
      REC_LENGTH := 64
      BUF_LENGTH := 4 * REC_LENGTH
      BLANK      := ' '
      MINUS_ONE  := -1

Eine Konstantendefinition gibt einem Wert einen Namen. Jeder Name im Ausdruck muss bereits definiert sein. Konstanten
sind nur in ihrem Modul bekannt; ein Modul, das dieselbe Konstante braucht, definiert sie erneut.

**ASM** erlaubt außerdem, dass eine Konstante für ein Schlüsselwort steht: Nach `ACC := R5` darf `ACC` überall stehen,
wo `R5` stehen darf (`ld ACC,#1`).

## 4. Das Modul

### 4.1 Aufbau

Ein Programm besteht aus einem oder mehreren *Modulen*, die einzeln übersetzt und dann gebunden werden. Ein Modul ist
die Einheit der Übersetzung und der Sichtbarkeit:

    modul  =>  bezeichner MODULE
                 vereinbarungen*
               END bezeichner

    vereinbarungen  =>  CONSTANT  konstantendefinition*
                    =>  TYPE      typdefinition*
                    =>  GLOBAL    (variablenvereinbarung | prozedurvereinbarung)*
                    =>  INTERNAL  (variablenvereinbarung | prozedurvereinbarung)*
                    =>  EXTERNAL  (variablenvereinbarung | prozedurkopf)*

Der Name nach END wiederholt den Namen des Moduls. Die Vereinbarungsgruppen dürfen in beliebiger Reihenfolge und
beliebig oft vorkommen; jedes Schlüsselwort eröffnet eine Gruppe, die bis zum nächsten reicht. Ausführbare
Anweisungen stehen nur in Prozeduren.

    counter MODULE
    CONSTANT
      LIMIT := 100
    EXTERNAL
      report PROCEDURE
    GLOBAL
      count WORD := 0
    INTERNAL
      step PROCEDURE
      ENTRY
        ...
      END step
    END counter

### 4.2 Vereinbarungsklassen

Jede Variable und jede Prozedur gehört zu genau einer Klasse:

| Klasse | Wo | Bedeutung |
|---|---|---|
| GLOBAL | Modulebene | in diesem Modul definiert und anderen Modulen bekannt |
| INTERNAL | Modulebene | in diesem Modul definiert, nur hier bekannt |
| EXTERNAL | Modulebene | hier benutzt, in einem anderen Modul GLOBAL definiert |
| LOCAL | in einer Prozedur | nur innerhalb der Prozedur bekannt |

Konstanten (CONSTANT) und Typen (TYPE) gehören zu dem Modul, das sie definiert.

Der Linker verbindet einen EXTERNAL-Namen mit dem gleich geschriebenen GLOBAL-Namen eines anderen Moduls. Ein Programm
braucht eine GLOBAL-Prozedur, die das System startet.

### 4.3 Vereinbarung vor Benutzung

PLZ ist für die Übersetzung in einem Durchlauf entworfen: Ein Name muss vereinbart sein, bevor er benutzt wird.
Ausnahmen sind ein Zeigertyp, der einen später definierten Typ nennt (**SYS**, doc/plzsys.de.md), und in **ASM** Marken
und Prozeduren, die vor ihrer Definition benutzt werden.

## 5. Typen

### 5.1 Einfache Typen

| Typ | Größe | Werte |
|---|---|---|
| BYTE | 8 Bit | 0 … 255 |
| SHORT_INTEGER | 8 Bit | −128 … 127 |
| WORD | 16 Bit | 0 … 65535 |
| INTEGER | 16 Bit | −32768 … 32767 |
| LONG | 32 Bit | 0 … 4294967295 |
| LONG_INTEGER | 32 Bit | −2147483648 … 2147483647 |

LONG und LONG_INTEGER sind die 32-Bit-Typen der Z8000-Mitglieder; der Report von 1978 kennt sie nicht.

Wie viel der Typ bedeutet, hängt vom Mitglied ab:

- **SYS**: Der Typ bestimmt die Operationen und die Vergleiche (mit oder ohne Vorzeichen), und Werte verschiedener
  Typen lassen sich nicht mischen (Typverträglichkeit, doc/plzsys.de.md).
- **ASM**: Ein Typ gibt einer Variablen nur ihre Größe und Ausrichtung. BYTE und SHORT_INTEGER, WORD und INTEGER,
  LONG und LONG_INTEGER sind austauschbar; ob ein Wert ein Vorzeichen hat, entscheidet der Befehl, der ihn benutzt.

Jedes Mitglied hat einen weiteren einfachen Typ: **SYS** Zeiger (`^typ`), **ASM** `LABEL` (doc/plzasm.de.md).

### 5.2 Arrays

    arraytyp  =>  ARRAY '[' konstanter_ausdruck+ typ ']'

Ein Array hat eine feste Anzahl von Elementen eines Typs. Jeder konstante Ausdruck gibt die Größe einer Dimension an;
die Indizes einer Dimension der Größe n laufen von 0 bis n−1.

    ARRAY [128 BYTE]          eine Dimension, Elemente 0 … 127
    ARRAY [8 8 BYTE]          zwei Dimensionen, 64 Elemente
    ARRAY [3 ARRAY [4 WORD]]  ein Array aus drei Arrays

Die Elemente liegen aufsteigend im Speicher, *zeilenweise*: Der letzte Index läuft am schnellsten (`[0 0] [0 1] …
[0 7] [1 0] …`). Der Elementtyp darf jeder Typ sein, auch Arrays und Records. `ARRAY [8 8 BYTE]` und `ARRAY [8 ARRAY
[8 BYTE]]` belegen denselben Speicher, werden aber verschieden geschrieben und initialisiert (6.3).

### 5.3 Records

    recordtyp  =>  RECORD '[' (bezeichner+ typ)+ ']'

Ein Record ist eine feste Folge benannter *Komponenten* (Felder), jede mit ihrem eigenen Typ. Mehrere Komponenten
eines Typs können sich eine Vereinbarung teilen.

    RECORD [day month year BYTE
            hour minute BYTE
            seconds WORD]

Eine Komponente wird mit einem Punkt ausgewählt: `date.month`. Komponenten dürfen selbst Arrays oder Records sein:
`patient.birth.year`, `table[3].name[0]`.

Ausrichtung: Der Report überlässt die Anordnung der Komponenten der Implementierung, das PLZ/ASM-Handbuch dem
Programmierer. **ASM** (gemessen): Die Komponenten liegen in ihrer Reihenfolge; eine Komponente von 16 oder 32 Bit
beginnt auf einem geraden Abstand, davor bleibt bei Bedarf ein Byte frei; die Größe des Records wird auf eine gerade
Länge gebracht: `RECORD [a BYTE b WORD c BYTE]` belegt 6 Byte (a bei 0, b bei 2, c bei 4). **SYS**: doc/plzsys.de.md.

Komponentennamen: **SYS** Ein Komponentenname gehört zu seinem Recordtyp; derselbe Name darf Komponente anderer Records
und eine Variable sein. **ASM** Komponentennamen teilen den Namensraum des Moduls (oder der Prozedur): Zwei Recordtypen
dürfen keine gleichnamige Komponente haben, und eine Komponente darf nicht wie eine Variable heißen (Fehler 99).

### 5.4 Typdefinitionen

    typdefinitionen  =>  TYPE (bezeichner typ)*

    TYPE
      CHAR     BYTE
      LINE     ARRAY [80 CHAR]
      POINT    RECORD [x y INTEGER]
      SEGMENT  RECORD [from to POINT]

Eine Typdefinition gibt einem Typ einen Namen. Der Typ darf ein einfacher Typ, ein Array, ein Record oder ein anderer
Typname sein. Typnamen sind nur in ihrem Modul bekannt. Typen können sich nicht selbst enthalten (eine
Recordkomponente vom Typ des eigenen Records).

Der *Basistyp* eines definierten Typs ist der vordefinierte Typ, für den er letztlich steht: Der Basistyp der Elemente
von LINE ist BYTE. In **SYS** entscheidet der definierte Typ, nicht der Basistyp, über die Typverträglichkeit (CHAR und
BYTE lassen sich nicht mischen); in **ASM** ist ein Typname nur eine Abkürzung.

## 6. Variablen

### 6.1 Vereinbarungen

    variablenvereinbarung  =>  bezeichner+ typ [':=' anfangswert]

    GLOBAL
      count WORD
      x y z INTEGER
      buffer ARRAY [256 BYTE]
      today RECORD [day month year BYTE]

Eine Vereinbarung benennt eine oder mehrere Variablen eines Typs. Die Klasse (4.2) bestimmt, wo sie bekannt ist.
GLOBAL- und INTERNAL-Variablen haben statischen Speicher. **ASM** (gemessen) legt sie in der Reihenfolge der
Vereinbarung ab: BYTE-Variablen und Arrays eines 8-Bit-Typs folgen einander auf beliebigen Adressen, WORD, LONG und
die übrigen strukturierten Variablen beginnen auf einer geraden Adresse, davor bleibt bei Bedarf ein Byte frei.
**SYS**: doc/plzsys.de.md.

LOCAL-Variablen werden in einer Prozedur vereinbart (7.1):

- **SYS**: Sie liegen auf dem Stack und entstehen bei jedem Aufruf neu, daher dürfen Prozeduren rekursiv sein; sie
  können keinen Anfangswert haben (Fehler 71).
- **ASM**: Sie sind statischer Speicher wie die Variablen des Moduls, nur ihr Name ist lokal; sie dürfen einen
  Anfangswert haben.

EXTERNAL-Variablen werden nur mit ihrem Typ vereinbart; sie können keinen Anfangswert haben (Fehler 82).

### 6.2 Anfangswerte

GLOBAL- und INTERNAL-Variablen (und **ASM** LOCAL-Variablen) können einen Wert erhalten, der beim Laden des Programms
bereitsteht. Dafür läuft kein Code: Ein Programm, das zweimal läuft, ohne neu geladen zu werden, findet die Werte vor,
die es zurückgelassen hat.

Eine einfache Variable erhält eine Konstante:

    limit WORD := %FFFF
    blank BYTE := ' '
    delta INTEGER := -1

Mehrere Variablen in einer Vereinbarung erhalten eine Liste in eckigen Klammern, in ihrer Reihenfolge; die Liste darf
kürzer sein, die übrigen Variablen bleiben undefiniert; eine längere Liste ist ein Fehler (**ASM** 100, **SYS** 82):

    lo hi mid WORD := [0 100]        ! mid bleibt undefiniert !

Der Platzhalter `?` überspringt einen einfachen Wert:

    a b c BYTE := [1 ? 3]            ! b bleibt undefiniert !

Ein Wert, der für seine Variable zu groß ist, ist Fehler 120 (`b BYTE := 300`).

### 6.3 Anfangswerte von Strukturen

Eine strukturierte Variable erhält einen *Konstruktor*, eine Liste in eckigen Klammern. Seine Werte füllen die
Komponenten in Speicherreihenfolge (zeilenweise bei Arrays, in Komponentenreihenfolge bei Records); eine kurze Liste
lässt den Rest undefiniert.

    table ARRAY [4 WORD] := [10 20 30 40]
    grid  ARRAY [2 3 BYTE] := [1 2 3 4 5 6]
    date  RECORD [day month year BYTE] := [24 12 81]

Eine Komponente, die selbst ein Array oder Record ist, erhält einen eigenen Konstruktor in Klammern:

    rows  ARRAY [2 ARRAY [3 BYTE]] := [[1 2 3] [4 5 6]]
    item  RECORD [code BYTE pos RECORD [x y BYTE] size WORD] := [1 [2 3] 4]
    list  ARRAY [2 RECORD [a BYTE b WORD]] := [[1 2] [3 4]]

Ein mehrdimensionales Array ist eine einzige Struktur: `ARRAY [2 3 BYTE]` erhält eine flache Liste von sechs Werten;
`[[1 2 3] [4 5 6]]` ist dort ein Fehler (**ASM** 42, **SYS** 80).

Ein leerer Konstruktor `[]` lässt eine strukturierte Komponente undefiniert: `[1 []]` setzt die erste Komponente und
lässt den folgenden Record unberührt.

Ein Array eines 8-Bit-Typs mit `*` als Größe erhält die Länge seines Anfangswerts, geschrieben als Liste oder als eine
oder mehrere Zeichenfolgen (die aneinandergehängt werden):

    digits ARRAY [* BYTE] := [0 1 2 3 4 5 6 7 8 9]     ! 10 Byte !
    title  ARRAY [* BYTE] := 'PLZ ' 'kernel%R'         ! 11 Byte !
    powers ARRAY [* WORD] := [1 10 100 1000]           ! eine Liste jedes einfachen Typs !

Zeichenfolgen füllen nur Arrays eines 8-Bit-Typs (sonst **ASM** Fehler 141, **SYS** 140).

Zwei Arten von Anfangswerten sind mitgliedsspezifisch:

- die Wiederholung `...`, die den vorangehenden Wert oder Konstruktor bis zum Ende seiner Ebene wiederholt
  (`[0 ...]`): **SYS** kennt sie; **ASM** (plzasm 1.6) weist sie mit Fehler 42 ab, obwohl das PLZ/ASM-Handbuch sie
  beschreibt.
- mehrere strukturierte Variablen in einer Vereinbarung mit einer Liste von Konstruktoren (`a b ARRAY [2 BYTE] :=
  [[1 2] [3 4]]`): **SYS** kennt sie; **ASM** weist sie ab (Fehler 42); man vereinbart sie einzeln.

**ASM** (gemessen): Ein undefiniert gelassener Wert (`?`, `[]`, der Rest einer kurzen Liste) ist im Objektmodul 0;
ein durch Ausrichtung frei gebliebenes Byte ist `%FF`.

### 6.4 Bezeichnung von Variablen

Eine Variable wird mit ihrem Namen geschrieben, gefolgt von Selektoren für ihre Komponenten:

    count                  eine einfache Variable
    table[3]               ein Arrayelement
    grid[1 2]              ein Element eines zweidimensionalen Arrays (eine Klammer, beide Indizes)
    rows[1][2]             ein Element eines Arrays aus Arrays
    today.month            eine Recordkomponente
    list[1].b              eine Komponente eines Records in einem Array

**SYS** Indizes dürfen beliebige Ausdrücke eines arithmetischen Typs sein; **ASM** sind es konstante Ausdrücke (die
Adresse berechnet der Assembler; Indizierung zur Laufzeit geschieht über die Adressierungsarten der Befehle,
doc/plzasm.de.md).

### 6.5 SIZEOF

`SIZEOF` liefert die Anzahl der Bytes eines Typs oder einer Variablen als Konstante:

    SIZEOF WORD            2
    SIZEOF LINE            80 (mit LINE ARRAY [80 CHAR])
    SIZEOF today           3
    SIZEOF today.month     1
    SIZEOF title           11 (die Größe, die ein [* ...]-Array von seinem Wert erhielt)

**ASM** `SIZEOF` des Namens einer Konstanten ist Fehler 101 (mit dem Wert 0).

## 7. Prozeduren

### 7.1 Vereinbarung

    prozedurvereinbarung  =>  bezeichner PROCEDURE [kopf]
                                [LOCAL variablenvereinbarung*]
                                [ENTRY anweisung*]
                              END bezeichner

Eine Prozedur ist ein benannter Programmteil. Ihre Vereinbarung steht in einer GLOBAL- oder INTERNAL-Gruppe des Moduls
(das entscheidet, ob andere Module sie aufrufen dürfen); Prozeduren lassen sich nicht schachteln. Die
LOCAL-Vereinbarungen stehen vor dem Schlüsselwort ENTRY, das sie vom ausführbaren Teil trennt. Der Name nach END
wiederholt den Namen der Prozedur.

    INTERNAL
    clear PROCEDURE
      LOCAL
        i WORD
      ENTRY
        ...
      END clear

Eine Prozedur eines anderen Moduls wird nur mit ihrem Kopf EXTERNAL vereinbart: `print PROCEDURE`.

Was der Kopf enthalten darf und wie eine Prozedur aufgerufen wird und zurückkehrt, gehört zum Mitglied:

- **SYS**: Parameter und Ergebnisse, `name PROCEDURE (a b WORD p ^BYTE) RETURNS (r WORD)`; ein Aufruf ist eine
  Anweisung oder ein Wert in einem Ausdruck; RETURN oder das END verlassen die Prozedur (doc/plzsys.de.md).
- **ASM**: kein Kopf; der Name ist die Adresse des ersten Befehls des ausführbaren Teils, aufgerufen mit `CALL name`;
  die Prozedur kehrt mit einem ausdrücklich geschriebenen `RET` zurück (ohne es läuft die Ausführung in das weiter,
  was nach dem END folgt).

### 7.2 Gültigkeitsbereich

Ein *Gültigkeitsbereich* ist ein Textabschnitt, in dem ein Name eine Bedeutung hat: das Modul (MODULE … END), eine
Prozedur (PROCEDURE … END) und in **SYS** ein Recordtyp (`[` … `]`, für seine Komponentennamen).

- Ein auf Modulebene vereinbarter Name (CONSTANT, TYPE, GLOBAL, INTERNAL, EXTERNAL) ist von seiner Vereinbarung bis
  zum END des Moduls bekannt, auch in den Prozeduren.
- Ein LOCAL-Name ist nur in seiner Prozedur bekannt. Er darf wie eine Variable der Modulebene heißen und verdeckt sie
  dann in dieser Prozedur.
- Ein Name darf in einem Gültigkeitsbereich nur einmal vereinbart werden; die Prozeduren eines Moduls liegen im
  Gültigkeitsbereich des Moduls.
- GLOBAL-Namen sind in anderen Modulen bekannt, die sie EXTERNAL vereinbaren; nichts anderes überschreitet eine
  Modulgrenze, daher zeigen die Import- und Exportlisten eines Moduls alles, was es teilt.

## 8. Anweisungen

Der Kern gibt die Struktur der Aktionen vor, nicht die Aktionen selbst (Zuweisungen in PLZ/SYS, Befehle in PLZ/ASM).
Seine Anweisungen sind IF, die Auswahlform von IF mit CASE, die Schleife DO sowie EXIT und REPEAT. Jede strukturierte
Anweisung wird von ihrem eigenen Schlüsselwort geschlossen, daher braucht man kein BEGIN … END:

| Öffnet | Schließt |
|---|---|
| MODULE | END name |
| PROCEDURE | END name |
| IF | FI |
| DO | OD |

### 8.1 IF

    if_anweisung  =>  IF bedingung THEN anweisung* [ELSE anweisung*] FI

Die Anweisungen nach THEN werden ausgeführt, wenn die Bedingung erfüllt ist, die nach ELSE (falls vorhanden), wenn
nicht. IF-Anweisungen lassen sich schachteln; ein „sonst wenn“ ist ein IF im ELSE-Zweig.

Die Bedingung gehört zum Mitglied:

- **SYS**: ein logischer Ausdruck mit den Vergleichen `= <> < > <= >=` und den Kurzschlussoperatoren ANDIF und ORIF:
  `IF i < n ANDIF table[i] <> 0 THEN … FI`.
- **ASM**: ein Bedingungscode, geprüft an den Flags, die die vorangehenden Befehle hinterlassen haben:

      cp r0,#10
      IF ULT THEN inc r0,#1 ELSE clr r0 FI

  Die Bedingungscodes sind `Z NZ C NC PL MI EQ NE OV NOV PE PO LT GE LE GT ULT UGE ULE UGT`. Der Assembler erzeugt vor
  THEN einen Sprung mit der entgegengesetzten Bedingung (zu ELSE oder FI) und am Ende des THEN-Zweigs einen Sprung
  über den ELSE-Zweig.

### 8.2 Die Auswahlanweisung: IF mit CASE

    auswahlanweisung  =>  IF selektor
                            (CASE wert+ THEN anweisung*)+
                            [ELSE anweisung*]
                          FI

Der Selektor wird der Reihe nach mit den Werten jedes CASE verglichen; die Anweisungen des ersten CASE mit einem
gleichen Wert werden ausgeführt, dann endet die Anweisung. Passt keiner, wird der ELSE-Zweig ausgeführt oder nichts.
Ein CASE-Zweig endet dort, wo das nächste CASE, ELSE oder FI beginnt.

- **SYS**: Der Selektor ist ein arithmetischer Ausdruck, die Werte sind Konstanten:

      IF command
        CASE 'q' 'Q' THEN quit
        CASE 'p'     THEN print
        ELSE error
      FI

  Der Report verbietet denselben Wert in zwei CASE-Zweigen; plzsys meldet dafür keinen Fehler.
- **ASM**: Der Selektor ist ein Register (Byte, Wort oder Langwort), jeder Wert ein beliebiger Quelloperand eines
  Vergleichsbefehls: `#1` ein unmittelbarer Wert, `R4` ein Register, `@R3` Speicher. Ein Wert ohne `#` ist eine
  Speicheradresse, wie bei `CP`: `CASE 1` vergleicht mit dem Wort auf Adresse 1. Der Assembler erzeugt für jeden Wert
  einen Vergleich und einen Sprung.

      IF r5
        CASE #1 #2 THEN call small
        CASE #3    THEN call three
        ELSE call other
      FI

### 8.3 Die Schleife DO … OD

    schleifenanweisung  =>  [marke] DO anweisung* OD

Die Anweisungen zwischen DO und OD werden wiederholt, bis etwas die Schleife verlässt: EXIT, REPEAT zu einer äußeren
Schleife, ein Rücksprung aus der Prozedur (**SYS** RETURN, **ASM** RET) oder in **ASM** ein beliebiger Sprung. DO ist
die einzige Schleife; WHILE-, UNTIL- und FOR-Schleifen schreibt man mit EXIT:

    DO                          ! solange i < n !
      IF i >= n THEN EXIT FI
      ...
    OD

Eine Schleife kann eine Marke für EXIT FROM und REPEAT FROM tragen. **SYS**: `outer: DO` oder `outer DO` (der
Doppelpunkt ist ein Leerzeichen). **ASM**: `outer: DO` (der Doppelpunkt ist nötig; ohne ihn ist die Zeile Fehler 91).

### 8.4 EXIT und REPEAT

    exit_anweisung    =>  EXIT [FROM marke]
    repeat_anweisung  =>  REPEAT [FROM marke]

EXIT setzt nach dem OD der innersten umgebenden Schleife fort, REPEAT bei der ersten Anweisung dieser Schleife. Mit
FROM beziehen sie sich auf die umgebende Schleife mit dieser Marke und verlassen (oder beginnen neu) mehrere Ebenen
auf einmal:

    rows: DO
      ...
      cols: DO
        IF found THEN EXIT FROM rows FI
        IF skip  THEN REPEAT FROM rows FI
        ...
      OD
    OD

EXIT oder REPEAT außerhalb einer Schleife ist Fehler 23. In **ASM** wird jede von ihnen zu einem Sprungbefehl, so
kurz (JR), wie die Entfernung erlaubt.

## 9. Die Mitglieder im Vergleich

| | PLZ/SYS | PLZ/ASM |
|---|---|---|
| Aktionen | Zuweisungen, Prozeduraufrufe, RETURN | Maschinenbefehle |
| Bedingungen (IF) | logische Ausdrücke mit ANDIF, ORIF | Bedingungscodes auf den Flags |
| Selektor (IF … CASE) | ein Ausdruck; konstante Werte | ein Register; Operanden eines Vergleichs |
| Konstanten | 16 Bit | 32 Bit, vorzeichenlos |
| Konstantenoperatoren | `+ - * / MOD AND OR XOR NOT ABS` | `+ - * / MOD LAND LOR LXOR LNOT SHL SHR`, Vergleiche |
| Zahlen | dezimal, `%hex` | zusätzlich `%(2)` binär, `%(8)` oktal |
| Doppelpunkt `:` | ein Trennzeichen | nur nach einer Marke |
| Bezeichner | signifikant bis 127 Zeichen | höchstens 127 Zeichen |
| Typen | geprüft (Verträglichkeit nach Namen) | nur Größen |
| Zeiger | `^typ`, `NIL`, `#var` | — (Adressen mit `#`, doc/plzasm.de.md) |
| Prozeduren | Parameter, RETURNS, Rekursion | eine Marke; CALL und RET |
| LOCAL-Variablen | auf dem Stack, kein Anfangswert | statisch, dürfen initialisiert sein |
| Komponentennamen von Records | lokal zu ihrem Record | teilen sich das Modul |
| `...` in Anfangswerten | ja | nein (Fehler 42) |
| mehrere Strukturen mit einer Anfangsliste | ja | nein (Fehler 42) |
| Marken | `name:` oder `name` vor DO | `name:`; auch lokale Marken `$n` |
| weitere Schlüsselwörter | `RETURN RETURNS NIL INC DEC ABS NOT AND OR XOR ANDIF ORIF` | Register, Flags, Befehle, Assemblersteueranweisungen, `LABEL` |

## Anhang: die Syntax des Kerns

    modul                  =>  bezeichner MODULE vereinbarungen* END bezeichner
    vereinbarungen         =>  CONSTANT konstantendefinition*
                           =>  TYPE typdefinition*
                           =>  GLOBAL var_oder_proz*
                           =>  INTERNAL var_oder_proz*
                           =>  EXTERNAL externe_vereinbarung*
    konstantendefinition   =>  bezeichner ':=' konstanter_ausdruck
    typdefinition          =>  bezeichner typ
    typ                    =>  einfacher_typ | arraytyp | recordtyp | typname
    einfacher_typ          =>  BYTE | SHORT_INTEGER | WORD | INTEGER | LONG | LONG_INTEGER
    arraytyp               =>  ARRAY '[' (konstanter_ausdruck+ | '*') typ ']'
    recordtyp              =>  RECORD '[' (bezeichner+ typ)+ ']'
    var_oder_proz          =>  variablenvereinbarung | prozedurvereinbarung
    variablenvereinbarung  =>  bezeichner+ typ [':=' anfang]
    anfang                 =>  anfangswert | '[' (anfangswert | konstruktor)* ']' | zeichenfolge+
    konstruktor            =>  '[' (anfangswert | konstruktor)* ']'
    anfangswert            =>  konstanter_ausdruck | '?'
    prozedurvereinbarung   =>  bezeichner PROCEDURE [kopf]
                                 (LOCAL variablenvereinbarung*)*
                                 [ENTRY anweisung*]
                               END bezeichner
    anweisung              =>  if_anweisung | auswahlanweisung | schleifenanweisung
                           =>  EXIT [FROM bezeichner] | REPEAT [FROM bezeichner]
                           =>  die Aktionen des Mitglieds
    if_anweisung           =>  IF bedingung THEN anweisung* [ELSE anweisung*] FI
    auswahlanweisung       =>  IF selektor (CASE wert+ THEN anweisung*)+ [ELSE anweisung*] FI
    schleifenanweisung     =>  [marke] DO anweisung* OD

Das Mitglied ergänzt `kopf`, `bedingung`, `selektor`, `wert`, die Form einer `marke`, die Konstantenoperatoren, die
Aktionen und (**SYS**) die Wiederholung `...` in Anfangswerten.
