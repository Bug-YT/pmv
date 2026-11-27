# pmv 2.0 Demo

Text mit *kursiv*, **fett**, __auch fett__, _kursiv_, ~~alt~~ und `inline_code`.
Ein [Link zu Hermes](https://hermes-agent.nousresearch.com/docs), ein
[Referenzlink][doc] und escaped \*kein Fett\*. Inline <span>HTML</span> wird ignoriert.
Entities &amp; &#65; werden aufgeloest.

[doc]: https://hermes-agent.nousresearch.com/docs "Dokumentation"

Dieser Absatz ist absichtlich lang genug, dass er beim Rendern auf die
Terminalbreite umgebrochen wird – je nach Einstellung also mehrere Zeilen
belegt. Mit `--width 50` sieht man den Effekt besonders gut.

## Listen

- EBENE 1
  - EBENE 2
    - EBENE 3
- [ ] Aufgabe offen
- [x] Aufgabe erledigt
1. erstens
2. zweitens

## Code

```sh
# Kommentar wird gedimmt
if [ -f "$1" ]; then
  echo "Datei: $1"
fi
```

~~~
Tilde-Block: *wird nicht* formatiert.
~~~

    Eingerueckter Block: *auch roh*.

## Tabellen

| Name  |   Wert | Note           |
|:------|-------:|:--------------:|
| alpha |      1 | _kursiv_       |
| beta  |     22 | `code`         |

## Zitat

> Zitatzeile mit [Link](https://example.com)
>
> > Verschachteltes Zitat

---

Bilder: ![Alt-Text](bild.png) · Autolinks: <https://example.org> · <mail@example.org>

Letzte Zeile ohne Sonderbedeutung.
