#!/bin/sh
# pmv-Tests: reines POSIX sh, kein Testframework noetig.
# Aufruf: sh tests/run.sh   (oder ./tests/run.sh)
set -u
cd "$(dirname "$0")/.." || exit 1

fail=0
esc=$(printf '\033')

ok()   { printf 'ok   %s\n' "$1"; }
bad()  { printf 'FAIL %s | erwartet: %s | erhalten: %s\n' "$1" "$2" "$3"; fail=$((fail + 1)); }

# Exakte Ausgabe (ohne Farben) vergleichen
exact() {
  actual=$(printf '%s\n' "$2" | ./pmv)
  if [ "$actual" = "$3" ]; then ok "$1"; else bad "$1" "$3" "$actual"; fi
}

# Teilstring in der Ausgabe suchen
contains() {
  actual=$(printf '%s\n' "$2" | ./pmv)
  case "$actual" in
    *"$3"*) ok "$1" ;;
    *) bad "$1" "$3" "$actual" ;;
  esac
}

exact 'Ueberschrift'          '# Hallo' 'Hallo'
exact 'Fett/Kursiv/Code'      "a *b* _c_ \`d\`" 'a b c d'
exact 'Doppeltfett'           '**x**' 'x'
exact 'Escapes'               "\*a\* \_b\_ \[c\] \\\\" "*a* _b_ [c] \\"
exact 'Inline-HTML entfernt'  'x <b>y</b> z' 'x y z'
exact 'Listen verschachtelt'  '- a
  - b' '* a
  * b'
exact 'Aufzaehlung'           '1. a' '1. a'
exact 'Zitat'                 '> zitat' '| zitat'
contains 'Link ohne Farben'    '[t](https://x)' 't (https://x)'
contains 'URL mit & erhalten'  '[t](https://x?a=1&b=2)' 'https://x?a=1&b=2'
contains 'Code-Block roh'      '```
*roh*
```' '*roh*'
contains 'Tabelle mit Kopf'    '| a | b |
|---|---|
| 1 | 2 |' '------'
contains 'Hz.-Linie'           '---' '---'

actual=$(printf '[t](u)\n' | PMV_COLOR=1 ./pmv | cat -v)
case "$actual" in
  *'^[]8;;u'*) ok 'OSC8-Hyperlink' ;;
  *) bad 'OSC8-Hyperlink' 'OSC8-Sequenz' "$actual" ;;
esac

actual=$(printf '# A\n' | NO_COLOR=1 PMV_COLOR=1 ./pmv)
case "$actual" in
  *"$esc"*) bad 'NO_COLOR' 'keine ESC-Sequenzen' "$actual" ;;
  *) ok 'NO_COLOR' ;;
esac

if ./pmv /dev/null /dev/null >/dev/null 2>&1; then ok 'mehrere Dateien'; else bad 'mehrere Dateien' 'exit 0' 'exit != 0'; fi

printf '\n%s Test(s) fehlgeschlagen\n' "$fail"
[ "$fail" -eq 0 ]
