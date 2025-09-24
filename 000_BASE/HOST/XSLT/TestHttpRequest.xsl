<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

	<xsl:output method="xml" indent="yes" encoding="utf-8"/>

	<xsl:template match="result">
		<xsl:apply-templates select="*"/>
	</xsl:template>

	<!--Test HTTP request -->
	<xsl:template match="update[@id='2001']">
		<xsl:element name="message">
			
				
			<xsl:element name="data">
				<xsl:element name="Title">
					<xsl:value-of select="//title"/>
				</xsl:element>
				<xsl:element name="Body">
					<xsl:value-of select="'bar'"/>
				</xsl:element>
				<xsl:element name="userId">
					<xsl:value-of select="1"/>
				</xsl:element>

			</xsl:element>
		</xsl:element>
	</xsl:template>

</xsl:stylesheet>