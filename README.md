# pmv - POSIX Markdown Viewer

Kleiner Markdown-Renderer fuer die Shell: `#!/bin/sh` + POSIX awk, ohne Bash-Features und ohne externe Abhaengigkeiten.

## Nutzung

```sh
./pmv README.md          # Datei rendern
cat README.md | ./pmv    # stdin rendern
./pmv a.md b.md          # mehrere Dateien
./pmv -h                 # Hilfe
```

Farben sind an, wenn stdout ein Terminal ist. `PMV_COLOR=1` erzwingt sie (z. B. in Tests), `NO_COLOR=1` schaltet sie ab. Ohne Farben ist die Ausgabe reiner Text – gut zum Vergleichen und Weiterleiten.

## Unterstuetzt

- Ueberschriften `#` bis `######`, abgestuft farbig
- `*fett*`, `**fett**`, `_kursiv_`, `` `code` ``
- Verschachtelte Listen (2 Leerzeichen pro Ebene) und `1.`-Aufzaehlungen
- Code-Bloecke ``` ... ``` (Inhalt roh, ohne Inline-Parsing)
- Tabellen `| a | b |` mit Trennzeile, automatischer Spaltenbreite, fetter Kopfzeile
- Links `[text](url)` als OSC-8-Hyperlink (in Terminals mit Support klickbar), sonst `text (url)`
- Escaping: `\*`, `\_`, `` \` ``, `\[`, `\]`, `\(`, `\)`, `\\`
- Inline-HTML wird ignoriert (Tags entfernt)
- Blockquotes `> ...` und horizontale Linien `---`

## Bewusst nicht drin

CommonMark-Edge-Cases, verschachtelte Inline-Kombinationen jenseits einer Ebene, Fussnoten, Aufgabenlisten, Tabellen mit Escape-Zeichen in Zellen. Wenn das gebraucht wird: `pandoc FILE -t plain` oder `glow -p FILE`.

## Tests

```sh
sh tests/run.sh
```

## Dateien

- `pmv` – der Viewer
- `example.md` – Demo mit allen Features
- `tests/run.sh` – POSIX-sh-Tests ohne Framework
