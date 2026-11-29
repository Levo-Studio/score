#!/bin/sh
# Xcode Cloud: läuft nach dem Klonen, vor dem Build.
#
# Ein Feld, das unverschlüsselt in die Production-Datenbank gelangt, bleibt dort
# für immer im Klartext. Deshalb bricht jeder Cloud-Build ab, bevor er etwas
# archiviert, wenn auch nur ein gespeichertes Attribut das Flag nicht trägt.
set -eu
cd "$CI_PRIMARY_REPOSITORY_PATH"
python3 scripts/check-encryption.py
