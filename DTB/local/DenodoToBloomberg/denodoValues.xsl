<?xml version="1.0" encoding="utf-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:dp="http://www.datapower.com/extensions" extension-element-prefixes="dp" exclude-result-prefixes="dp" version="1.0">
	<xsl:import href="local:///DenodoToBloomberg/denodoConfig.xsl"/>
	<xsl:template match="/">
		
				<dp:set-variable name="'var://context/myContext/username'" value="$DenodoTokenUserName"/>
				<dp:set-variable name="'var://context/myContext/password'" value="$DenodoTokenPassword"/>
				<dp:set-variable name="'var://context/myContext/granttype'" value="$DenodoGrantType"/>
				<dp:set-variable name="'var://context/myContext/scope'" value="$DenodoScope"/>
				<dp:set-variable name="'var://context/myContext/AuthURL'" value="$DenodoTokenURL"/>
				<dp:set-variable name="'var://context/myContext/SSLProfile'" value="$DenodoSSLProfile"/>
	</xsl:template>
</xsl:stylesheet>