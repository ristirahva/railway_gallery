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
    <form method="post" action="/cgi-bin/gallery/album.pl">
      <input name="name" type="hidden" value="{@name}" />
      <input name="id" type="hidden" value="{@id}" />
      <input name="delete" type="hidden" value="{@id}" />
      <input name="id" type="hidden" value="{@id}" />
      <table>
       <tr>
        <td>
         Название: 
        </td>
        <td>
         <xsl:value-of select="@name"/>
        </td>
       </tr>
       <tr>
        <td>
         Категория: 
        </td>
        <td>
         <xsl:choose>
          <xsl:when test="@groupname!=''">
           <xsl:value-of select="@groupname"/>
          </xsl:when>
          <xsl:otherwise>
           нет
          </xsl:otherwise> 
         </xsl:choose>
        </td>
       </tr>
      </table>
      <table>
       <tr> 
        <td>
         <input name="edit" value="Изменить" type="submit"/>
        </td>
        <td>
         <input name="rm" value="Удалить" type="submit"/>
        </td>
       </tr>
       </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
