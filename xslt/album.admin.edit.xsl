<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="album">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Альбом
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Альбом: редактирование
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="get" action="/cgi-bin/gallery/album.pl">
      <input type="hidden" name="id" value="{@id}" />
      <div class="header">Альбом: редактирование</div>
      <table>
       <tr>
        <td>
         Название: 
        </td>
        <td>
         <input type="text" name="name" value="{@name}"/>
        </td>
        <td>
         Категория:
        </td>
        <td>
         <xsl:apply-templates select="//groupalbum"/>
        </td>
       </tr>
      </table>
      <table>
       <tr> 
        <td>
         <input name="update" value="Изменить" type="submit"/>
        </td>
        <td>
         <input name="show" value="Назад" type="submit"/>
        </td>
       </tr>
       </table>
    </form>
 </xsl:template>

 <xsl:template match="groupalbum">
  <select name="albumgroupid">
   <option value="0">нет</option>
   <xsl:apply-templates select="group"/>
  </select>
 </xsl:template>

 <xsl:template match="group">
  <option value="{@id}">
   <xsl:value-of select="@name"/>
   <xsl:if test="@id = //album/record/@categoryid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
  </option>
 </xsl:template>

</xsl:stylesheet>
