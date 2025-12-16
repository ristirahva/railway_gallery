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
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Направления
    </div>
    <form method="post" action="/cgi-bin/gallery/station.pl?mode=list">
     <div id="search" align="right">
      Поиск станции:
      <input type="text" name="stationname" size="20"/>
      <input type="submit" value="Найти"/>
     </div>
    </form>
    <form method="post" action="/cgi-bin/gallery/line.pl?mode=edit">
     <table border="0" align="center">
<!--
      <th>Название</th>
      <th>Удалить</th>
-->
      <xsl:apply-templates select="columns"/>
     </table>
     <table class="buttons" align="center">
      <tr>
       <td>
         <input name="add" value="Добавить" type="submit"/>
       </td>
<!--
       <td>
         <input name="rm" value="Удалить" type="submit"/>
       </td>
-->
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="list">
  <tr>
    <td>
     <a href="/cgi-bin/gallery/line.pl?id={@id}&amp;show=1">
      <xsl:value-of select="@name"/>
     </a>
    </td>
<!--
    <td>
     <input name="delete" type="checkbox" value="{@id}" />
    </td>
-->
  </tr>
 </xsl:template>

</xsl:stylesheet>
