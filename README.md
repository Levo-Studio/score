<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/logo-dark.svg">
    <img src=".github/assets/logo-light.svg" alt="Score" width="300">
  </picture>
</p>

<p align="center">
  Abi-Planer für Baden-Württemberg · SwiftUI · iOS und iPadOS 26
</p>

<p align="center">
  <a href="https://apps.apple.com/de/app/score-abitur-planer/id6802958756"><b>App Store</b></a> ·
  <a href="https://score.levo-studio.com">Website</a> ·
  <a href="https://juliusgrimm.dev/projects/score">Fallstudie</a> ·
  <a href="FEATURES.md">Features</a> ·
  <a href="CONTRIBUTING.md">Mitbauen</a>
</p>

> **Wartungsmodus.** Score wird gepflegt: Fehler werden behoben und die App bleibt mit neuen iOS-Versionen kompatibel, neue Funktionen sind aber nicht geplant. Pull Requests sind willkommen, siehe [CONTRIBUTING.md](CONTRIBUTING.md).

---

Score rechnet das baden-württembergische Abitur so, wie es amtlich gerechnet
wird, für iPhone und iPad.

## Was Score kann

- Noten als einzelne Leistungen erfassen, daraus je Halbjahr ein Kursergebnis
  von 0 bis 15.
- Kursblock aus 40 Kursen, Prüfungsblock aus fünf Prüfungen, Note aus der
  amtlichen Tabelle (Anlage 2 AGVO).
- Jede Zwischenzahl aufklappen: welche Kurse zählen, welche Leistungsfächer
  doppelt, was geklammert ist und warum.
- Fehlende Prüfungen gehen nicht als 0 ein, sondern als Hochrechnung.
- Mehrere Profile, Export und Import als JSON, eigene Oberfläche fürs iPad.

Alles weitere in [FEATURES.md](FEATURES.md), die Rechnung in
[docs/calculation.md](docs/calculation.md).

## Daten

Kein Backend, kein Konto, kein Login. Die Daten liegen auf dem Gerät und, wenn
der Abgleich an ist, in der privaten CloudKit-Datenbank des Nutzers. Alle 31
gespeicherten Attribute tragen `@Attribute(.allowsCloudEncryption)`, geprüft mit
`python3 scripts/check-encryption.py`. Mehr dazu in
[docs/architecture.md](docs/architecture.md).

## Bauen

Xcode 26. Ein eigenes Developer-Team ist nicht nötig: Ohne Signierung fällt die
App auf einen rein lokalen Speicher zurück.

```bash
DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer xcodebuild \
  -project Score.xcodeproj -scheme Score \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  CODE_SIGNING_ALLOWED=NO build
```

Tests und Regeln für Beiträge: [CONTRIBUTING.md](CONTRIBUTING.md).

## Website

Die Website unter [score.levo-studio.com](https://score.levo-studio.com) liegt in
`site/`: statische Seiten ohne Build und ohne Skripte. Jeder Push auf `main`,
der `site/` ändert, veröffentlicht sie über GitHub Pages
(`.github/workflows/pages.yml`).

## Credits

**Creator und Maintainer:** [Julius Grimm](https://github.com/justthatrandomcoder),
[Levo Studio](https://levo-studio.com)

**Contributors**

<!-- Neue Zeilen alphabetisch nach Name einsortieren.
     Format: | Name | @github | Was | PR | -->

| Name | GitHub | Beitrag | PR |
|---|---|---|---|
| _noch niemand_ | | | |

Mit deinem Beitrag trägst du dich im selben PR selbst ein: eine Zeile pro
Beitrag in wenigen Worten („Formel Bayern"), GitHub-Handle statt Mailadresse,
keine Logos, Firmen- oder Werbelinks, nur dich selbst. Abweichende Einträge
werden entfernt.

## Lizenz

Source-available, keine Open-Source-Lizenz. Erlaubt: lesen, ändern, selbst
bauen, auf eigenen Geräten nutzen und eine eigene Fassung kostenlos über dein
eigenes TestFlight an einen begrenzten Kreis verteilen. Nicht erlaubt: App Store
und andere Stores, Verkauf, Name, Marke, Logo oder Gestaltung für ein eigenes
Produkt. Es gilt der Text in [`LICENSE`](LICENSE).

© 2026 Julius Grimm (Levo Studio)
