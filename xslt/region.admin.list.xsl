<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="region">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Список регионов
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список регионов
    </div>
    <form method="post" action="/cgi-bin/gallery/region.pl">
    <table align="center" border="1" class="list_table">
     <tr>
      <th>Страна</th>
      <th>Регион</th>
      <th>Количество фотографий/станций</th>
      <th>Удалить</th>
     </tr>
     <xsl:apply-templates select="regions"/>
    </table>
    <table align="center">
     <tr>
      <td>
       <input name="rm" value="Удалить" type="submit" />
      </td>
      <td>
       <input name="add" value="Добавить" type="submit" />
      </td>
     </tr>
    </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="regions">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="regions/list">
  <tr>
   <td>
     <xsl:value-of select="@countryname" />
    </td>
    <td> 
    <a href="/cgi-bin/gallery/region.pl?show=1&amp;id={@id}">
     <xsl:value-of select="@name"/>
     <xsl:if test="@nationalname != ''">
      /
      <xsl:value-of select="@nationalname"/>
     </xsl:if>
    </a>
   </td>
   <td>
    (
    <a href="http://km.spb.ru/cgi-bin/gallery/photo.pl?searchregionid={@id}">
     <xsl:value-of select="@photocount"/>
    </a>
    /
    <xsl:value-of select="@stationcount"/>
    )
   </td>
   <td>
    <xsl:choose>
     <xsl:when test="@photocount='0' and @stationcount='0'">
      <input name="delete" type="checkbox" value="{@id}" />
     </xsl:when>
     <xsl:otherwise>
      <xsl:text> </xsl:text>
     </xsl:otherwise>
    </xsl:choose>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
