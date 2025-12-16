<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <title>
     Список станций
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список станций
    </div>
    <form method="get" action="/cgi-bin/gallery/station.pl">
      <input type="hidden" name="lineid" value="{@lineid}" />
      <table>
        <tr>
          <th>Название</th>
          <th>Направление</th>
          <th>Железная дорога</th>
          <th>Регион</th>
          <th>Добавить</th>
        </tr>
        <xsl:apply-templates select="columns"/>
      </table>
      <input name="insertex" value="Добавить к направлению" type="submit" />
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
   <input type="hidden" name="lineid" value="{@lineid}" />
   <input type="hidden" name="linename" value="{@linename}" />
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="columns/list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@id}">
     <xsl:value-of select="@categorychortcame"/>
     <xsl:text> </xsl:text>
     <xsl:value-of select="@name"/>
    </a>
   </td>
   <td>
    <xsl:value-of select="@linename"/> 
   </td>
   <td>
    <xsl:value-of select="@railwayname"/> 
   </td>
   <td>
    <xsl:value-of select="@regionname"/> 
   </td>
   <td>
    <input name="stationid" type="radio" value="{@id}" />
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
