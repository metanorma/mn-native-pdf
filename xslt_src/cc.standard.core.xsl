<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" 
											xmlns:fo="http://www.w3.org/1999/XSL/Format" 
											xmlns:mn="https://www.metanorma.org/ns/standoc" 
											xmlns:mnx="https://www.metanorma.org/ns/xslt" 
											xmlns:mathml="http://www.w3.org/1998/Math/MathML" 
											xmlns:xalan="http://xml.apache.org/xalan" 
											xmlns:fox="http://xmlgraphics.apache.org/fop/extensions" 
											xmlns:java="http://xml.apache.org/xalan/java" 
											xmlns:redirect="http://xml.apache.org/xalan/redirect"
											exclude-result-prefixes="java xalan"
											extension-element-prefixes="redirect"
											version="1.0">

	<xsl:output version="1.0" method="xml" encoding="UTF-8" indent="no"/>
	
	<xsl:key name="kfn" match="mn:fn[not(ancestor::*[self::mn:table or self::mn:figure or self::mn:localized-strings] and not(ancestor::mn:fmt-name))]" use="@reference"/>
	<xsl:key name="kid" match="*" use="@id"/>
	<xsl:key name="ktitle_caption_label" match="mn:fmt-title" use="translate(normalize-space(.//mn:span[@class = 'fmt-caption-label']), ' ()', '')"/>
	<xsl:key name="kname_caption_label" match="mn:fmt-name" use="translate(normalize-space(.//mn:span[@class = 'fmt-caption-label']), ' ()', '')"/>
	
	<xsl:variable name="namespace">csd</xsl:variable>
	
	<xsl:variable name="debug">false</xsl:variable>
	
	<xsl:variable name="variables_">
		<xsl:for-each select="//mn:metanorma">
			<xsl:variable name="num"><xsl:number level="any" count="mn:metanorma"/></xsl:variable>

			<xsl:variable name="current_document">
				<xsl:copy-of select="."/>
			</xsl:variable>
			
			<xsl:for-each select="xalan:nodeset($current_document)">
				<mnx:doc num="{$num}">
					<xsl:variable name="copyright">
						<xsl:text>© The Calendaring and Scheduling Consortium, Inc. </xsl:text>
						<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:copyright/mn:from"/>
						<xsl:text> – All rights reserved</xsl:text>
					</xsl:variable>
					<copyright><xsl:value-of select="$copyright"/></copyright>
					
					<xsl:variable name="header" select="/mn:metanorma/mn:bibdata/mn:docidentifier[@type = 'CalConnect']"/>
					<header><xsl:value-of select="$header"/></header>
				</mnx:doc>
			</xsl:for-each>
		</xsl:for-each>
	</xsl:variable>
	<xsl:variable name="variables" select="xalan:nodeset($variables_)"/>
	
	<xsl:variable name="contents_">
		<xsl:variable name="bundle" select="count(//mn:metanorma) &gt; 1"/>
		<xsl:for-each select="//mn:metanorma">
			<xsl:variable name="num"><xsl:number level="any" count="mn:metanorma"/></xsl:variable>
			<xsl:variable name="docnumber"><xsl:value-of select="mn:bibdata/mn:docidentifier[@primary = 'true']"/></xsl:variable>
			<xsl:variable name="current_document">
				<xsl:copy-of select="."/>
			</xsl:variable>
			<xsl:for-each select="xalan:nodeset($current_document)">
				<mnx:doc num="{$num}" firstpage_id="firstpage_id_{$num}" title-part="{$docnumber}" bundle="{$bundle}">
					<mnx:contents>
						<xsl:call-template name="processPrefaceSectionsDefault_Contents"/>
						<xsl:call-template name="processMainSectionsDefault_Contents"/>
						<xsl:apply-templates select="//mn:indexsect" mode="contents"/>
						<xsl:call-template name="processTablesFigures_Contents"/>
					</mnx:contents>
				</mnx:doc>
			</xsl:for-each>
		</xsl:for-each>
	</xsl:variable>
	<xsl:variable name="contents" select="xalan:nodeset($contents_)"/>
	
	<xsl:template name="layout-master-set">
		<fo:layout-master-set>
			<!-- Cover page -->
			<fo:simple-page-master master-name="cover-page" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="23.5mm" margin-bottom="10mm" margin-left="19mm" margin-right="19mm"/>
				<fo:region-before region-name="cover-page-header" extent="23.5mm" />
				<fo:region-after extent="10mm"/>
				<fo:region-start extent="19mm"/>
				<fo:region-end extent="19mm"/>
			</fo:simple-page-master>
			
			<!-- Document pages -->
			
			<xsl:variable name="prefaceMarginTop">17</xsl:variable>
			<xsl:variable name="prefaceMarginBottom">10</xsl:variable>
			<!-- Preface odd pages -->
			<fo:simple-page-master master-name="odd-preface" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$prefaceMarginTop}mm"/> 
				<fo:region-after region-name="footer-odd" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="odd-preface-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$prefaceMarginTop}mm"/> 
				<fo:region-after region-name="footer-odd" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<!-- Preface even pages -->
			<fo:simple-page-master master-name="even-preface" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-even" extent="{$prefaceMarginTop}mm"/>
				<fo:region-after region-name="footer-even" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="even-preface-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-even" extent="{$prefaceMarginTop}mm"/>
				<fo:region-after region-name="footer-even" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="blankpage" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header" extent="{$prefaceMarginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="blankpage-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$prefaceMarginTop}mm" margin-bottom="{$prefaceMarginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header" extent="{$prefaceMarginTop}mm"/>
				<fo:region-after region-name="footer" extent="{$prefaceMarginBottom}mm"/>
				<fo:region-start region-name="left" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:page-sequence-master master-name="preface">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage" blank-or-not-blank="blank" />
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even-preface"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd-preface"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="preface-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage-landscape" blank-or-not-blank="blank" />
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even-preface-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd-preface-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			
			<!-- Document odd pages -->
			<fo:simple-page-master master-name="odd" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/> 
				<fo:region-after region-name="footer-odd" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="odd-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/> 
				<fo:region-after region-name="footer-odd" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<!-- Document even pages -->
			<fo:simple-page-master master-name="even" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer-even" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="even-landscape" page-width="{$pageHeight}mm" page-height="{$pageWidth}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer-even" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:page-sequence-master master-name="document">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage" blank-or-not-blank="blank" />
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			<fo:page-sequence-master master-name="document-landscape">
				<fo:repeatable-page-master-alternatives>
					<fo:conditional-page-master-reference master-reference="blankpage-landscape" blank-or-not-blank="blank" />
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="even-landscape"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="odd-landscape"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
			
			<!-- Index pages (two columns) -->
			<fo:simple-page-master master-name="index-odd" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm" xsl:use-attribute-sets="indexsect-region-body-style"/>
				<fo:region-before region-name="header-odd" extent="{$marginTop}mm"/> 
				<fo:region-after region-name="footer-odd" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:simple-page-master master-name="index-even" page-width="{$pageWidth}mm" page-height="{$pageHeight}mm">
				<fo:region-body margin-top="{$marginTop}mm" margin-bottom="{$marginBottom}mm" margin-left="{$marginLeftRight1}mm" margin-right="{$marginLeftRight2}mm" xsl:use-attribute-sets="indexsect-region-body-style"/>
				<fo:region-before region-name="header-even" extent="{$marginTop}mm"/>
				<fo:region-after region-name="footer-even" extent="{$marginBottom}mm"/>
				<fo:region-start region-name="left-region" extent="{$marginLeftRight1}mm"/>
				<fo:region-end region-name="right-region" extent="{$marginLeftRight2}mm"/>
			</fo:simple-page-master>
			<fo:page-sequence-master master-name="index">
				<fo:repeatable-page-master-alternatives>						
					<fo:conditional-page-master-reference odd-or-even="even" master-reference="index-even"/>
					<fo:conditional-page-master-reference odd-or-even="odd" master-reference="index-odd"/>
				</fo:repeatable-page-master-alternatives>
			</fo:page-sequence-master>
		</fo:layout-master-set>
	</xsl:template> <!-- END: layout-master-set -->
	
	<xsl:template match="/">
		<fo:root xmlns:fo="http://www.w3.org/1999/XSL/Format" xml:lang="{$lang}">
			<xsl:variable name="root-style">
				<root-style xsl:use-attribute-sets="root-style"/>
			</xsl:variable>
			<xsl:call-template name="insertRootStyle">
				<xsl:with-param name="root-style" select="$root-style"/>
			</xsl:call-template>
			
			<xsl:call-template name="layout-master-set"/>
			
			<fo:declarations>
				<xsl:call-template name="addPDFUAmeta"/>
			</fo:declarations>

			<xsl:call-template name="addBookmarks">
				<xsl:with-param name="contents" select="$contents"/>
			</xsl:call-template>
			
			<xsl:variable name="updated_xml">
				<xsl:call-template name="updateXML"/>
			</xsl:variable>
			
			<xsl:call-template name="debug_contents"/>
			
			<xsl:for-each select="xalan:nodeset($updated_xml)//mn:metanorma">
				<xsl:variable name="num"><xsl:number level="any" count="mn:metanorma"/></xsl:variable>
			
				<xsl:variable name="current_document">
					<xsl:copy-of select="."/>
				</xsl:variable>
				
				<xsl:for-each select="xalan:nodeset($current_document)">
			
					<xsl:call-template name="cover-pages">
						<xsl:with-param name="num" select="$num"/>
					</xsl:call-template>
			
					<xsl:variable name="updated_xml_with_pages">
						<xsl:call-template name="processPrefaceAndMainSectionsDefault_items"/>
					</xsl:variable>
					
					<xsl:if test="$debug = 'true'">
						<redirect:write file="updated_xml_with_pages.xml">
							<xsl:copy-of select="$updated_xml_with_pages"/>
						</redirect:write>
					</xsl:if>
				
					<xsl:call-template name="debug_contents"/>
				
					<xsl:for-each select="xalan:nodeset($updated_xml_with_pages)"> <!-- set context to preface/sections -->
					
						<xsl:call-template name="inner-cover-pages">
							<xsl:with-param name="num" select="$num"/>
						</xsl:call-template>
						
						<xsl:for-each select=".//mn:page_sequence[parent::mn:preface][normalize-space() != '' or .//mn:image or .//*[local-name() = 'svg']]">
				
							<!-- Copyright, Content, Foreword, etc. pages -->
							<fo:page-sequence xsl:use-attribute-sets="page-sequence-preface">
								<xsl:call-template name="refine_page-sequence-preface"/>
							
								<xsl:call-template name="insertFootnoteSeparatorCommon"/>
								<xsl:call-template name="insertHeaderFooter">
									<xsl:with-param name="num" select="$num"/>
								</xsl:call-template>
								<fo:flow flow-name="xsl-region-body">
									
									<!-- Table of contents, Foreword, Introduction -->					
									<!-- <xsl:call-template name="processPrefaceSectionsDefault"/> -->
									<xsl:apply-templates>
										<xsl:with-param name="num" select="$num"/>
									</xsl:apply-templates>
									
									<fo:block/> <!-- for prevent empty preface -->
								</fo:flow>
							</fo:page-sequence>
						</xsl:for-each>
					
					
						<xsl:for-each select=".//mn:page_sequence[not(parent::mn:preface)][normalize-space() != '' or .//mn:image or .//*[local-name() = 'svg']]">
					
							<!-- Document Pages -->
							<fo:page-sequence xsl:use-attribute-sets="page-sequence-main">
								<xsl:call-template name="refine_page-sequence-main"/>
							
								<xsl:call-template name="insertFootnoteSeparatorCommon"/>
								<xsl:call-template name="insertHeaderFooter">
									<xsl:with-param name="num" select="$num"/>
								</xsl:call-template>
								<fo:flow flow-name="xsl-region-body">
									<!-- <fo:block font-size="16pt" font-weight="bold" margin-bottom="17pt" role="H1">
										<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:title[@language = 'en']"/>
									</fo:block> -->
									<fo:block>
										<!-- <xsl:call-template name="processMainSectionsDefault"/> -->
										<xsl:apply-templates />
									</fo:block>
								</fo:flow>
							</fo:page-sequence>
							
							<!-- End Document Pages -->
						</xsl:for-each>
					</xsl:for-each>
				
					<xsl:call-template name="index-pages">
						<xsl:with-param name="num" select="$num"/>
					</xsl:call-template>
				
				</xsl:for-each>
			</xsl:for-each>
			
			<xsl:call-template name="back-page"/>
			
		</fo:root>
	</xsl:template> 

	<xsl:template name="cover-page">
		<xsl:param name="num"/>
		<!-- Cover Page -->
		<xsl:choose>
			<xsl:when test="/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:coverpage-image/mn:image and 
							normalize-space(/mn:metanorma/mn:metanorma-extension/mn:presentation-metadata/mn:full-coverpage-replacement) = 'true'">
				<xsl:call-template name="insertCoverPageFullImage"/>
			</xsl:when>
			<xsl:otherwise>
				<fo:page-sequence master-reference="cover-page" force-page-count="no-force" initial-page-number="1">
					<xsl:call-template name="insertFootnoteSeparatorCommon"/>
					
					<fo:static-content flow-name="cover-page-header" font-size="10pt">
						<fo:block-container height="23.5mm" display-align="before">
							<fo:block padding-top="12.5mm">
								<xsl:value-of select="$variables/mnx:doc[@num = $num]/copyright"/>
							</fo:block>
						</fo:block-container>
					</fo:static-content>
						
					<fo:flow flow-name="xsl-region-body">
						<xsl:call-template name="insert_firstpage_id"><xsl:with-param name="num" select="$num"/></xsl:call-template>
						
						<fo:block text-align="right">
							<!-- CC/FDS 18011:2018 -->
							<fo:block font-size="14pt" font-weight="bold" margin-bottom="10pt">
								<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:docidentifier[@type = 'csd']"/><xsl:text> </xsl:text>
							</fo:block>
							<fo:block margin-bottom="12pt">
								<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:copyright/mn:owner/mn:organization/mn:name"/>
								<xsl:text> TC </xsl:text>
								<!-- <xsl:value-of select="/mn:metanorma/mn:bibdata/mn:ext/mn:editorialgroup/mn:technical-committee"/> -->
								<xsl:value-of select="//mn:metanorma/mn:bibdata/mn:contributor[mn:role[@type = 'author']/mn:description = 'committee']/mn:organization/mn:subdivision[@type = 'Technical committee']/mn:name"/>
								<xsl:text> </xsl:text>
							</fo:block>
						</fo:block>
						<fo:block font-size="24pt" font-weight="bold" text-align="center" role="H1">
							<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:title[@language = 'en']" />
							<xsl:value-of select="$linebreak"/>
						</fo:block>
						<fo:block>&#xA0;</fo:block>
						<fo:block margin-bottom="12pt">&#xA0;</fo:block>
						<fo:block-container font-size="16pt" text-align="center" border="0.5pt solid black" margin-bottom="12pt" margin-left="-1mm" margin-right="-1mm">
							<fo:block-container xsl:use-attribute-sets="reset-margins-style">
								<fo:block padding-top="1mm">
									<xsl:call-template name="capitalizeWords">
										<!-- ex: final-draft -->
										<xsl:with-param name="str" select="/mn:metanorma/mn:bibdata/mn:status/mn:stage"/>
									</xsl:call-template>
									<xsl:text> </xsl:text>
									<xsl:call-template name="capitalizeWords">
										<!-- ex: standard -->
										<xsl:with-param name="str" select="/mn:metanorma/mn:bibdata/mn:ext/mn:doctype"/>
									</xsl:call-template>
								</fo:block>
							</fo:block-container>
						</fo:block-container>
						<fo:block margin-bottom="10pt">&#xA0;</fo:block>
						<fo:block-container font-size="10pt" border="0.5pt solid black" margin-bottom="12pt" margin-left="-1mm" margin-right="-1mm">
							<fo:block-container xsl:use-attribute-sets="reset-margins-style">
								<fo:block text-align="center" font-weight="bold" padding-top="1mm" margin-bottom="6pt">Warning for drafts</fo:block>
								<fo:block margin-left="2mm" margin-right="2mm">
									<fo:block margin-bottom="6pt">This document is not a CalConnect Standard. It is distributed for review and comment, and is subject to change without notice and may not be referred to as a Standard. Recipients of this draft are invited to submit, with their comments, notification of any relevant patent rights of which they are aware and to provide supporting documentation.</fo:block>
									<fo:block margin-bottom="10pt">Recipients of this draft are invited to submit, with their comments, notification of any relevant patent rights of which they are aware and to provide supporting documentation.</fo:block>
								</fo:block>
							</fo:block-container>
						</fo:block-container>
						<fo:block text-align="center">
							<xsl:text>The Calendaring and Scheduling Consortium, Inc.&#xA0; </xsl:text>
							<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:copyright/mn:from"/>
						</fo:block>
					</fo:flow>
				</fo:page-sequence>
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template> <!-- END: cover-page -->
	
	<xsl:template name="inner-cover-page">
		<xsl:param name="num"/>
		<fo:page-sequence initial-page-number="2" xsl:use-attribute-sets="page-sequence-preface">
			<xsl:call-template name="refine_page-sequence-preface">
				<xsl:with-param name="skip_force_page_count">true</xsl:with-param>
			</xsl:call-template>
			
			<xsl:call-template name="insertFootnoteSeparatorCommon"/>
			<xsl:call-template name="insertHeaderFooter">
				<xsl:with-param name="num" select="$num"/>
			</xsl:call-template>
			<fo:flow flow-name="xsl-region-body">
				<fo:block margin-bottom="15pt">&#xA0;</fo:block>
				<fo:block margin-bottom="14pt">
					<xsl:text>© </xsl:text>
					<xsl:value-of select="/mn:metanorma/mn:bibdata/mn:copyright/mn:from"/>
					<xsl:text> </xsl:text>
					<fo:inline>
						<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:feedback-statement/mn:clause/mn:p[@id = 'boilerplate-name']"/>
					</fo:inline>
				</fo:block>
				<fo:block margin-bottom="12pt">
					<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:legal-statement"/>
				</fo:block>
				<fo:block margin-bottom="12pt">
					<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:feedback-statement/mn:clause/mn:p[@id = 'boilerplate-name']">
						<xsl:with-param name="skip_id">true</xsl:with-param>
					</xsl:apply-templates>
				</fo:block>
				<fo:block>
					<xsl:apply-templates select="/mn:metanorma/mn:boilerplate/mn:feedback-statement/mn:clause/mn:p[@id = 'boilerplate-address']"/>
				</fo:block>
			</fo:flow>
		</fo:page-sequence>
	</xsl:template> <!-- inner-cover-page -->
	
	<xsl:template name="back-page">
	</xsl:template>

	<xsl:template name="insertListOf_Title">
		<xsl:param name="title"/>
		<fo:block xsl:use-attribute-sets="toc-listof-title-style">
			<xsl:value-of select="$title"/>
		</fo:block>
	</xsl:template>
	
	<xsl:template name="insertListOf_Item">
		<fo:block role="TOCI">
			<fo:list-block xsl:use-attribute-sets="toc-listof-item-block-style">
				<fo:list-item role="SKIP">
					<fo:list-item-label end-indent="label-end()" role="SKIP">
						<fo:block></fo:block>
					</fo:list-item-label>
					<fo:list-item-body start-indent="body-start()" role="SKIP">
						<fo:block xsl:use-attribute-sets="toc-listof-item-style">
							<fo:basic-link internal-destination="{@id}">
								<xsl:call-template name="setAltText">
									<xsl:with-param name="value" select="@alt-text"/>
								</xsl:call-template>
								<xsl:variable name="item">
									<!-- mnx:table/mn:fmt-name, mnx:figure/mn:fmt-name, mnx:example/mn:fmt-name -->
									<xsl:apply-templates select="mn:fmt-name" mode="contents_item"/>
								</xsl:variable>
								<xsl:apply-templates select="xalan:nodeset($item)/node()"/>
								<fo:inline keep-together.within-line="always" role="SKIP">
									<fo:leader xsl:use-attribute-sets="toc-leader-style"><xsl:call-template name="refine_toc-leader-style"/></fo:leader>
									<fo:inline role="SKIP"><fo:wrapper role="artifact"><fo:page-number-citation ref-id="{@id}"/></fo:wrapper></fo:inline>
								</fo:inline>
							</fo:basic-link>
						</fo:block>
					</fo:list-item-body>
				</fo:list-item>
			</fo:list-block>
		</fo:block>
	</xsl:template>

	<xsl:template match="mn:preface//mn:clause[@type = 'toc']" name="toc" priority="3">
		<xsl:param name="num"/>
		<fo:block-container xsl:use-attribute-sets="toc-style">
			<xsl:copy-of select="@id"/>
			<!-- render 'Contents' outside if role="TOC" -->
			<xsl:apply-templates select="mn:fmt-title"/>
			<fo:block role="TOC">
				
				<xsl:apply-templates select="node()[not(self::mn:fmt-title)]"/>
				
				<xsl:if test="count(*) = 1 and mn:fmt-title"> <!-- if there isn't user ToC -->
				
					<xsl:apply-templates select="$contents/mnx:doc[@num = $num]/mnx:contents/mnx:item[@display = 'true']"/>
				
					<xsl:call-template name="insertListsOf">
						<xsl:with-param name="num" select="$num"/>
					</xsl:call-template>
					
				</xsl:if>
			</fo:block>
		</fo:block-container>
	</xsl:template>

	<xsl:template match="mn:preface//mn:clause[@type = 'toc']/mn:fmt-title" priority="3">
		<fo:block xsl:use-attribute-sets="toc-title-style">
			<xsl:call-template name="refine_toc-title-style"/>
			<xsl:apply-templates />
		</fo:block>
	</xsl:template>

	<xsl:template match="mnx:contents//mnx:item[@display = 'true']">
		<fo:block xsl:use-attribute-sets="toc-item-style">
							
			<xsl:call-template name="refine_toc-item-style"/>
			
			<!-- <fo:basic-link internal-destination="{@id}" fox:alt-text="{@section} {mnx:title}"> --> <!-- link at this level needs for PDF structure tags -->
				<fo:list-block role="SKIP">
					<xsl:attribute name="provisional-distance-between-starts">
						<xsl:choose>
							<!-- skip 0 section without subsections -->
							<xsl:when test="@section != ''">8mm</xsl:when> <!-- and not(@display-section = 'false') -->
							<xsl:otherwise>0mm</xsl:otherwise>
						</xsl:choose>
					</xsl:attribute>
					<fo:list-item role="SKIP">
						<fo:list-item-label end-indent="label-end()">
							<fo:block role="SKIP" id="__internal_layout__toc_label_{@id}">												
								<xsl:value-of select="@section"/>
							</fo:block>
						</fo:list-item-label>
						<fo:list-item-body start-indent="body-start()" role="SKIP">
							<fo:block text-align-last="justify" margin-left="12mm" text-indent="-12mm" role="Reference">
								<xsl:variable name="alt_text"><xsl:apply-templates select="mnx:title" mode="bookmarks"/></xsl:variable>
								<fo:basic-link internal-destination="{@id}" fox:alt-text="{$alt_text}">
									<xsl:apply-templates select="mnx:title"/>
									<fo:inline keep-together.within-line="always" role="SKIP">
										<fo:leader xsl:use-attribute-sets="toc-leader-style"><xsl:call-template name="refine_toc-leader-style"/></fo:leader>
										<fo:inline role="SKIP"><fo:page-number-citation ref-id="{@id}" role="SKIP"/></fo:inline>
									</fo:inline>
								</fo:basic-link>
							</fo:block>
						</fo:list-item-body>
					</fo:list-item>
				</fo:list-block>
			<!-- </fo:basic-link> -->
			
			<xsl:if test="mnx:item[@display = 'true']">
				<fo:block role="TOC">
					<xsl:apply-templates select="mnx:item[@display = 'true']"/>
				</fo:block>
			</xsl:if>
		</fo:block>
	</xsl:template>

	<xsl:template name="insertListsOf">
		<xsl:param name="num"/>
		<!-- List of Tables -->
		<xsl:call-template name="insertListOfTables">
			<xsl:with-param name="num" select="$num"/>
		</xsl:call-template>
		
		<!-- List of Figures -->
		<xsl:call-template name="insertListOfFigures">
			<xsl:with-param name="num" select="$num"/>
		</xsl:call-template>
		
		<!-- List of Examples -->
		<xsl:call-template name="insertListOfExamples">
			<xsl:with-param name="num" select="$num"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template name="insertListOfTables">
		<xsl:param name="num"/>
		<!-- List of Tables -->
		<xsl:if test="$contents/mnx:doc[@num = $num]//mnx:tables/mnx:table">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-tables"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]//mnx:tables/mnx:table">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>
		
	<xsl:template name="insertListOfFigures">
		<xsl:param name="num"/>
		<!-- List of Figures -->
		<xsl:if test="$contents/mnx:doc[@num = $num]//mnx:figures/mnx:figure">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-figures"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]//mnx:figures/mnx:figure">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>
		
	<xsl:template name="insertListOfExamples">
		<xsl:param name="num"/>
		<!-- List of Examples -->
		<xsl:if test="$contents/mnx:doc[@num = $num]//mnx:examples/mnx:example">
			<xsl:call-template name="insertListOf_Title">
				<xsl:with-param name="title" select="$toc_title_lists/mnx:doc[@num = $num]/mnx:title-list-examples"/>
			</xsl:call-template>
			<fo:block role="TOC">
				<xsl:for-each select="$contents/mnx:doc[@num = $num]//mnx:examples/mnx:example">
					<xsl:call-template name="insertListOf_Item"/>
				</xsl:for-each>
			</fo:block>
		</xsl:if>
	</xsl:template>

	<xsl:template match="node()">
		<xsl:apply-templates />
	</xsl:template>
	
	<!-- ============================= -->
	<!-- CONTENTS                                       -->
	<!-- ============================= -->
	
	<!-- element with title -->
	<xsl:template match="*[mn:title or mn:fmt-title]" mode="contents" name="title_contents">
		<xsl:variable name="level">
			<xsl:call-template name="getLevel">
				<xsl:with-param name="depth" select="mn:fmt-title/@depth | mn:title/@depth"/>
			</xsl:call-template>
		</xsl:variable>
		
		<xsl:variable name="type" select="local-name()"/>
		
		<xsl:variable name="display">
			<xsl:choose>
				<xsl:when test="$level &gt; $toc_level">false</xsl:when>
				<xsl:otherwise>true</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		
		<xsl:variable name="skip">
			<xsl:choose>
				<xsl:when test="@type = 'toc'">true</xsl:when>
				<xsl:when test="ancestor-or-self::mn:bibitem">true</xsl:when>
				<xsl:when test="ancestor-or-self::mn:term">true</xsl:when>
				<xsl:otherwise>false</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		
		<xsl:if test="$skip = 'false'">		
		
			<xsl:variable name="section">
				<xsl:call-template name="getSection"/>
			</xsl:variable>
			
			<xsl:variable name="title">
				<xsl:call-template name="getName"/>
			</xsl:variable>
			<xsl:variable name="variant_title">
				<xsl:if test="not(self::mn:annex)">
					<xsl:copy-of select="mn:variant-title[@type = 'toc']/node()"/>
				</xsl:if>
			</xsl:variable>
			
			<mnx:item id="{@id}" level="{$level}" section="{$section}" display="{$display}">
				<xsl:if test="$type = 'indexsect'">
					<xsl:attribute name="level">1</xsl:attribute>
				</xsl:if>
				<mnx:title>
					<xsl:choose>
						<xsl:when test="normalize-space($variant_title) != ''">
							<xsl:apply-templates select="xalan:nodeset($variant_title)" mode="contents_item"/>
						</xsl:when>
						<xsl:otherwise>
							<xsl:apply-templates select="xalan:nodeset($title)" mode="contents_item"/>
						</xsl:otherwise>
					</xsl:choose>
				</mnx:title>
				<xsl:if test="$type != 'indexsect'">
					<xsl:apply-templates mode="contents" />
				</xsl:if>
			</mnx:item>
		</xsl:if>	
		
	</xsl:template>
	
	
	<!-- ============================= -->
	<!-- ============================= -->
	
	<xsl:template match="mn:sections//mn:p[@class = 'zzSTDTitle1']" priority="4">
		<fo:block font-size="16pt" font-weight="bold" margin-bottom="17pt" role="H1">
			<xsl:apply-templates />
		</fo:block>
	</xsl:template>
	
	<xsl:template match="mn:fmt-title" name="title">
		
		<xsl:variable name="level">
			<xsl:call-template name="getLevel"/>
		</xsl:variable>

		
		<xsl:variable name="element-name">
			<xsl:choose>
				<xsl:when test="../@inline-header = 'true'">fo:inline</xsl:when>
				<xsl:otherwise>fo:block</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		
		<xsl:call-template name="setNamedDestination"/>
		
		<xsl:variable name="title_styles">
			<styles xsl:use-attribute-sets="title-style"><xsl:call-template name="refine_title-style"/></styles>
		</xsl:variable>
		
		<xsl:element name="{$element-name}">
			<xsl:copy-of select="xalan:nodeset($title_styles)/styles/@*"/>
			
			<xsl:call-template name="setIDforNamedDestinationInline"/>
			
			<xsl:apply-templates />
			<xsl:apply-templates select="following-sibling::*[1][self::mn:variant-title][@type = 'sub']" mode="subtitle"/>
		</xsl:element>		
	</xsl:template>
	

	<xsl:template match="mn:p" name="paragraph">
		<xsl:param name="inline" select="'false'"/>
		<xsl:param name="split_keep-within-line"/>
		<xsl:param name="skip_id">false</xsl:param>
		<xsl:variable name="previous-element" select="local-name(preceding-sibling::*[1])"/>
		<xsl:variable name="element-name">
			<xsl:choose>
				<xsl:when test="$inline = 'true'">fo:inline</xsl:when>
				<xsl:when test="../@inline-header = 'true' and $previous-element = 'fmt-title'">fo:inline</xsl:when> <!-- first paragraph after inline title -->
				<xsl:when test="parent::mn:admonition">fo:inline</xsl:when>
				<xsl:when test="@id = 'boilerplate-name'">fo:inline</xsl:when>
				<xsl:otherwise>fo:block</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		
		<xsl:if test="$skip_id = 'false'">
			<xsl:call-template name="setNamedDestination"/>
		</xsl:if>
		
		<xsl:variable name="p_styles">
			<styles xsl:use-attribute-sets="p-style">
				<xsl:call-template name="refine_p-style"><xsl:with-param name="element-name" select="$element-name"/></xsl:call-template>
			</styles>
		</xsl:variable>
		
		<xsl:element name="{$element-name}">
			<xsl:copy-of select="xalan:nodeset($p_styles)/styles/@*"/>
			<xsl:if test="$skip_id = 'false'">
				<xsl:call-template name="copyParagraphId"/>
			</xsl:if>
			
			<xsl:apply-templates>
				<xsl:with-param name="split_keep-within-line" select="$split_keep-within-line"/>
			</xsl:apply-templates>
		</xsl:element>
		<xsl:if test="$element-name = 'fo:inline' and not($inline = 'true') and not(parent::mn:admonition)">
			<fo:block margin-bottom="12pt">
				 <xsl:if test="ancestor::mn:annex">
					<xsl:attribute name="margin-bottom">0</xsl:attribute>
				 </xsl:if>
				<xsl:value-of select="$linebreak"/>
			</fo:block>
		</xsl:if>
		<xsl:if test="$inline = 'true'">
			<fo:block>&#xA0;</fo:block>
		</xsl:if>
	</xsl:template>

	<xsl:template name="insertHeaderFooter">
		<xsl:param name="num"/>
		<xsl:call-template name="insertHeader">
			<xsl:with-param name="num" select="$num"/>
		</xsl:call-template>
		<xsl:call-template name="insertFooter">
			<xsl:with-param name="num" select="$num"/>
		</xsl:call-template>
	</xsl:template>

	<xsl:template name="insertHeader">
		<xsl:param name="num"/>
		<fo:static-content flow-name="header-even" role="artifact">
			<fo:block-container height="17mm" display-align="before">
				<fo:block padding-top="12.5mm">
					<xsl:value-of select="$variables/mnx:doc[@num = $num]/header"/>
				</fo:block>
			</fo:block-container>
		</fo:static-content>
		<fo:static-content flow-name="header-odd" role="artifact">
			<fo:block-container height="17mm" display-align="before">
				<fo:block text-align="right" padding-top="12.5mm">
					<xsl:value-of select="$variables/mnx:doc[@num = $num]/header"/>
				</fo:block>
			</fo:block-container>
		</fo:static-content>
	</xsl:template>
	
	<xsl:template name="insertFooter">
		<xsl:param name="num"/>
		<fo:static-content flow-name="footer-even" role="artifact">
			<fo:block-container font-size="10pt" height="100%" display-align="after">
				<fo:table table-layout="fixed" width="100%">
					<fo:table-column column-width="10%"/>
					<fo:table-column column-width="90%"/>
					<fo:table-body>
						<fo:table-row>
							<fo:table-cell>
								<fo:block padding-bottom="5mm"><fo:page-number/></fo:block>
							</fo:table-cell>
							<fo:table-cell padding-right="2mm">
								<fo:block padding-bottom="5mm" text-align="right"><xsl:value-of select="$variables/mnx:doc[@num = $num]/copyright"/></fo:block>
							</fo:table-cell>
						</fo:table-row>
					</fo:table-body>
				</fo:table>
			</fo:block-container>
		</fo:static-content>
		<fo:static-content flow-name="footer-odd" role="artifact">
			<fo:block-container font-size="10pt" height="100%" display-align="after">
				<fo:table table-layout="fixed" width="100%">
					<fo:table-column column-width="90%"/>
					<fo:table-column column-width="10%"/>
					<fo:table-body>
						<fo:table-row>
							<fo:table-cell>
								<fo:block padding-bottom="5mm"><xsl:value-of select="$variables/mnx:doc[@num = $num]/copyright"/></fo:block>
							</fo:table-cell>
							<fo:table-cell padding-right="2mm">
								<fo:block padding-bottom="5mm" text-align="right"><fo:page-number/></fo:block>
							</fo:table-cell>
						</fo:table-row>
					</fo:table-body>
				</fo:table>
			</fo:block-container>
		</fo:static-content>
	</xsl:template>

	<xsl:include href="./common.xsl"/>
	
</xsl:stylesheet>
