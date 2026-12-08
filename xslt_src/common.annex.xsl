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
	
	<xsl:attribute-set name="annex-style">
		<xsl:attribute name="role">Sect</xsl:attribute>
	</xsl:attribute-set>
	
	<xsl:template name="refine_annex-style">
		<xsl:if test="$namespace = 'unece' or $namespace = 'unece-rec'">
			<xsl:variable name="num"><xsl:number /></xsl:variable>
			<xsl:if test="$num = 1">
				<xsl:attribute name="margin-top">3pt</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<xsl:attribute-set name="annex-title-style">
		<xsl:attribute name="keep-with-next">always</xsl:attribute>
		<xsl:if test="$namespace = 'bsi'">
			<xsl:attribute name="font-size">18pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="margin-left">-10mm</xsl:attribute>
			<xsl:attribute name="space-before">4.5mm</xsl:attribute>
			<xsl:attribute name="space-after">6mm</xsl:attribute>
			<xsl:attribute name="line-height">1.15</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'pas'">
			<xsl:attribute name="keep-with-next">auto</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'csa'">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="color">black</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iec'">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0</xsl:attribute>
			<xsl:attribute name="margin-bottom">32pt</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'ieee'">
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="margin-bottom">24pt</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iho'">
			<xsl:attribute name="font-size">12pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0</xsl:attribute>
			<xsl:attribute name="margin-bottom">12pt</xsl:attribute>
			<xsl:attribute name="role">H1</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'iso'">
			<xsl:attribute name="font-size">16pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="margin-bottom">48pt</xsl:attribute>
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
		<xsl:if test="$namespace = 'jcgm'">
			<xsl:attribute name="font-size">15pt</xsl:attribute>
			<xsl:attribute name="font-weight">bold</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0pt</xsl:attribute>
			<xsl:attribute name="space-after">30pt</xsl:attribute>
			<xsl:attribute name="line-height">130%</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'jis'">
			<xsl:attribute name="font-size">14pt</xsl:attribute>
			<xsl:attribute name="font-weight">normal</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
		</xsl:if>
		<xsl:if test="$namespace = 'plateau'">
			<xsl:attribute name="font-size">14pt</xsl:attribute>
			<xsl:attribute name="text-align">center</xsl:attribute>
			<xsl:attribute name="space-before">0mm</xsl:attribute>
		</xsl:if>
	</xsl:attribute-set> <!-- annex-title-style -->
	
	<xsl:template name="refine_annex-title-style">
		<xsl:if test="$namespace = 'iso'">
			<!-- <xsl:call-template name="setIDforNamedDestination"/> -->
			<xsl:variable name="layoutVersion">
				<xsl:call-template name="getVariable"><xsl:with-param name="variable">layoutVersion</xsl:with-param></xsl:call-template>
			</xsl:variable>
			<xsl:if test="$layoutVersion = '2024'">
				<xsl:attribute name="line-height">1.1</xsl:attribute>
				<!-- <xsl:attribute name="margin-bottom">52pt</xsl:attribute> -->
			</xsl:if>
			<xsl:if test="$layoutVersion = '1972' or $layoutVersion = '1979' or $layoutVersion = '1987' or $layoutVersion = '1989'">
				<xsl:attribute name="span">all</xsl:attribute>
			</xsl:if>
		</xsl:if>
		<xsl:if test="$namespace = 'jis'">
			<xsl:if test="preceding-sibling::mn:annex[1][@commentary = 'true']">
				<xsl:attribute name="font-size">16pt</xsl:attribute>
				<xsl:attribute name="space-before">1mm</xsl:attribute>
				<xsl:attribute name="margin-bottom">7mm</xsl:attribute>
			</xsl:if>
		</xsl:if>
	</xsl:template>
	
	<xsl:template match="mn:annex[normalize-space() != '']">
		<xsl:choose>
			<xsl:when test="@continue = 'true'"> <!-- it's using for figure/table on top level for block span -->
				<fo:block role="SKIP">
					<!-- for case when empty annex with id found in the previous page_sequence:
					<page_sequence main_page_sequence="">
							<annex id="_46df126b-3b22-164f-7a38-ea9d6900c5a0" obligation="normative" autonum="A" displayorder="11"/>
						</page_sequence>
						<page_sequence orientation="landscape"role="NonStruct">
							<annex obligation="normative" autonum="A" displayorder="11" continue="true" role="NonStruct">
					-->
					<xsl:variable name="displayorder" select="@displayorder"/>
					<xsl:variable name="previous_page_sequence_annex_id" select="normalize-space(parent::mn:page_sequence/preceding-sibling::*[1][self::mn:page_sequence]/mn:annex[@displayorder = $displayorder]/@id)"/>
					<xsl:if test="not(@id) and 
						count(parent::mn:page_sequence/preceding-sibling::*[1][self::mn:page_sequence]/mn:annex[@displayorder = $displayorder]/node()) = 0
						and $previous_page_sequence_annex_id != ''">
						<xsl:attribute name="id"><xsl:value-of select="$previous_page_sequence_annex_id"/></xsl:attribute>
					</xsl:if>
					<xsl:apply-templates />
				</fo:block>
			</xsl:when>
			<xsl:otherwise>
			
				<fo:block break-after="page"/>
				<xsl:call-template name="setNamedDestination"/>
				
				<fo:block xsl:use-attribute-sets="annex-style">
				
					<xsl:call-template name="setId"/>
				
					<!-- <xsl:if test="$namespace = 'iso'"> -->
					<xsl:call-template name="addTagElementT"/>
					<!-- </xsl:if> -->
					
					<xsl:call-template name="setBlockSpanAll"/>
					
					<xsl:call-template name="refine_annex-style"/>
					
					<xsl:apply-templates select="mn:fmt-title[@columns = 1]"/>
					
					<fo:block role="SKIP">
						<xsl:apply-templates select="node()[not(self::mn:fmt-title and @columns = 1)]" />
					</fo:block>
				</fo:block>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>
	
</xsl:stylesheet>