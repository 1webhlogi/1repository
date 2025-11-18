<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:dp="http://www.datapower.com/extensions" extension-element-prefixes="dp">
	<xsl:output omit-xml-declaration="yes"/>
	<xsl:template match="/">
		<xsl:variable name="ErrorCode">
			<xsl:choose>
				<xsl:when test="dp:http-response-header('x-dp-response-code') != ''">
					<xsl:value-of select="substring(dp:http-response-header('x-dp-response-code'), 1, 3)"/>
				</xsl:when>
				<xsl:when test="string-length(dp:variable('var://context/SARB/ErrorCode'))!=0">
					<xsl:value-of select="dp:variable('var://context/SARB/ErrorCode')"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-message') ='Rejected by policy.'">
					<xsl:value-of select="401"/>
					<dp:set-variable name="'var://service/error-protocol-response'" value="'401'"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-subcode') ='0x00230001'">
					<xsl:value-of select="404"/>
					<dp:set-variable name="'var://service/error-protocol-response'" value="'404'"/>
					<dp:set-variable name="'var://service/error-protocol-reason-phrase'" value="'Not Found'"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-code') ='0x00c30025' or '0x0213000f'">
					<xsl:value-of select="400"/>
					<dp:set-variable name="'var://service/error-protocol-response'" value="'400'"/>
					<dp:set-variable name="'var://service/error-protocol-reason-phrase'" value="'Bad Request'"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="substring(dp:variable('var://service/error-headers'), 10, 3)"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<xsl:variable name="ErrorDescription">
			<xsl:choose>
				<xsl:when test="dp:http-response-header('x-dp-response-code') != ''">
					<xsl:value-of select="substring(dp:http-response-header('x-dp-response-code'), 5, 50)"/>
				</xsl:when>
				<xsl:when test="string-length(dp:variable('var://context/SARB/ErrorCode'))!=0">
					<xsl:value-of select="dp:variable('var://context/SARB/ErrorDesc')"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-message') ='Rejected by policy.'">
					<xsl:value-of select="'Invalid authorization credentials'"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-subcode') ='0x00230001'">
					<xsl:value-of select="'Not Found'"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-code') ='0x00d30003'">
					<xsl:value-of select="substring(dp:variable('var://service/error-headers'), 14, 21)"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-code') ='0x01130006' or '0x01130024'">
					<xsl:value-of select="dp:variable('var://service/error-message')"/>
				</xsl:when>
				<xsl:when test="dp:variable('var://service/error-code') ='0x00c30025' or '0x0213000f'">
					<xsl:value-of select="dp:variable('var://service/error-message')"/>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="substring(dp:variable('var://service/error-headers'), 14, 50)"/>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<ResponseMessage>
			<Message>
				<message>
					<xsl:value-of select="$ErrorDescription"/>
				</message>
				<status>Error</status>
				<code>
					<xsl:value-of select="$ErrorCode"/>
				</code>
			</Message>
		</ResponseMessage>
	</xsl:template>
</xsl:stylesheet>