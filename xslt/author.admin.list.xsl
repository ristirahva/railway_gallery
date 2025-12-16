<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="author">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
      Список авторов
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список авторов
    </div>
    <form method="post" action="/cgi-bin/gallery/author.pl">
     <xsl:apply-templates select="authors"/>
     <table>
      <tr>
       <td>
        <input name="add" value="Добавить" type="submit" />
       </td>
       <td>
        <input name="rm" value="Удалить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="authors">
  <table>
   <xsl:apply-templates select="list"/>
  </table>
 </xsl:template>

 <xsl:template match="list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/author.pl?show=1&amp;id={@id}">
     <xsl:value-of select="@surname"/>
    </a>
   </td>
   <td>
    <xsl:value-of select="@name"/>
   </td>
   <td>
    <xsl:value-of select="@fathername"/>
   </td>
   <td>
    <xsl:value-of select="@groupname"/>
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@id}" />
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
