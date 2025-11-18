<?xml version="1.0" encoding="UTF-8"?>
<!--
    Document   : ExtractToken.xsl
    Description: ExtractToken and make request
    Purpose of transformation follows.
-->
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:dp="http://www.datapower.com/extensions" extension-element-prefixes="dp" exclude-result-prefixes="dp" version="1.0">
	<xsl:import href="local:///DenodoToBloomberg/denodoConfig.xsl"/>
	<xsl:output method="xml" encoding="UTF-8" indent="yes" cdata-section-elements="part1"/>
	<xsl:template match="/">
		<xsl:variable name="decoded">
		<xsl:value-of select="dp:variable('var://context/myContext/DecodedJSON')"/>
		</xsl:variable>
		<xsl:variable name="JSONData" select="substring-after($decoded,'access_token&quot;:&quot;')"/>
		<xsl:variable name="TokenFinal" select="substring-before($JSONData,'&quot;')"/>
				<!-- Make call to backend -->
				
				<dp:set-variable name="'var://service/set-request-header/Authorization'" value="concat('Bearer ',$TokenFinal)"/>
	</xsl:template>
</xsl:stylesheet>