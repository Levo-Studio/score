# Xcode Cloud

Xcode Cloud baut, signiert und lädt Score nach TestFlight hoch, ohne dass ein Mac
laufen muss. Die Workflows selbst liegen nicht im Repository, sondern in App Store
Connect. Im Repository liegt nur `ci_scripts/ci_post_clone.sh`: Es lässt jeden
Cloud-Build scheitern, bevor archiviert wird, wenn `scripts/check-encryption.py`
nicht mit Exit 0 endet.

## Einmal einrichten

1. App Store Connect → Apps → Score → Reiter **Xcode Cloud** → **Get Started**.
   Falls das nur in Xcode angeboten wird: einmal in Xcode unter
   Integrate → Create Workflow… starten. Danach geht alles im Browser.
2. **GitHub verbinden** und Xcode Cloud Lesezugriff auf `Levo-Studio/score`
   geben, nur auf dieses Repository.
3. Workflow **Release** anlegen:
   - Start Condition: **Branch Changes**, Branch `main`.
   - Unter **Files and Folders** nur `Score/` und `Score.xcodeproj/` auswählen.
     Merges, die nur Doku oder CI ändern, starten dann keinen Build.
   - Environment: aktuelles Xcode 26, macOS aktuell.
   - Action: **Archive**, Scheme `Score`, Platform iOS,
     Deployment Preparation **TestFlight and App Store**.
   - Post-Action: **TestFlight Internal Testing**, Gruppe mit dir selbst.
4. Unter Settings im Xcode-Cloud-Reiter die **nächste Build-Nummer** auf
   mindestens 4 setzen. Das Projekt steht auf 1.1 (3), Xcode Cloud vergibt die
   Build-Nummer selbst.

Die Signierung übernimmt Xcode Cloud. Zertifikate oder Schlüssel liegen weder im
Repository noch in GitHub.

## Vor dem ersten Build mit einer Schemaänderung

TestFlight und App Store nutzen die **Production**-Datenbank von CloudKit. Ein
neues Feld muss dort angekommen sein, bevor ein Build mit diesem Feld
synchronisiert.

1. [CloudKit Console](https://icloud.developer.apple.com) →
   `iCloud.apps.levo-studio.Score` → **Development** → Schema → Record Types.
2. Prüfen, dass die neuen Felder in Development stehen, verschlüsselt.
3. **Deploy Schema Changes…** nach Production.

Fehlt ein Feld in Development, muss die App einmal signiert gegen Development
laufen, oder das Feld wird in der Console von Hand angelegt.

## Ablauf danach

1. PR mergen, der etwas unter `Score/` ändert.
2. Xcode Cloud baut, archiviert und lädt nach TestFlight. Getestet wurde vorher
   im PR, über GitHub Actions.
3. In App Store Connect die Version einreichen. Das geht im Browser.

Die Prüfungen vor dem Merge laufen weiter in GitHub Actions (`gate`).
