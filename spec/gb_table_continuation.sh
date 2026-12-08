#!/usr/bin/env bash
# Usage: spec/gb_table_continuation.sh /absolute/path/to/mn2pdf-2.74.jar [FONT_PATHS_YML]
# Use the Makefile's pinned jar and a font paths manifest with SimHei for Chinese.
# XALAN_DIR can point to an existing copy of the Makefile's Xalan installation.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd)
jar=$(cd "$(dirname "${1:?Path to the pinned mn2pdf jar is required}")" && pwd)/$(basename "$1")
manifest=${2:-"$root/fonts/manifest.paths.yml"}
manifest=$(cd "$(dirname "$manifest")" && pwd)/$(basename "$manifest")
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
mkdir -p "$work/xslt" "$work/xalan"
cp "$root/Makefile" "$work/"
cp -R "$root/xslt_src" "$work/"
cp -R "${XALAN_DIR:-"$root/xalan"}/." "$work/xalan/"

# Use the current shared document machinery for a single page sequence.
# Compile the shared table templates with the GB namespace selected.
cat > "$work/xslt_src/gb-table-test.core.xsl" <<'XSL'
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:mn="https://www.metanorma.org/ns/standoc"
    xmlns:fo="http://www.w3.org/1999/XSL/Format">
  <xsl:import href="iso.international-standard.xsl"/>
  <xsl:variable name="namespace">gb</xsl:variable>
  <xsl:include href="common.table.xsl"/>
  <xsl:template match="/">
    <fo:root>
      <fo:layout-master-set>
        <fo:simple-page-master master-name="fixture" page-height="297mm"
            page-width="210mm" margin="20mm">
          <fo:region-body/>
        </fo:simple-page-master>
      </fo:layout-master-set>
      <fo:page-sequence master-reference="fixture">
        <fo:flow flow-name="xsl-region-body">
          <fo:block><xsl:apply-templates select="//mn:table"/></fo:block>
        </fo:flow>
      </fo:page-sequence>
    </fo:root>
  </xsl:template>
</xsl:stylesheet>
XSL

cd "$work"
make xslt/iso.international-standard.xsl xslt/gb-table-test.xsl

render() {
    local lang=$1 title=$2 continued=$3 caption=$4 row
    {
        cat <<XML
<metanorma xmlns="https://www.metanorma.org/ns/standoc">
  <bibdata><language>$lang</language></bibdata>
  <localized-strings>
    <localized-string key="continued" language="$lang">$continued</localized-string>
  </localized-strings>
  <sections><clause id="fixture"><table id="table1">
    <fmt-name>$title</fmt-name>
    <colgroup><col width="50%"/><col width="50%"/></colgroup>
    <thead><tr><th><p>Fixture header</p></th><th><p>Value</p></th></tr></thead>
    <tbody>
XML
        for ((row = 1; row <= 100; row++)); do
            printf '<tr><td><p>Row %d</p></td><td><p>Value %d</p></td></tr>\n' "$row" "$row"
        done
        printf '%s\n' '</tbody></table></clause></sections></metanorma>'
    } > "$lang.presentation.xml"

    if ! java -Djava.awt.headless=true -Xss5m -Xmx1024m -jar "$jar" --xml-file "$lang.presentation.xml" \
        --xsl-file xslt/gb-table-test.xsl --pdf-file "$lang.pdf" \
        --font-manifest "$manifest" > "$lang.log" 2>&1 || ! test -s "$lang.pdf"; then
        cat "$lang.log" >&2
        if test -s "$lang.pdf.err"; then
            cat "$lang.pdf.err" >&2
        fi
        return 1
    fi
    pdftotext -f 2 -l 2 -layout "$lang.pdf" "$lang-page-2.txt"
    if ! grep -Fx "$caption" < <(sed 's/^[[:blank:]]*//; s/[[:blank:]]*$//' "$lang-page-2.txt") ||
        ! grep -F 'Fixture header' "$lang-page-2.txt"; then
        printf 'Expected %s and the repeated header on page 2 (%s).\n' "$caption" "$lang" >&2
        cat "$lang-page-2.txt" >&2
        return 1
    fi
}

render zh '表 1　测试标题' '续' '表 1（续）'
render en 'Table 1 — Fixture title' 'continued' 'Table 1 (continued)'
