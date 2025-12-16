<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />
 <xsl:template match="line">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Направления
    </title>
   </header>
   <body>
    <div class="header_main">
     Направления
    </div>
    <xsl:copy-of select="document('includes/search.xsl')"/>
    <table align="center">
     <xsl:apply-templates select="columns"/>
    </table>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="list">
  <tr>
    <td>
     <a href="/cgi-bin/station.pl?lineid={@id}&amp;list=1">
      <xsl:value-of select="@name"/>
     </a>
    </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
