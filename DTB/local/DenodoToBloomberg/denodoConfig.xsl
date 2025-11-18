<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:v="variables-node">
<!-- Denodo to Bloomberg -->
	<xsl:param name="DenodoTokenURL" select="string('https://bsso.blpprofessional.com/ext/api/as/token.oauth2')"/>
	<xsl:param name="DenodoTokenUserName" select="string('c67e94380a307db43d27b04fca77770e')"/>
	<xsl:param name="DenodoTokenPassword" select="string('d3506b8c6d7b1b16d6b8179cef4aa0bcd40d1bdd5caf52e8f576818cf3967ce9')"/>
	<xsl:param name="DenodoGrantType" select="string('client_credentials')"/>
	<xsl:param name="DenodoSSLProfile" select="string('bsso.blpprofessional.com')"/>
	<xsl:param name="DenododatasetsURL" select="string('https://api.bloomberg.com/eap/catalogs/783122/datasets/uaKpUv79V6rp/snapshots/20240320/distributions/uaKpUv79V6rp.json')"/>
	<xsl:param name="DenodorequestsURL" select="string('https://api.bloomberg.com/eap/catalogs/783122/requests')"/>
	
	</xsl:stylesheet>