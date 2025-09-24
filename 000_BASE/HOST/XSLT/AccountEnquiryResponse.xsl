<?xml version="1.0" ?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">

	<!--Account Enquiry response from core bank-->
	<xsl:template match="/">
		<xsl:element name="update">
			<xsl:element name="AccountEnquiryResponse">
				<xsl:element name="hostResponseStatus">
					<xsl:value-of select="//response/messageBody/accountEnqResp/accStatus"/>
				</xsl:element>
				<xsl:element name="hostResponseCode">
					<xsl:value-of select="//response/messageBody/accountEnqResp/responseCode"/>
				</xsl:element>
				<xsl:element name="hostResponseDesc">
					<xsl:value-of select="//response/messageBody/accountEnqResp/responseDesc"/>
				</xsl:element>
				<xsl:element name="hostErrorCode">
					<xsl:value-of select="//response/messageBody/accountEnqResp/errCode"/>
				</xsl:element>
				<xsl:element name="hostErrorDesc">
					<xsl:value-of select="//response/messageBody/accountEnqResp/errDesc"/>
				</xsl:element>
				<xsl:element name="hostReferenceNumber">
					<xsl:value-of select="//response/messageBody/accountEnqResp/hostRefNo"/>
				</xsl:element>
				<xsl:element name="hostResponseTimestamp">
					<xsl:value-of select="//response/messageBody/accountEnqResp/respTime"/>
				</xsl:element>
				<xsl:element name="accountStatus">
					<xsl:value-of select="//response/messageBody/accountEnqResp/accStatus"/>
				</xsl:element>
				<xsl:element name="accountBalance">
					<xsl:value-of select="//response/messageBody/accountEnqResp/accountBalance"/>
				</xsl:element>
				<xsl:element name="accountCurrency">
					<xsl:value-of select="//response/messageBody/accountEnqResp/currency"/>
				</xsl:element>
			</xsl:element>
		</xsl:element>
	</xsl:template>

</xsl:stylesheet>