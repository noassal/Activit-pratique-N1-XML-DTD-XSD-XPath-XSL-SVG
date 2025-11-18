<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:md="http://example.org/meteo"
    exclude-result-prefixes="md">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <xsl:template match="/">
    <html>
      <head>
        <meta charset="utf-8"/>
        <title>Météo — mesures</title>
        <style>
          body { font-family: Arial, sans-serif; margin:20px; }
          table { border-collapse: collapse; width: 60%; margin-bottom:20px; }
          th, td { border: 1px solid #ccc; padding: 6px 8px; text-align: left;}
          th { background:#f2f2f2; }
          .mini { font-size:0.9em; color:#666; }
        </style>
      </head>
      <body>
        <h1>Mesures de température</h1>
        <xsl:for-each select="/*/mesure">
          <div class="mesure">
            <h2>Date: <xsl:value-of select="@date"/></h2>
            <table>
              <tr><th>Ville</th><th>Température (°C)</th></tr>
              <xsl:for-each select="ville">
                <tr>
                  <td><xsl:value-of select="@nom"/></td>
                  <td><xsl:value-of select="@temperature"/></td>
                </tr>
              </xsl:for-each>
            </table>

            <div class="mini">
              <strong>Min:</strong>
              <xsl:call-template name="min">
                <xsl:with-param name="nodes" select="ville/@temperature"/>
              </xsl:call-template>
              <br/>
              <strong>Max:</strong>
              <xsl:call-template name="max">
                <xsl:with-param name="nodes" select="ville/@temperature"/>
              </xsl:call-template>
              <br/>
              <strong>Moyenne:</strong>
              <xsl:call-template name="avg">
                <xsl:with-param name="nodes" select="ville/@temperature"/>
              </xsl:call-template>
            </div>
          </div>
        </xsl:for-each>
      </body>
    </html>
  </xsl:template>

  <xsl:template name="min">
    <xsl:param name="nodes"/>
    <xsl:choose>
      <xsl:when test="not($nodes)"><xsl:text>n/a</xsl:text></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="first" select="number($nodes[1])"/>
        <xsl:call-template name="min-rec">
          <xsl:with-param name="current" select="$first"/>
          <xsl:with-param name="rest" select="$nodes[position() &gt; 1]"/>
        </xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="min-rec">
    <xsl:param name="current"/>
    <xsl:param name="rest"/>
    <xsl:choose>
      <xsl:when test="not($rest)"><xsl:value-of select="$current"/></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="first" select="number($rest[1])"/>
        <xsl:variable name="new2">
          <xsl:choose>
            <xsl:when test="number($first) &lt; number($current)"><xsl:value-of select="$first"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="$current"/></xsl:otherwise>
          </xsl:choose>
        </xsl:variable>
        <xsl:call-template name="min-rec">
          <xsl:with-param name="current" select="number($new2)"/>
          <xsl:with-param name="rest" select="$rest[position() &gt; 1]"/>
        </xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="max">
    <xsl:param name="nodes"/>
    <xsl:choose>
      <xsl:when test="not($nodes)"><xsl:text>n/a</xsl:text></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="first" select="number($nodes[1])"/>
        <xsl:call-template name="max-rec">
          <xsl:with-param name="current" select="$first"/>
          <xsl:with-param name="rest" select="$nodes[position() &gt; 1]"/>
        </xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="max-rec">
    <xsl:param name="current"/>
    <xsl:param name="rest"/>
    <xsl:choose>
      <xsl:when test="not($rest)"><xsl:value-of select="$current"/></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="first" select="number($rest[1])"/>
        <xsl:variable name="new2">
          <xsl:choose>
            <xsl:when test="number($first) &gt; number($current)"><xsl:value-of select="$first"/></xsl:when>
            <xsl:otherwise><xsl:value-of select="$current"/></xsl:otherwise>
          </xsl:choose>
        </xsl:variable>
        <xsl:call-template name="max-rec">
          <xsl:with-param name="current" select="number($new2)"/>
          <xsl:with-param name="rest" select="$rest[position() &gt; 1]"/>
        </xsl:call-template>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <xsl:template name="avg">
    <xsl:param name="nodes"/>
    <xsl:choose>
      <xsl:when test="not($nodes)"><xsl:text>n/a</xsl:text></xsl:when>
      <xsl:otherwise>
        <xsl:variable name="sum" select="sum($nodes)"/>
        <xsl:variable name="count" select="count($nodes)"/>
        <xsl:value-of select="format-number($sum div $count, '0.0')"/>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

</xsl:stylesheet>
