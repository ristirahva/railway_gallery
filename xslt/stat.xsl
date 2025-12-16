<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="stat">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Статистика по станциям
    </title>
   </header>
   <body>
    <div class="header_main">
     Статистика по станциям
    </div>
    <table align="center">
     <xsl:apply-templates select="list"/>
    </table>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="list">
  <tr>
   <td style="width: 19px; font-size: 16px; font-weight: bold; font-family: Times New Roman, serif">
    <xsl:value-of select="position()"/>.
   </td>
   <td style="font-family: Times New Roman, serif">
    <a href="/cgi-bin/station.pl?show=1&amp;id={@id}">
     <xsl:value-of select="@name"/> (<xsl:value-of select="@count"/>)
    </a>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
