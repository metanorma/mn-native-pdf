<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
											xmlns:fo="http://www.w3.org/1999/XSL/Format"
											xmlns:mn="https://www.metanorma.org/ns/standoc" 
											xmlns:mnx="https://www.metanorma.org/ns/xslt" 
											xmlns:mathml="http://www.w3.org/1998/Math/MathML" 
											xmlns:xalan="http://xml.apache.org/xalan"  
											xmlns:fox="http://xmlgraphics.apache.org/fop/extensions" 
											xmlns:redirect="http://xml.apache.org/xalan/redirect"
											xmlns:java="http://xml.apache.org/xalan/java"
											exclude-result-prefixes="java redirect"
											extension-element-prefixes="redirect"
											version="1.0">
	
	<xsl:attribute-set name="bibliography-title-style">
		<xsl:if test="$namespace = 'bsi'">
			<xsl:attribute name="font-size">13pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-top">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">36pt</xsl:attribute>
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">36pt</xsl:attribute>
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-top">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">30pt</xsl:attribute>
			<xsl:attribute name="keep-with-next">always</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:attribute name="font-size">14pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">18pt</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'nist-cswp' or $namespace = 'nist-sp'">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">left</xsl:attribute>
			<xsl:attribute name="margin-left">1mm</xsl:attribute>
			<xsl:attribute name="padding-top">0.3mm</xsl:attribute>
			<xsl:attribute name="margin-top">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">0pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:attribute name="margin-left">-15mm</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
			<xsl:attribute name="font-size">22pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">16pt</xsl:attribute>
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="line-height">125%</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set>
	
	<xsl:template name="refine_bibliography-title-style">
		<xsl:if test="$namespace = 'iso'">
			<xsl:variable name="layoutVersion">
				<xsl:call-template name="getVariable"><xsl:with-param name="variable">layoutVersion</xsl:with-param></xsl:call-template>
			</xsl:variable>
			<xsl:if test="$layoutVersion = '1972' or $layoutVersion = '1979' or $layoutVersion = '1987' or $layoutVersion = '1989'">
				<xsl:attribute name="font-size">14pt</xsl:attribute>
				<xsl:attribute name="span">all</xsl:attribute>
			</xsl:if>
			<xsl:if test="$layoutVersion != '2024'">
				<xsl:attribute name="margin-top">6pt</xsl:attribute>
				<xsl:attribute name="margin-bottom">36pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
			<xsl:variable name="doctype" select="$variables/mnx:doc[@num = $num]/doctype"/>
			<xsl:if test="$doctype = 'implementers-guide'">
				<xsl:attribute name="text-align">left</xsl:attribute>
				<xsl:attribute name="font-size">12pt</xsl:attribute>
				<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<!-- bibitem in Normative References (references/@normative="true") -->
	<xsl:attribute-set name="bibitem-normative-style">
		<xsl:if test="$namespace = 'bipm'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="start-indent">25mm</xsl:attribute>
			<xsl:attribute name="text-indent">-25mm</xsl:attribute>
			<xsl:attribute name="line-height">115%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'bsi' or $namespace = 'pas'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csa'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="start-indent">12mm</xsl:attribute>
			<xsl:attribute name="text-indent">-12mm</xsl:attribute>
			<xsl:attribute name="line-height">145%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csd'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'gb'">
			<xsl:attribute name="font-size">11pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="text-indent">-11.7mm</xsl:attribute>
			<xsl:attribute name="margin-left">11.7mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="margin-top">5pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">10pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="margin-top">12pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">14mm</xsl:attribute>
			<xsl:attribute name="text-indent">-14mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jcgm'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jis'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
			<xsl:attribute name="start-indent">6mm</xsl:attribute>
			<xsl:attribute name="text-indent">-6mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'm3d'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="text-indent">-11.7mm</xsl:attribute>
			<xsl:attribute name="margin-left">11.7mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'mpfd'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="text-indent">-11.7mm</xsl:attribute>
			<xsl:attribute name="margin-left">11.7mm</xsl:attribute>
		</xsl:if>
		
		<xsl:if test="$namespace = 'nist-sp'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">12mm</xsl:attribute>
			<xsl:attribute name="text-indent">-12mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ogc'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="start-indent">25mm</xsl:attribute>
			<xsl:attribute name="text-indent">-25mm</xsl:attribute>
			<xsl:attribute name="line-height">115%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ogc-white-paper'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="start-indent">12mm</xsl:attribute>
			<xsl:attribute name="text-indent">-12mm</xsl:attribute>
			<xsl:attribute name="line-height">115%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'plateau'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
			<xsl:attribute name="start-indent">6mm</xsl:attribute>
			<xsl:attribute name="text-indent">-6mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'unece' or $namespace = 'unece-rec'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">14mm</xsl:attribute>
			<xsl:attribute name="text-indent">-14mm</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- bibitem-normative-style -->
	
	<xsl:template name="refine_bibitem-normative-style">
		<xsl:if test="$namespace = 'iso'">
			<xsl:variable name="layoutVersion">
				<xsl:call-template name="getVariable"><xsl:with-param name="variable">layoutVersion</xsl:with-param></xsl:call-template>
			</xsl:variable>
			<xsl:if test="$layoutVersion = '2024'">
				<xsl:attribute name="margin-bottom">8pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<!-- bibitem in Normative References (references/@normative="true"), renders as list -->
	<xsl:attribute-set name="bibitem-normative-list-style">
		<xsl:attribute name="provisional-distance-between-starts">12mm</xsl:attribute>
		<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		<xsl:if test="$namespace = 'bipm'">
			<xsl:attribute name="provisional-distance-between-starts">13mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csd'">
			
		</xsl:if>
		<xsl:if test="$namespace = 'gb'">
			<xsl:attribute name="font-size">11pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="margin-top">5pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">14pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
			<!-- <xsl:attribute name="line-height">115%</xsl:attribute> -->
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jcgm'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'nist-cswp'">
			
		</xsl:if>
		<xsl:if test="$namespace = 'ogc'">
			
			<xsl:attribute name="provisional-distance-between-starts">13mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ogc-white-paper'">
			
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:attribute name="margin-bottom">4pt</xsl:attribute>
			<xsl:attribute name="provisional-distance-between-starts">8mm</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- bibitem-normative-list-style -->
	
	<xsl:template name="refine_bibitem-normative-list-style">
		<xsl:if test="$namespace = 'iho'">
			<xsl:if test="ancestor::mn:references[@normative = 'true']">
				<xsl:attribute name="role">SKIP</xsl:attribute>
			</xsl:if>
			<xsl:variable name="docidentifier">
				<xsl:apply-templates select="mn:biblio-tag">
					<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
				</xsl:apply-templates>
			</xsl:variable>
			<xsl:attribute name="provisional-distance-between-starts">
				<xsl:choose>
					<xsl:when test="string-length($docidentifier) = 0">0mm</xsl:when>
					<xsl:when test="string-length($docidentifier) &gt; 19">46.5mm</xsl:when>
					<xsl:when test="string-length($docidentifier) &gt; 10">37mm</xsl:when>
					<xsl:otherwise>24.5mm</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
		</xsl:if>
	</xsl:template>
	
	<xsl:attribute-set name="bibitem-non-normative-style">
		<xsl:if test="$namespace = 'bsi' or $namespace = 'pas'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csa'">
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="line-height">145%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'nist-sp'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">12mm</xsl:attribute>
			<xsl:attribute name="text-indent">-12mm</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- bibitem-non-normative-style -->
	
	<xsl:template name="refine_bibitem-non-normative-style">
	</xsl:template>
	
	<!-- bibitem in bibliography section (references/@normative="false"), renders as list -->
	<xsl:attribute-set name="bibitem-non-normative-list-style">
		<xsl:attribute name="provisional-distance-between-starts">12mm</xsl:attribute>
		<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		<xsl:if test="$namespace = 'bipm'">
			<xsl:attribute name="provisional-distance-between-starts">13mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'bsi' or $namespace = 'pas'">
			<xsl:attribute name="provisional-distance-between-starts">10mm</xsl:attribute>
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
			<xsl:attribute name="line-height">1.4</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csd'">
		</xsl:if>
		<xsl:if test="$namespace = 'gb'">
			<xsl:attribute name="font-size">11pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="margin-top">5pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">14pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="provisional-distance-between-starts">9.5mm</xsl:attribute>
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
			<xsl:attribute name="line-height">115%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jcgm'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'nist-cswp'">
		</xsl:if>
		<xsl:if test="$namespace = 'ogc'">
			<xsl:attribute name="provisional-distance-between-starts">13mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ogc-white-paper'">
		</xsl:if>
		<xsl:if test="$namespace = 'plateau'">
			<xsl:attribute name="provisional-distance-between-starts">9.5mm</xsl:attribute>
			<xsl:attribute name="margin-bottom">2pt</xsl:attribute>
			<xsl:attribute name="line-height">1.5</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:attribute name="margin-bottom">4pt</xsl:attribute>
			<xsl:attribute name="provisional-distance-between-starts">8mm</xsl:attribute>
			<xsl:attribute name="role">SKIP</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- bibitem-non-normative-list-style -->
	
	<xsl:template name="refine_bibitem-non-normative-list-style">
		<xsl:if test="$namespace = 'ieee'">
			<xsl:variable name="bibitem_label">
				<xsl:apply-templates select="mn:biblio-tag">
					<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
				</xsl:apply-templates>
			</xsl:variable>
			<xsl:if test="string-length(normalize-space($bibitem_label)) &gt; 5">
				<xsl:attribute name="provisional-distance-between-starts">12mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:variable name="bibitems_bibliotag_num_only">
				<xsl:for-each select="following-sibling::mn:bibitem[not(@hidden='true')]/mn:biblio-tag">
					<xsl:copy>
						<xsl:apply-templates select=".">
							<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
						</xsl:apply-templates>
					</xsl:copy>
				</xsl:for-each>
			</xsl:variable>
			<xsl:variable name="bibitems_bibliotag">				
				<xsl:copy-of select="xalan:nodeset($bibitems_bibliotag_num_only)/mn:biblio-tag[normalize-space(translate(., '[]1234567890', '')) = '']"/>
				<xsl:if test="not(xalan:nodeset($bibitems_bibliotag_num_only)/mn:biblio-tag[normalize-space(translate(., '[]1234567890', '')) = ''])">
					<mn:biblio-tag>
						<xsl:apply-templates select="mn:biblio-tag">
							<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
						</xsl:apply-templates>
					</mn:biblio-tag>
				</xsl:if>
			</xsl:variable>
			<!-- <xsl:copy-of select="$bibitems_bibliotag"/> -->
			<xsl:variable name="last_bibitem_bibliotag" select="xalan:nodeset($bibitems_bibliotag)/mn:biblio-tag[normalize-space(translate(., '[]1234567890', '')) = ''][last()]"/>
			<xsl:variable name="last_bibitem_bibliotag_number_length" select="string-length(translate($last_bibitem_bibliotag, '[] ', ''))"/>
			<xsl:if test="$last_bibitem_bibliotag_number_length &gt; 1">
				<xsl:attribute name="provisional-distance-between-starts">
					<!-- if biblio-tag is number, i.e. [1], [10] -->
					<xsl:choose>
						<xsl:when test="$last_bibitem_bibliotag_number_length = 2">9.2mm</xsl:when>
						<xsl:when test="$last_bibitem_bibliotag_number_length &gt;= 3">11mm</xsl:when>
					</xsl:choose>
				</xsl:attribute>
			</xsl:if>
			<xsl:if test="$last_bibitem_bibliotag_number_length = 0">
				<!-- <biblio-tag>[PDF Declarations]</biblio-tag> -->
				<xsl:attribute name="provisional-distance-between-starts">0mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<xsl:attribute-set name="bibitem-non-normative-list-item-style">
		<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
		<xsl:if test="$namespace = 'bipm'">
		</xsl:if>
		<xsl:if test="$namespace = 'bsi' or $namespace = 'pas'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csd'">
		</xsl:if>
		<xsl:if test="$namespace = 'gb'">
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="margin-top">5pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">14pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jcgm'">
			<xsl:attribute name="margin-bottom">6pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'nist-cswp'">
		</xsl:if>
		<xsl:if test="$namespace = 'ogc'">
		</xsl:if>
		<xsl:if test="$namespace = 'ogc-white-paper'">
		</xsl:if>
		<xsl:if test="$namespace = 'rsd'">
			<xsl:attribute name="margin-bottom">4pt</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set>
	
	<xsl:template name="refine_bibitem-non-normative-list-item-style">
		<xsl:if test="$namespace = 'iso'">
			<xsl:variable name="layoutVersion">
				<xsl:call-template name="getVariable"><xsl:with-param name="variable">layoutVersion</xsl:with-param></xsl:call-template>
			</xsl:variable>
			<xsl:if test="$layoutVersion = '2024'">
				<xsl:attribute name="margin-bottom">8pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<!-- bibitem in bibliography section (references/@normative="false"), list body -->
	<xsl:attribute-set name="bibitem-normative-list-body-style">
		<xsl:if test="$namespace = 'gb'">
			<xsl:attribute name="text-align">justify</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="line-height-shift-adjustment">disregard-shifts</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">14mm</xsl:attribute>
			<xsl:attribute name="text-indent">-14mm</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set>
	
	<xsl:template name="refine_bibitem-normative-list-body-style">
	</xsl:template>
	
	<xsl:attribute-set name="bibitem-non-normative-list-body-style">
		<xsl:if test="$namespace = 'gb'">
			<xsl:attribute name="text-align">justify</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="line-height-shift-adjustment">disregard-shifts</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'itu'">
			<xsl:attribute name="margin-top">6pt</xsl:attribute>
			<xsl:attribute name="margin-left">14mm</xsl:attribute>
			<xsl:attribute name="text-indent">-14mm</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'm3d'">
			<xsl:attribute name="text-align">justify</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- bibitem-non-normative-list-body-style -->
	
	<xsl:template name="refine_bibitem-non-normative-list-body-style">
	</xsl:template>
	
	<xsl:attribute-set name="references-non-normative-style">
		<xsl:if test="$namespace = 'bipm'">
			<xsl:attribute name="line-height">120%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csa'">
			<xsl:attribute name="line-height">145%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
			<xsl:attribute name="role">Sect</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ogc' or $namespace = 'ogc-white-paper'">
			<xsl:attribute name="line-height">120%</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- references-non-normative-style -->
	
	<xsl:template name="refine_references-non-normative-style">
	</xsl:template>
	
	<!-- ======================= -->
	<!-- Bibliography rendering -->
	<!-- ======================= -->
	
	<!-- ========================================================== -->
	<!-- Reference sections (Normative References and Bibliography) -->
	<!-- ========================================================== -->
	<xsl:template match="mn:references[@hidden='true']" priority="3"/>
	<xsl:template match="mn:bibitem[@hidden='true']" priority="3">
		<xsl:param name="skip" select="normalize-space(preceding-sibling::*[1][self::mn:bibitem] and 1 = 1)"/>
		<xsl:if test="$namespace = 'iso'">
			<xsl:if test="ancestor::mn:references[not(@normative='true')] or preceding-sibling::mn:references[1][not(@normative='true')]">
				<xsl:apply-templates select="following-sibling::*[1][self::mn:bibitem]">
					<xsl:with-param name="skip" select="$skip"/>
				</xsl:apply-templates>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	<!-- don't display bibitem with @id starts with '_hidden', that was introduced for references integrity -->
	<xsl:template match="mn:bibitem[starts-with(@id, 'hidden_bibitem_')]" priority="3"/>
	
	<!-- Normative references -->
	<xsl:template match="mn:references[@normative='true']" priority="2">
		
		<xsl:if test="$namespace = 'nist-sp' or $namespace = 'nist-cswp'">
			<xsl:if test="not(ancestor::mn:annex)">
				<fo:block break-after="page"/>
			</xsl:if>
		</xsl:if>
		
		<xsl:call-template name="setNamedDestination"/>
		<fo:block id="{@id}" role="Sect">
		
			<xsl:choose>
				<xsl:when test="$namespace = 'iho'">
					<xsl:copy-of select="@role"/>
					<xsl:call-template name="addTagElementT"/>
					<xsl:apply-templates select="mn:fmt-title"/>
					<fo:block role="L">
						<xsl:apply-templates select="node()[not(self::mn:fmt-title)]"/>
					</fo:block>
				</xsl:when>
				<xsl:otherwise>
					<xsl:apply-templates />
				</xsl:otherwise>
			</xsl:choose>
			
			<xsl:if test="$namespace = 'jis'">
				<!-- render footnotes after references -->
				<xsl:apply-templates select=".//mn:fn[generate-id(.)=generate-id(key('kfn',@reference)[1])]" mode="fn_after_element">
					<xsl:with-param name="ancestor">references</xsl:with-param>
				</xsl:apply-templates>
			</xsl:if>
		</fo:block>
	</xsl:template>
	
	<!-- Bibliography (non-normative references) -->
	<xsl:template match="mn:references">
		<xsl:if test="not(ancestor::mn:annex)">
			<xsl:choose>
				<xsl:when test="$namespace = 'bsi' or $namespace = 'pas' or $namespace = 'ieee' or $namespace = 'iho' or $namespace = 'nist-cswp' or $namespace = 'nist-sp' or $namespace = 'unece' or $namespace = 'unece-rec'"></xsl:when>
				<xsl:when test="$namespace = 'jis'">
					<xsl:choose>
						<xsl:when test="following-sibling::mn:references or preceding-sibling::mn:references"></xsl:when>
						<xsl:otherwise>
							<fo:block break-after="page"/>
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<fo:block break-after="page"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:if>
		
		<!-- <xsl:if test="ancestor::mn:annex">
			<xsl:if test="$namespace = 'csa' or $namespace = 'csd' or $namespace = 'gb' or $namespace = 'iec' or $namespace = 'iso' or $namespace = 'itu'">
				<fo:block break-after="page"/>
			</xsl:if>
		</xsl:if> -->
		
		<xsl:call-template name="setNamedDestination"/>
		<fo:block id="{@id}"/>
		
		<xsl:apply-templates select="mn:fmt-title[@columns = 1]"/>
		
		<fo:block xsl:use-attribute-sets="references-non-normative-style">
			<xsl:call-template name="refine_references-non-normative-style"/>
			<xsl:copy-of select="@role"/>
			<xsl:call-template name="addTagElementT"/>
			
			<xsl:apply-templates select="node()[not(self::mn:fmt-title and @columns = 1)]" />
			
			<xsl:if test="$namespace = 'jis'">
				<!-- render footnotes after references -->
				<xsl:apply-templates select=".//mn:fn[generate-id(.)=generate-id(key('kfn',@reference)[1])]" mode="fn_after_element">
					<xsl:with-param name="ancestor">references</xsl:with-param>
				</xsl:apply-templates>
			</xsl:if>
		</fo:block>
		
		<xsl:if test="$namespace = 'gb' or $namespace = 'm3d'">
			<!-- horizontal line -->
			<fo:block-container text-align="center">
				<fo:block-container margin-left="63mm" width="42mm" border-bottom="2pt solid black">
					<fo:block>&#xA0;</fo:block>
				</fo:block-container>
			</fo:block-container>
		</xsl:if>
		
		<xsl:if test="$namespace = 'iec'">
			<!-- horizontal line -->
			<fo:block-container text-align="center" margin-top="10mm">
				<fo:block>_____________</fo:block>
			</fo:block-container>
		</xsl:if>
	</xsl:template> <!-- references -->
	
	
	
	<xsl:template match="mn:bibitem">
		<xsl:call-template name="bibitem"/>
	</xsl:template>
	
	<!-- Normative references -->
	<xsl:template match="mn:references[@normative='true']/mn:bibitem" name="bibitem" priority="2">
		<xsl:param name="skip" select="normalize-space(preceding-sibling::*[1][self::mn:bibitem] and 1 = 1)"/> <!-- current bibiitem is non-first -->
		<xsl:choose>
			<xsl:when test="$namespace = 'iho' or $namespace = 'nist-cswp'">
				<xsl:call-template name="setNamedDestination"/>
				<fo:list-block id="{@id}" xsl:use-attribute-sets="bibitem-normative-list-style">
				
					<xsl:call-template name="refine_bibitem-normative-list-style"/>
					
					<xsl:variable name="docidentifier">
						<xsl:apply-templates select="mn:biblio-tag">
							<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
						</xsl:apply-templates>
					</xsl:variable>
					
					<fo:list-item>
						<fo:list-item-label end-indent="label-end()">
							<fo:block role="SKIP">
								<fo:inline role="SKIP">
									<xsl:copy-of select="$docidentifier"/>
								</fo:inline>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body start-indent="body-start()">
							<fo:block xsl:use-attribute-sets="bibitem-normative-list-body-style">
								<xsl:call-template name="refine_bibitem-normative-list-body-style"/>
								<xsl:call-template name="processBibitem">
									<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
								</xsl:call-template>
							</fo:block>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
			</xsl:when>
			
			<xsl:when test="$namespace = 'jis'">
				<xsl:call-template name="setNamedDestination"/>
				<fo:block-container margin-left="6mm" role="SKIP">
					<fo:block-container margin-left="0mm" role="SKIP">
						<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-normative-style">
							<xsl:call-template name="refine_bibitem-normative-style"/>
							<xsl:call-template name="processBibitem"/>
						</fo:block>
					</fo:block-container>
				</fo:block-container>
			</xsl:when>
			
			<xsl:when test="$namespace = 'itu'">
				<xsl:choose>
					<xsl:when test="$skip = 'true'"><!-- skip bibitem --></xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="setNamedDestination"/>
						<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-normative-style">
							<xsl:call-template name="refine_bibitem-normative-style"/>
							<xsl:call-template name="processBibitem"/>
						</fo:block>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			
			<xsl:otherwise>
				<xsl:call-template name="setNamedDestination"/>
				<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-normative-style">
					<xsl:call-template name="refine_bibitem-normative-style"/>
					
					<xsl:call-template name="processBibitem"/>
				</fo:block>
				<xsl:if test="$namespace = 'iso' or $namespace = 'rsd'">
					<!-- for tags structure, see https://github.com/metanorma/metanorma-standoc/issues/1140#issuecomment-3831538094 -->
					<xsl:call-template name="processFormattedrefNotes"/>
				</xsl:if>
			</xsl:otherwise>
		</xsl:choose>

	</xsl:template> <!-- bibitem -->
	
	
	<xsl:if test="$namespace = 'iso'">
	<!-- start list for bibitem sequence -->
	<xsl:template match="mn:references[not(@normative='true')]/mn:bibitem[1]" priority="4">
		<xsl:variable name="list_items">
			<xsl:call-template name="insertListItem_Bibitem"/>
		</xsl:variable>
		<xsl:if test="normalize-space($list_items) != ''">
			<fo:list-block xsl:use-attribute-sets="bibitem-non-normative-list-style">
				<xsl:call-template name="refine_bibitem-non-normative-list-style"/>
				<xsl:copy-of select="$list_items"/>
			</fo:list-block>
		</xsl:if>
	</xsl:template>
	</xsl:if>
	
	<!-- Bibliography (non-normative references) -->
	<xsl:template match="mn:references[not(@normative='true')]/mn:bibitem" name="bibitem_non_normative" priority="2">
		<xsl:param name="skip" select="normalize-space(preceding-sibling::*[not(self::mn:note)][1][self::mn:bibitem] and 1 = 1)"/> <!-- current bibiitem is non-first -->
		<xsl:choose>
			<xsl:when test="$namespace = 'bipm'">
				<!-- start BIPM bibitem processing -->
				<xsl:call-template name="setNamedDestination"/>
				<fo:list-block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-list-style">
					<xsl:call-template name="refine_bibitem-non-normative-list-style"/>
					<fo:list-item>
						<fo:list-item-label end-indent="label-end()">
							<fo:block>
								<fo:inline>
									<xsl:apply-templates select="mn:biblio-tag">
										<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
									</xsl:apply-templates>
								</fo:inline>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body start-indent="body-start()">
							<fo:block>
								<xsl:call-template name="processBibitem">
									<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
								</xsl:call-template>
							</fo:block>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
				<!-- END BIPM bibitem processing -->
			</xsl:when>
			
			<xsl:when test="$namespace = 'csa'">
				<!-- start CSA bibitem processing -->
				<xsl:call-template name="setNamedDestination"/>
				<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-style">
					<xsl:call-template name="refine_bibitem-non-normative-style"/>
					<xsl:apply-templates select="mn:biblio-tag"/>
					<xsl:apply-templates select="mn:formattedref"/>
				</fo:block>
				<xsl:call-template name="processFormattedrefNotes"/>
				<!-- END CSA bibitem processing -->
			</xsl:when>
		
			<xsl:when test="$namespace = 'iho' or $namespace = 'nist-cswp'">
				<xsl:call-template name="bibitem"/>
			</xsl:when>
			
			<xsl:when test="$namespace = 'itu'">
				<xsl:choose>
					<xsl:when test="$skip = 'true'"><!-- skip bibitem --></xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="setNamedDestination"/>
						<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-style">
							<xsl:call-template name="refine_bibitem-non-normative-style"/>
							<xsl:call-template name="processBibitem"/>
						</fo:block>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			
			<xsl:when test="$namespace = 'nist-sp' or $namespace = 'unece' or $namespace = 'unece-rec'">
				<xsl:call-template name="setNamedDestination"/>
				<fo:block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-style">
					<xsl:call-template name="refine_bibitem-non-normative-style"/>
					<xsl:call-template name="processBibitem"/>
				</fo:block>
			</xsl:when>
			
			<xsl:when test="$namespace = 'rsd'">
				<xsl:call-template name="setNamedDestination"/>
				<!-- continue from <xsl:template match="mn:references[not(@normative='true')]" priority="3"> -->
				<fo:list-block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-list-style">
					<xsl:call-template name="refine_bibitem-non-normative-list-style"/>
					<xsl:variable name="biblio_tag_first_part">
						<xsl:apply-templates select="mn:biblio-tag">
							<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
						</xsl:apply-templates>
					</xsl:variable>
					<fo:list-item>
						<fo:list-item-label end-indent="label-end()">
							<fo:block role="SKIP">
								<!-- if biblio-tag is number -->
								<xsl:if test="normalize-space(translate($biblio_tag_first_part, '[] 1234567890', '')) = ''">
									<xsl:value-of select="$biblio_tag_first_part"/>
								</xsl:if>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body start-indent="body-start()">
							<fo:block>
								<!-- if biblio-tag isn't number -->
								<xsl:if test="normalize-space(translate($biblio_tag_first_part, '[] 1234567890', '')) != ''">
									<xsl:attribute name="margin-left">8mm</xsl:attribute>
									<xsl:attribute name="text-indent">-8mm</xsl:attribute>
									<!-- <xsl:if test="not(contains($biblio_tag_first_part, '['))">[</xsl:if> -->
									<xsl:value-of select="$biblio_tag_first_part"/>
									<!-- <xsl:if test="not(contains($biblio_tag_first_part, '['))">]</xsl:if> -->
									<xsl:text>&#xa0;</xsl:text>
								</xsl:if>
								<xsl:apply-templates select="mn:biblio-tag">
									<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
								</xsl:apply-templates>
								<xsl:apply-templates select="mn:formattedref"/>
							</fo:block>
							<xsl:call-template name="processFormattedrefNotes"/>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
				 <!-- rsd -->
			</xsl:when>
			
			<xsl:when test="$namespace = 'iso'">
				<xsl:choose>
					<xsl:when test="$skip = 'true'"><!-- skip bibitem --></xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="insertListItem_Bibitem"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:when>
			
			<xsl:otherwise> <!-- $namespace = 'csd' or $namespace = 'gb' or $namespace = 'iec' or $namespace = 'ieee' or $namespace = 'iso' or $namespace = 'jcgm' or $namespace = 'm3d' or 
			$namespace = 'mpfd' or $namespace = 'ogc' or $namespace = 'ogc-white-paper' -->
				<!-- Example: [1] ISO 9:1995, Information and documentation – Transliteration of Cyrillic characters into Latin characters – Slavic and non-Slavic languages -->	
				<xsl:call-template name="setNamedDestination"/>
				<fo:list-block id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-list-style">
					<xsl:call-template name="refine_bibitem-non-normative-list-style"/>
					
					<fo:list-item>
						<fo:list-item-label end-indent="label-end()">
							<fo:block role="SKIP" id="__internal_layout__bibitem_{@id}_{generate-id()}">
								<fo:inline role="SKIP">
									<xsl:if test="$namespace = 'ieee'">
										<xsl:if test="($current_template = 'whitepaper' or $current_template = 'icap-whitepaper' or $current_template = 'industry-connection-report')">
											<xsl:attribute name="color"><xsl:value-of select="$color_blue"/></xsl:attribute>
										</xsl:if>
									</xsl:if>
									<xsl:apply-templates select="mn:biblio-tag">
										<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
									</xsl:apply-templates>
								</fo:inline>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body start-indent="body-start()">
							<fo:block xsl:use-attribute-sets="bibitem-non-normative-list-body-style" role="SKIP">
								<xsl:call-template name="refine_bibitem-non-normative-list-body-style"/>
								<xsl:call-template name="processBibitem">
									<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
								</xsl:call-template>
							</fo:block>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
			</xsl:otherwise>
		</xsl:choose>
		
	</xsl:template> <!-- references[not(@normative='true')]/bibitem -->
	
	
	<!-- commented 2026-08-06: from https://github.com/metanorma/metanorma-standoc/issues/1140:
			Presentation XML will no longer contain notes following bibitem, those notes will have been moved in Presentation XML to inside bibitem, and then duplicated to inside formattedref. -->
	<!-- bibitem's notes will be processing in 'processBibitemFollowingNotes' -->
	<!-- <xsl:template match="mn:references/mn:note" priority="2"/>--> <!-- [not(@normative='true')] -->
	
	<xsl:template name="insertListItem_Bibitem">
		<xsl:choose>
			<xsl:when test="@hidden = 'true'"><!-- skip --></xsl:when>
			<xsl:otherwise>
				<xsl:call-template name="setNamedDestination"/>
				<fo:list-item id="{@id}" xsl:use-attribute-sets="bibitem-non-normative-list-item-style">
					<xsl:call-template name="refine_bibitem-non-normative-list-item-style"/>
					
					<fo:list-item-label end-indent="label-end()">
						<fo:block role="SKIP">
							<fo:inline role="SKIP">
								<xsl:apply-templates select="mn:biblio-tag">
									<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
								</xsl:apply-templates>
							</fo:inline>
						</fo:block>
					</fo:list-item-label>
					<fo:list-item-body start-indent="body-start()">
						<fo:block xsl:use-attribute-sets="bibitem-non-normative-list-body-style"> <!-- role="SKIP" -->
							<xsl:call-template name="refine_bibitem-non-normative-list-body-style"/>
							<xsl:call-template name="processBibitem">
								<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
							</xsl:call-template>
						</fo:block>
						<xsl:call-template name="processFormattedrefNotes"/>
					</fo:list-item-body>
				</fo:list-item>
			</xsl:otherwise>
		</xsl:choose>
		<xsl:apply-templates select="following-sibling::*[self::mn:bibitem][1]">
			<xsl:with-param name="skip">false</xsl:with-param>
		</xsl:apply-templates>
	</xsl:template>
	
	<xsl:template name="processBibitem">
		<xsl:param name="biblio_tag_part">both</xsl:param>
		
		<xsl:choose>
			
			<xsl:when test="$namespace ='itu'">
				<!-- start ITU bibitem processing -->
				<!-- Example: [ITU-T A.23]	ITU-T A.23, Recommendation ITU-T A.23, Annex A (2014), Guide for ITU-T and ISO/IEC JTC 1 cooperation. -->
				<xsl:variable name="num" select="number(java:org.metanorma.fop.global.Variables.getVariable('num'))"/>
				<xsl:variable name="doctype" select="$variables/mnx:doc[@num = $num]/doctype"/>
				<xsl:if test="$doctype = 'implementers-guide'">
					<xsl:attribute name="margin-left">0mm</xsl:attribute>
					<xsl:attribute name="text-indent">0mm</xsl:attribute>
				</xsl:if>
				
				<xsl:variable name="docidentifier_metanorma_ordinal" select="normalize-space(mn:docidentifier[@type = 'metanorma-ordinal'])"/>
				
				<xsl:variable name="bibitem_label">
					<xsl:apply-templates select="mn:biblio-tag">
						<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
					</xsl:apply-templates>
				</xsl:variable>
				
				<xsl:variable name="bibitem_body">
					<xsl:apply-templates select="mn:biblio-tag">
						<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
					</xsl:apply-templates>
					<xsl:apply-templates select="mn:formattedref"/>
					<xsl:call-template name="processFormattedrefNotes"/>
				</xsl:variable>
				
				<xsl:choose>
					<xsl:when test="$doctype = 'implementers-guide'">
						<fo:table width="100%" table-layout="fixed">
							<fo:table-column column-width="20%"/>
							<fo:table-column column-width="80%"/>
							<fo:table-body>
								<fo:table-row>
									<fo:table-cell><fo:block role="SKIP"><xsl:value-of select="$bibitem_label"/></fo:block></fo:table-cell>
									<fo:table-cell><fo:block role="SKIP"><xsl:copy-of select="$bibitem_body"/></fo:block></fo:table-cell>
								</fo:table-row>
							</fo:table-body>
						</fo:table>
					</xsl:when> <!-- $doctype = 'implementers-guide' -->
					<xsl:when test="$bibitem_label != $docidentifier_metanorma_ordinal">
						<xsl:attribute name="margin-left">14mm</xsl:attribute>
						<xsl:attribute name="text-indent">-14mm</xsl:attribute>
						<xsl:copy-of select="$bibitem_label"/>
						<xsl:copy-of select="$bibitem_body"/>
					</xsl:when>
					<xsl:otherwise>
						<fo:list-block provisional-distance-between-starts="14mm">
							<fo:list-item>
								<fo:list-item-label end-indent="label-end()">
									<fo:block>
										<xsl:value-of select="$bibitem_label"/>
									</fo:block>
								</fo:list-item-label>
								<fo:list-item-body start-indent="body-start()">
									<fo:block>
										<xsl:copy-of select="$bibitem_body"/>
									</fo:block>
								</fo:list-item-body>
							</fo:list-item>
						</fo:list-block>
					</xsl:otherwise>
				</xsl:choose>
				<!-- end ITU bibitem processing -->
			</xsl:when>
			
			<xsl:when test="$namespace = 'jis'">
				<xsl:if test=".//mn:fn">
					<xsl:attribute name="line-height-shift-adjustment">disregard-shifts</xsl:attribute>
				</xsl:if>
				<fo:inline font-weight="bold">
					<xsl:if test="not($vertical_layout = 'true')">
						<xsl:attribute name="font-family">Times New Roman</xsl:attribute>
					</xsl:if>
					<xsl:apply-templates select="mn:biblio-tag">
						<xsl:with-param name="biblio_tag_part" select="$biblio_tag_part"/>
					</xsl:apply-templates>
				</fo:inline>
				<xsl:apply-templates select="mn:formattedref"/>
				<xsl:call-template name="processFormattedrefNotes"/>
			</xsl:when>

			<xsl:when test="$namespace = 'nist-sp'">
				<!-- start NIST SP bibitem processing -->
				<xsl:variable name="docidentifier">
					<xsl:apply-templates select="mn:biblio-tag">
						<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
					</xsl:apply-templates>
				</xsl:variable>
				<xsl:if test="$docidentifier != ''">
					<fo:inline padding-right="5mm"><xsl:value-of select="$docidentifier"/></fo:inline>
				</xsl:if>
				<xsl:apply-templates select="mn:biblio-tag">
					<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
				</xsl:apply-templates>
				<xsl:apply-templates select="mn:formattedref"/>
				<xsl:call-template name="processFormattedrefNotes"/>
				<!-- END NIST SP bibitem processing -->
			</xsl:when>
			
			<xsl:when test="$namespace = 'unece' or $namespace = 'unece-rec'">
				<!-- start UNECE bibitem processing -->
				<fo:inline padding-right="5mm">
					<xsl:apply-templates select="mn:biblio-tag">
						<xsl:with-param name="biblio_tag_part">first</xsl:with-param>
					</xsl:apply-templates>
				</fo:inline>
				<xsl:apply-templates select="mn:biblio-tag">
					<xsl:with-param name="biblio_tag_part">last</xsl:with-param>
				</xsl:apply-templates>
				
				<xsl:apply-templates select="un:formattedref"/>
				<xsl:call-template name="processFormattedrefNotes"/>
				<!-- END UNECE bibitem processing -->
			</xsl:when>
			
			<!-- for bipm, csa, csd, iec, iho, iso, m3d, mpfd, nist-cswp, ogc, ogc-white-paper, rsd and other  -->
			<xsl:otherwise>
				<!-- start bibitem processing -->
				<xsl:if test=".//mn:fn">
					<xsl:attribute name="line-height-shift-adjustment">disregard-shifts</xsl:attribute>
				</xsl:if>
				
				<xsl:if test="$namespace = 'bsi' or $namespace = 'pas' or $namespace = 'jcgm'">
					<!-- move opening ace-tag before number -->
					<xsl:apply-templates select="mn:formattedref/node()[1][self::mn:add and contains(., '_start')]">
						<xsl:with-param name="skip">false</xsl:with-param>
					</xsl:apply-templates>
				</xsl:if>
				
				<xsl:apply-templates select="mn:biblio-tag">
					<xsl:with-param name="biblio_tag_part" select="$biblio_tag_part"/>
				</xsl:apply-templates>
				<xsl:apply-templates select="mn:formattedref"/>
				
				<xsl:choose>
					<xsl:when test="$namespace = 'iso' or $namespace = 'rsd'">
						<!-- no processing for https://github.com/metanorma/metanorma-standoc/issues/1140#issuecomment-3831538094 -->
						<!-- <xsl:if test="ancestor::mn:references[@normative = 'true']">
							<xsl:call-template name="processBibitemFollowingNotes"/>
						</xsl:if> -->
					</xsl:when>
					<xsl:otherwise>
						<xsl:call-template name="processFormattedrefNotes"/>
					</xsl:otherwise>
				</xsl:choose>
				<!-- end bibitem processing -->
			</xsl:otherwise>
			
		</xsl:choose>
	</xsl:template> <!-- processBibitem (bibitem) -->
	
	<!-- note at the end of formattedref, will be processed in processFormattedrefNotes -->
	<xsl:template match="mn:formattedref/mn:note[not(following-sibling::node()[normalize-space() != '' and not(self::mn:note)])]" />

	<xsl:template name="processFormattedrefNotes">
		<xsl:for-each select="mn:formattedref/mn:note[not(following-sibling::node()[normalize-space() != '' and not(self::mn:note)])]">
			<xsl:call-template name="note"/>
		</xsl:for-each>
	</xsl:template>

	<xsl:template name="processBibitemFollowingNotes">
		<!-- current context is bibitem element -->
		<xsl:variable name="bibitem_id" select="@id"/>
		<xsl:for-each select="following-sibling::mn:note[preceding-sibling::mn:bibitem[1][@id = $bibitem_id] and 
			preceding-sibling::*[1][self::mn:note or self::mn:bibitem]]">
			<xsl:call-template name="note"/>
		</xsl:for-each>
	</xsl:template>
	
	<xsl:template match="mn:title" mode="title">
		<fo:inline><xsl:apply-templates /></fo:inline>
	</xsl:template>

	
	<xsl:template match="mn:bibitem/mn:docidentifier"/>
	
	<xsl:template match="mn:formattedref">
		<!-- <xsl:if test="$namespace = 'unece' or $namespace = 'unece-rec'">
			<xsl:text>, </xsl:text>
		</xsl:if> -->
		<xsl:apply-templates />
	</xsl:template>

	<xsl:template match="mn:biblio-tag">
		<xsl:param name="biblio_tag_part">both</xsl:param>
		<xsl:choose>
			<xsl:when test="$biblio_tag_part = 'first' and mn:tab">
				<xsl:apply-templates select="./mn:tab[1]/preceding-sibling::node()"/>
			</xsl:when>
			<xsl:when test="$biblio_tag_part = 'last'">
				<xsl:apply-templates select="./mn:tab[1]/following-sibling::node()"/>
			</xsl:when>
			<xsl:otherwise>
				<xsl:apply-templates />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
	<xsl:template match="mn:biblio-tag/mn:tab" priority="2">
		<xsl:text> </xsl:text>
	</xsl:template>

	<!-- ======================= -->
	<!-- END Bibliography rendering -->
	<!-- ======================= -->
	
	<!-- ========================================================== -->
	<!-- END Reference sections (Normative References and Bibliography) -->
	<!-- ========================================================== -->
	
</xsl:stylesheet>