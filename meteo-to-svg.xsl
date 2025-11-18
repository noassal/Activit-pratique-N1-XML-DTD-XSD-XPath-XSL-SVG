<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:svg="http://www.w3.org/2000/svg"
    xmlns="http://www.w3.org/2000/svg"
    exclude-result-prefixes="svg">

  <xsl:output method="xml" encoding="UTF-8" indent="yes"/>

  <xsl:param name="scale" select="8"/>

  <xsl:template match="/">
    <xsl:for-each select="/*/mesure">
      <xsl:variable name="date" select="@date"/>
      <xsl:variable name="barWidth" select="40"/>
      <xsl:variable name="gap" select="20"/>
      <xsl:variable name="n" select="count(ville)"/>
      <xsl:variable name="width" select="$n * ($barWidth + $gap) + 60"/>
      <xsl:variable name="height" select="350"/>
      <svg:svg xmlns:svg="http://www.w3.org/2000/svg"
               width="{string($width)}" height="{string($height)}"
               viewBox="0 0 {$width} {$height}">
        <svg:title>
          <xsl:text>Histogramme - </xsl:text><xsl:value-of select="$date"/>
        </svg:title>

        <svg:line x1="30" y1="{ $height - 40 }" x2="{ $width - 30 }" y2="{ $height - 40 }" stroke="#333" stroke-width="1"/>
        <svg:text x="10" y="{ $height - 40 }" font-size="12">0</svg:text>

        <xsl:for-each select="ville">
          <xsl:variable name="i" select="position() - 1"/>
          <xsl:variable name="temp" select="number(@temperature)"/>
          <xsl:variable name="h" select="$temp * $scale"/>
          <xsl:variable name="x" select="30 + $i * ($barWidth + $gap)"/>
          <xsl:variable name="y" select="$height - 40 - $h"/>

          <svg:g>
            <svg:rect x="{ $x }" y="{ $height - 40 }" width="{ $barWidth }" height="0" rx="4" ry="4">
              <svg:animate attributeName="y" from="{ $height - 40 }" to="{ $y }" dur="1s" fill="freeze"/>
              <svg:animate attributeName="height" from="0" to="{ $h }" dur="1s" fill="freeze"/>
            </svg:rect>

            <svg:text x="{ $x + ($barWidth div 2) }" y="{ $y - 6 }" font-size="12" text-anchor="middle">
              <xsl:value-of select="@temperature"/>
              <svg:animate attributeName="y" from="{ $height - 40 }" to="{ $y - 6 }" dur="1s" fill="freeze"/>
            </svg:text>

            <svg:text x="{ $x + ($barWidth div 2) }" y="{ $height - 20 }" font-size="12" text-anchor="middle">
              <xsl:value-of select="@nom"/>
            </svg:text>
          </svg:g>
        </xsl:for-each>

        <svg:text x="{ $width div 2 }" y="20" font-size="16" text-anchor="middle" font-weight="bold">
          <xsl:value-of select="concat('Date: ', $date)"/>
        </svg:text>

      </svg:svg>

      <xsl:if test="position() != last()">
        <xsl:text>&#10;</xsl:text>
      </xsl:if>
    </xsl:for-each>
  </xsl:template>

</xsl:stylesheet>
