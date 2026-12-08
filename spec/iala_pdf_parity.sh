#!/usr/bin/env bash
# Run from the repository root after make xslts.
# Usage: bash spec/iala_pdf_parity.sh G1199.presentation.xml TASTE_OVERRIDE MN2PDF_JAR
set -euo pipefail

xml=${1:?G1199 presentation XML is required}
override=${2:?Pinned taste override is required}
jar=${3:?mn2pdf JAR is required}
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT

render() {
    local output=$1
    shift
    if ! java -Xss5m -Xmx1024m -jar "$jar" --xml-file "$xml" \
        --pdf-file "$work/$output.pdf" "$@" >"$work/$output.log" 2>&1 ||
        ! test -s "$work/$output.pdf"; then
        cat "$work/$output.log" >&2
        return 1
    fi
    mkdir "$work/$output"
    pdftotext -layout "$work/$output.pdf" "$work/$output/text"
    pdftoppm -r 144 -png "$work/$output.pdf" "$work/$output/page"
}

render runtime --xsl-file xslt/iho.standard.xsl --xsl-file-override "$override"
render standalone --xsl-file xslt/iala.xsl
grep -qi 'VTS DIGITAL COMMUNICATIONS' "$work/standalone/text"
diff -qr "$work/runtime" "$work/standalone"
