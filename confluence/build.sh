#!/bin/sh
# Erzeugt roadmap.html, cockpit.html und ap-seite.html aus tp-steuerung.html.
# Änderungen nur in tp-steuerung.html machen.
cd "$(dirname "$0")" || exit 1
build() {
  sed "s/<div class=\"tp27\" data-tp=\"1\"/<div class=\"tp27\" data-tp=\"$1\"/" tp-steuerung.html > "$2"
  grep -q "<div class=\"tp27\" data-tp=\"$1\"" "$2"
}
build alle roadmap.html && build cockpit cockpit.html && build ap ap-seite.html
