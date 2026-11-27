#!/bin/sh
# pmv 2.0 Tests - reines POSIX sh, kein Framework.
# Aufruf: sh tests/run.sh
set -u
cd "$(dirname "$0")/.." || exit 1

fail=0
esc=$(printf '\033')

ok()  { printf 'ok   %s\n' "$1"; }
bad() { printf 'FAIL %s | erwartet: %s | erhalten: %s\n' "$1" "$2" "$3"; fail=$((fail + 1)); }

exact() {
  actual=$(printf '%s\n' "$2" | ./pmv)
  if [ "$actual" = "$3" ]; then ok "$1"; else bad "$1" "$3" "$actual"; fi
}

exactw() {
  actual=$(printf '%s\n' "$2" | ./pmv --width "$4")
  if [ "$actual" = "$3" ]; then ok "$1"; else bad "$1" "$3" "$actual"; fi
}

colored() {
  desc=$1; input=$2; needle=$3
  shift 3
  actual=$(printf '%s\n' "$input" | ./pmv --color "$@" | cat -v)
  case "$actual" in
    *"$needle"*) ok "$desc" ;;
    *) bad "$desc" "$needle" "$actual" ;;
  esac
}

notcolored() {
  desc=$1; input=$2; needle=$3
  shift 3
  actual=$(printf '%s\n' "$input" | ./pmv --color "$@" | cat -v)
  case "$actual" in
    *"$needle"*) bad "$desc" "nicht: $needle" "$actual" ;;
    *) ok "$desc" ;;
  esac
}

# --- Bloecke ---
exact 'Ueberschrift ATX'         '# Hallo' 'Hallo'
exact 'Ueberschrift Setext H1'   'Titel
=====' 'Titel'
exact 'Ueberschrift Setext H2'   'Unter
-----' 'Unter'
exact 'Ueberschrift schliessend' '# Hallo #' 'Hallo'
exact 'Absatz'                  'eins zwei' 'eins zwei'

# --- Inline ---
exact 'Fett'                    'a *b* c' 'a b c'
exact 'Doppeltfett'             '**x**' 'x'
exact 'Kursiv'                  '_x_' 'x'
exact 'Durchgestrichen'         '~~alt~~' 'alt'
exact 'Inline-Code'             "\"a \`b\` c\"" "\"a b c\""
exact 'Inline-Code mit Backtick' "``code mit \` drin``" 'code mit ` drin'
exact 'Verschachtelte Inline'   '**fett _und kursiv_**' 'fett und kursiv'
exact 'Snake-Case bleibt'       'snake_case' 'snake_case'
exact 'Escapes'                 "\\*a\\* \\_b\\_ \\[c\\] \\]" '*a* _b_ [c] ]'
exact 'Entities'                '&amp; &lt; &#65;' '& < A'
exact 'Inline-HTML entfernt'    'x <b>y</b> z' 'x y z'

# --- Links ---
exact 'Link ohne Farben'        '[t](https://x)' 't (https://x)'
exact 'URL mit & erhalten'      '[t](https://x?a=1&b=2)' 't (https://x?a=1&b=2)'
exact 'Link-Titel ignoriert'    '[t](u "Titel")' 't (u)'
exact 'Referenzlink'            '[X][id]

[id]: https://e.org' 'X (https://e.org)'
exact 'Shortcut-Referenz'       '[id]

[id]: https://e.org' 'id (https://e.org)'
exact 'Bild als Link'           '![alt](pic.png)' '[alt] (pic.png)'
exact 'Autolink URL'            '<https://e.org>' 'https://e.org (https://e.org)'
exact 'Autolink Mail'           '<a@b.de>' 'a@b.de (mailto:a@b.de)'
exact 'Referenzdefinition unsichtbar' '[id]: https://e.org' ''

# --- Listen, Quotes, HR ---
exact 'Liste'                   '- a
- b' '* a
* b'
exact 'Liste plus'              '+ a' '* a'
exact 'Liste verschachtelt'     '- a
  - b' '* a
  * b'
exact 'Aufzaehlung'             '1. a
2. b' '1. a
2. b'
exact 'Aufzaehlung Klammer'     '1) a' '1. a'
exact 'Task offen'              '- [ ] offen' '[ ] offen'
exact 'Task erledigt'           '- [x] fertig' '[x] fertig'
exact 'Zitat'                   '> zitat' '| zitat'
exact 'Zitat verschachtelt'     '> a
> > b' '| a
| | b'
exact 'Horizontale Linie'       '---' '---'

# --- Code ---
exact 'Code-Block roh'          '```
*roh*
```' '*roh*
---'
exact 'Tilde-Block roh'         '~~~
*roh*
~~~' '*roh*
---'
exact 'Eingerueckter Code'      '    code
    zeile' 'code
zeile
---'

# --- Tabellen ---
exact 'Tabelle'                 '| a | b |
|---|---|
| 1 | 2 |' 'a  b
------
1  2'
exact 'Tabelle Ausrichtung'     '| l | r | c |
|:---|---:|:---:|
| a | 1 | x |
| bb | 22 | yy |' 'l    r  c
------------
a    1  x
bb  22  yy'
exact 'Tabelle Escaped Pipe'    '| a \| b | c |
|---|---|
| 1 | 2 |' 'a | b  c
----------
1      2'

# --- Umbruch ---
exact 'Harter Umbruch'          'eins  
zwei
drei' 'eins
zwei drei'
exactw 'Zeilenbreite'           'alpha beta gamma delta epsilon zeta eta theta iota' \
                               'alpha beta gamma
delta epsilon zeta
eta theta iota' 20

# --- Farben / Themes / Highlighting ---
colored 'OSC8-Hyperlink'        '[t](https://x)' '^[]8;;https://x'
colored 'Theme dark H1'         '# Titel' '^[[1;35mTitel'
colored 'Theme light H1'        '# Titel' '^[[1;34mTitel' --theme light
colored 'Fett farbig'           '**x**' '^[[1mx^[[0m'
colored 'Kursiv farbig Stern'    '*x*' '^[[3mx^[[0m'
colored 'Kursiv farbig'         '_x_' '^[[3mx^[[0m'
colored 'Strike farbig'         '~~x~~' '^[[9mx^[[0m'
colored 'Task gruen'            '- [x] a' '^[[1;32m[x]'
colored 'Syntax-Highlight'      '```python
def f():
    pass
```' '^[[1;31mdef^[[0m'
notcolored 'Highlight aus'      '```python
def f():
    pass
```' '^[[1;31mdef' --no-highlight

actual=$(printf '# A\n' | NO_COLOR=1 PMV_COLOR=1 ./pmv)
case "$actual" in
  *"$esc"*) bad 'NO_COLOR' 'keine ESC-Sequenzen' "$actual" ;;
  *) ok 'NO_COLOR' ;;
esac

if ./pmv /dev/null /dev/null >/dev/null 2>&1; then ok 'mehrere Dateien'; else bad 'mehrere Dateien' 'exit 0' 'exit != 0'; fi
if [ "$(./pmv --version)" = 'pmv 2.0.0' ]; then ok 'Version'; else bad 'Version' 'pmv 2.0.0' "$(./pmv --version)"; fi
if ./pmv --help | grep -q '^Usage: pmv'; then ok 'Hilfe'; else bad 'Hilfe' 'Usage: pmv' ''; fi

printf '\n%s Test(s) fehlgeschlagen\n' "$fail"
[ "$fail" -eq 0 ]
