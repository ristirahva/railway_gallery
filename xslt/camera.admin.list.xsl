<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="camera">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Список фотокамер
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список фотокамер
    </div>
    <form method="post" action="/cgi-bin/gallery/camera.pl">
    <table align="center" border="1" class="list_table">
     <tr>
      <th>Производитель</th>
      <th>Фотокамера</th>
      <th>Количество фотографий</th>
      <th>Удалить</th>
     </tr>
     <xsl:apply-templates select="cameras"/>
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

 <xsl:template match="cameras">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="cameras/list">
  <tr>
   <td>
     <xsl:value-of select="@manufacturername" />
    </td>
    <td> 
    <a href="/cgi-bin/gallery/camera.pl?show=1&amp;id={@id}">
     <xsl:value-of select="@name"/>
     <xsl:text> </xsl:text>
     <xsl:value-of select="@focuswide"/>
     <xsl:if test="@focustele!='0'">
      -
      <xsl:value-of select="@focustele"/>
     </xsl:if>
     /
     <xsl:value-of select="@aperturewide"/>
     <xsl:if test="@aperturetele!='0.0'">
      -
      <xsl:value-of select="@aperturetele"/>
     </xsl:if>
    </a>
   </td>
   <td>
    <a href="http://km.spb.ru/cgi-bin/gallery/photo.pl?searchcameraid={@id}">
     <xsl:value-of select="@photocount"/>
    </a>
   </td>
   <td>
    <xsl:choose>
     <xsl:when test="@photocount='0'">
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
