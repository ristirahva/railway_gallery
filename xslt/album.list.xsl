<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="album">
  <html>
   <head>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Список альбомов
    </title>
   </head>
   <body>
    <div class="header_main">
     Список альбомов
    </div>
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
    <a href="/cgi-bin/album.pl?photos=1&amp;id={@id}">
     <xsl:value-of select="@name"/> (<xsl:value-of select="@count"/>)
    </a>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
