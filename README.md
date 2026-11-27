# pmv 2.0 - POSIX Markdown Viewer

Ein Markdown-Renderer fuer die Shell: `#!/bin/sh` + POSIX awk. Keine Bash-Features, keine externen Utils, kein Testframework. Zwei Phasen: Referenzen sammeln, dann Block-Parser mit zeichenweisem Inline-Scanner.

## Nutzung

```sh
./pmv README.md             # Datei rendern
cat README.md | ./pmv       # stdin rendern
./pmv a.md b.md             # mehrere Dateien
./pmv -h                    # Hilfe
./pmv --theme light --color demo.md
./pmv --width 60 text.md    # Absaetze auf 60 Spalten umbrechen
```

Farben sind an, wenn stdout ein Terminal ist. `PMV_COLOR=1` erzwingt sie, `NO_COLOR=1` schaltet sie ab, `--plain` alles inkl. OSC-8-Links. Ohne Farben ist die Ausgabe reiner Text.

## Optionen

| Option | Wirkung |
|:-------|---------|
| `-h`, `--help` | Hilfe |
| `-v`, `--version` | Version |
| `--color`, `--no-color` | Farben an/aus |
| `--plain` | Alle Styles aus |
| `--theme NAME` | `auto`/`dark` (Standard), `light`, `plain` |
| `--width N` | Zeilenbreite (Standard: Terminalbreite, Minimum 20) |
| `--highlight`, `--no-highlight` | Syntax-Highlighting in Code-Bloecken |

Entsprechende Umgebungsvariablen: `PMV_COLOR`, `NO_COLOR`, `PMV_THEME`, `PMV_WIDTH`, `PMV_HIGHLIGHT`.

## Unterstuetzt

- Ueberschriften ATX (`#` bis `######`) und Setext (`===`, `---`)
- Absaetze mit Umbruch auf Terminalbreite, harte Umbrueche (zwei Leerzeichen oder `\\`)
- `*kursiv*`, `**fett**`, `_kursiv_`, `__fett__`, `~~durchgestrichen~~`, `` `code` `` und `` ``code mit ` drin`` `` – auch verschachtelt
- Links `[text](url "titel")`, Referenzlinks `[text][id]`, Shortcuts `[id]`, Bilder `![alt](src)`
- Autolinks `<https://...>`, `<mail@host.de>`, HTML-Entities (`&amp;`, `&#65;`)
- Escapes: `\*`, `\_`, `` \` ``, `\[`, `\]`, `\(`, `\)`, `\\`, `\|`
- Inline-HTML wird ignoriert (Tags entfernt)
- Listen mit `-`, `+`, `*`, `1.`/`1)`, zwei Leerzeichen pro Ebene, Task-Boxes `[ ]`/`[x]`
- Blockquotes, auch verschachtelt (`> > ...`)
- Code-Bloecke mit ```` ``` ```` oder `~~~`, Sprachangabe und Syntax-Highlighting fuer sh/python/json/js/c/go/rust; eingerueckte Code-Bloecke (4 Leerzeichen)
- Tabellen mit Ausrichtung (`:---`, `---:`, `:---:`), fetter Kopfzeile, Inline-Formatierung in Zellen, escapte Pipes
- Horizontale Linien, OSC-8-Hyperlinks in farbigen Terminals

## Bewusst nicht drin

Vollstaendiges CommonMark: Fussnoten, Definition Lists, HTML-Bloecke mit Inhalt, Unicode-Breitenberechnung (ose). Bei Bedarf: `pandoc FILE -t plain` oder `glow -p FILE`.

## Tests

```sh
sh tests/run.sh    # 55 POSIX-sh-Tests
```

## Dateien

- `pmv` – der Viewer
- `example.md` – Demo mit allen Features
- `tests/run.sh` – Tests ohne Framework
