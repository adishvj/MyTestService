<?xml version="1.0" ?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
 
	<xsl:template match="result">
<xsl:apply-templates select="*"/>
</xsl:template>
 
	<xsl:template match="update[@id='1002']">
<result name="TestDBReply" id="1002">
<update name="TestDBReply" id="1002">
<field name="command_string">
<xsl:value-of select="'spx_AddEmployee'"/>
</field>
	<field name="command_type">1</field>
	<field name="out_param_count">0</field>

	<field name="FirstName">
		Jithin

	</field>
<field name="LastName">"Kumar"</field>
<field name="Department">"Computer Science"</field>
<field name="Salary">1000</field>
<field name="Status">11</field>

</update>
</result>
</xsl:template>
 
 
	<xsl:template match="@*">
<xsl:attribute name="{local-name()}">
<xsl:value-of select="current()"/>
</xsl:attribute>
</xsl:template>
<xsl:template match="*">
<xsl:element name="{local-name()}">
<xsl:apply-templates select="@* | * | text()"/>
</xsl:element>
</xsl:template>
<xsl:template match="text()">
<xsl:copy>
<xsl:value-of select="current()"/>
</xsl:copy>
</xsl:template>
</xsl:stylesheet>