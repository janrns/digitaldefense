#!/bin/sh
# Erzeugt roadmap.html aus tp-steuerung.html. Änderungen nur in tp-steuerung.html machen.
cd "$(dirname "$0")" || exit 1
sed 's/<div class="tp27" data-tp="1"/<div class="tp27" data-tp="alle"/' tp-steuerung.html > roadmap.html
grep -q '<div class="tp27" data-tp="alle"' roadmap.html
