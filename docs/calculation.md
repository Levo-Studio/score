# Die Rechnung

Das Abitur besteht aus zwei Teilen: dem **Kursblock** mit den Kursen der
Kursstufe und dem **Prüfungsblock** mit den fünf Abiturprüfungen. Score rechnet
beide und setzt sie zusammen.

## Kursblock — 0 bis 600 Punkte, mindestens 200

Eingebracht werden **40 Kurse**, darunter die zwölf der drei Leistungsfächer. Wer
mehr erfasst hat, klammert die überzähligen: erst von Hand, danach von unten die
schwächsten. Nicht klammerbar sind die Kurse der fünf Prüfungsfächer — sie sind
anrechnungspflichtig —, und Pflicht-Basisfächer klammert Score nie von sich aus.

**Zwei der drei Leistungsfächer zählen doppelt**, mit allen vier Kursen. Aus 40
Kursen werden so 48 Wertungen:

```
Kursblock = Summe über alle 48 Wertungen ÷ 48 × 40      höchstens 600
```

Welche zwei doppelt zählen, entscheidet der Schüler. Score nimmt von sich aus die
günstigste Kombination — und zwar nach dem tatsächlich resultierenden Ergebnis,
nicht nach der höheren Punktsumme. Bei ungleich vielen erfassten Kursen wächst
mit der Summe auch der Nenner; wer das übersieht, verschenkt Notenstufen.

Wer ein Fach über die Pflicht hinaus belegt hat, kann festlegen, wie viele seiner
Halbjahre es einbringt. Diese Grenze greift **vor** der Klammerung — ein Kurs, den
das eigene Fach nicht einbringt, soll keinem anderen den Platz wegnehmen.

## Prüfungsblock — 0 bis 300 Punkte, mindestens 100

Fünf Prüfungen: **drei schriftlich** in den Leistungsfächern, **zwei mündlich**.
Jedes Ergebnis zählt vierfach. Kommt zu einer schriftlichen Prüfung eine mündliche
hinzu, gilt für dieses Fach `(schriftlich × 2 + mündlich) ÷ 3`, und dieses
Ergebnis geht vierfach ein.

Gerundet wird dabei das **Ergebnis**, nicht sein vierfacher Wert: Aus schriftlich
10 und mündlich 11 werden (20 + 11) ÷ 3 = 10,33 → 10 → **40 Punkte**, nicht 41.
Ein Detail, an dem sich leicht ein Punkt je Fach verliert.

Solange Prüfungen fehlen, gehen sie **nicht als 0** ein: Score schreibt sie auf
dem gezeigten Niveau fort und weist das Ergebnis als Hochrechnung aus. Ein
Halbjahr ohne Note ist kein Kurs mit null Punkten — dieselbe Regel gilt überall.

## Note — aus der Tabelle, nicht aus einer Formel

Beide Blöcke zusammen ergeben 300 bis 900 Punkte. Die Durchschnittsnote steht in
**Anlage 2 der AGVO**: ab 823 Punkten 1,0, darunter in Stufen von 18 Punkten je
ein Zehntel abwärts bis 4,0 bei genau 300. Unter 300 Punkten ist das Abitur nicht
bestanden.

Die Tabelle liegt als Tabelle im Code und nicht als Gerade. Die kursierende Formel
`17/3 − Gesamtpunktzahl/180` trifft die Stufen zwar, wenn man abschneidet — aber
an den Stufengrenzen liefert Gleitkomma-Arithmetik Werte wie 1,2000000000000002,
und amtlich ist ohnehin die Tabelle. Die ebenfalls verbreitete Schreibweise
`5,66 − Punkte/180` ist schlicht falsch gerundet: 17/3 ist 5,6666…, nicht 5,66.

Drei Mindestbedingungen müssen zugleich erfüllt sein: 200 im Kursblock, 100 im
Prüfungsblock, 300 insgesamt. Wer eine reisst, hat nicht bestanden, gleich was die
Tabelle zur Gesamtpunktzahl sagt — die Aufschlüsselung zeigt deshalb alle drei
einzeln.

Details in
[`Score/Calculation/BlockOneCalculator.swift`](../Score/Calculation/BlockOneCalculator.swift),
[`BlockTwoCalculator.swift`](../Score/Calculation/BlockTwoCalculator.swift),
[`AbiturGradeTable.swift`](../Score/Calculation/AbiturGradeTable.swift) und
[`AbiturResult.swift`](../Score/Calculation/AbiturResult.swift).
