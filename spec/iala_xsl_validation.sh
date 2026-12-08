#!/usr/bin/env bash
# Usage: bash spec/iala_xsl_validation.sh /absolute/path/to/mn2pdf-2.74.jar
# Run from the repository root after building xslt/iho.standard.xsl.
set -euo pipefail

jar=${1:?Path to the pinned mn2pdf JAR is required}
work=$(mktemp -d)
trap 'rm -r "$work"' EXIT
mkdir -p "$work/xslt" "$work/xslt_src"
cp Makefile "$work/"
cp xslt/iho.standard.xsl "$work/xslt/"
cp xslt_src/iala.core.xsl "$work/xslt_src/"
ln -s "$jar" "$work/mn2pdf-2.74.jar"

make -C "$work" -o xslt/iho.standard.xsl xslt/iala.xsl
sed 's@\(<xsl:variable name="color_corporate_blue">\)[^<]*@\1<xsl:value-of select="$qa_undefined_var"/>@' \
    xslt_src/iala.core.xsl > "$work/xslt_src/iala.core.xsl"
if make -C "$work" -o xslt/iho.standard.xsl -W xslt_src/iala.core.xsl xslt/iala.xsl >"$work/build.log" 2>&1; then
    echo "IALA build accepted an undefined variable" >&2
    exit 1
fi
if ! grep -F 'Could not find variable with the name of qa_undefined_var' "$work/build.log"; then
    cat "$work/build.log" >&2
    exit 1
fi
test ! -e "$work/xslt/iala.xsl"
