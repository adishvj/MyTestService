<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

	<xsl:output method="xml" indent="yes" encoding="utf-8"/>

	<xsl:template match="result">
		<xsl:apply-templates select="*"/>
	</xsl:template>

	<!--Test HTTP request -->
	<xsl:template match="update[@id='1002']">
		<xsl:element name="message">
			<httpHeader>
				<ContentType>application/json; charset=utf-8</ContentType>
			</httpHeader>
			<xsl:element name="data">
				<xsl:element name="HostIntegrationResponse">
					<xsl:element name="userId">
						<xsl:value-of select="1"/>
					</xsl:element>
					<xsl:element name="id">
						<xsl:value-of select="10"/>
					</xsl:element>
					<xsl:element name="title">
						<xsl:value-of select="//Title"/>
					</xsl:element>
					<xsl:element name="body">
						<xsl:value-of select="'bar'"/>
					</xsl:element>
				</xsl:element>
			</xsl:element>
		</xsl:element>
	</xsl:template>
</xsl:stylesheet>