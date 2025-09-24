<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
	<xsl:output method="xml" indent="yes"/>
	<xsl:template match = "/">
		<xsl:element name="messages">
			<xsl:attribute name="name">
				<xsl:value-of select="messages/message/@name"/>
			</xsl:attribute>
			<xsl:attribute name="id">
				<xsl:value-of select="messages/message/@id"/>
			</xsl:attribute>
			<xsl:attribute name="status">
				<xsl:choose>
					<xsl:when test="not(messages/message/@status)">
						<xsl:value-of select="'0'"/>
					</xsl:when>
					<xsl:otherwise>
						<xsl:value-of select="messages/message/@status"/>
					</xsl:otherwise>
				</xsl:choose>
			</xsl:attribute>
			<xsl:choose>
				<xsl:when test="messages/message/field/@name='RootNode'">
					<xsl:element name="{messages/message/field[@name='RootNode']/.}">
						<xsl:attribute name="name">
							<xsl:value-of select="messages/message/@name"/>
						</xsl:attribute>
						<xsl:attribute name="id">
							<xsl:value-of select="messages/message/@id"/>
						</xsl:attribute>
						<xsl:attribute name="status">
							<xsl:choose>
								<xsl:when test="not(messages/message/@status)">
									<xsl:value-of select="'0'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="messages/message/@status"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:attribute>
						<xsl:for-each select ="messages/message">
							<xsl:for-each select="field">
								<xsl:element name="{@name}">
									<xsl:value-of select="."/>
								</xsl:element>
							</xsl:for-each>
						</xsl:for-each>
					</xsl:element>
				</xsl:when>
				<xsl:otherwise>
					<xsl:element name="message">
						<xsl:attribute name="name">
							<xsl:value-of select="messages/message/@name"/>
						</xsl:attribute>
						<xsl:attribute name="id">
							<xsl:value-of select="messages/message/@id"/>
						</xsl:attribute>
						<xsl:attribute name="status">
							<xsl:choose>
								<xsl:when test="not(messages/message/@status)">
									<xsl:value-of select="'0'"/>
								</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="messages/message/@status"/>
								</xsl:otherwise>
							</xsl:choose>
						</xsl:attribute>
						<xsl:for-each select ="messages/message">
							<xsl:for-each select="field">
								<xsl:element name="{@name}">
									<xsl:value-of select="."/>
								</xsl:element>
							</xsl:for-each>
						</xsl:for-each>
					</xsl:element>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:element>
	</xsl:template>
</xsl:stylesheet>