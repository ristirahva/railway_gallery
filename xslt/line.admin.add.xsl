<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<!--
 <xsl:include href="includes/header.xsl"/>
-->
 <xsl:output encoding="koi8-r" />

 <xsl:template match="line">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
      Направления
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     <xsl:value-of select="@name"/>
    </div>

    <form method="post" action="/cgi-bin/gallery/line.pl?mode=list">
     <div class="header">Редактировать запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Название:
        <input name="name" type="text" />
       </td>
       <td>
        Описание:
        <textarea name="description">
        </textarea>
       </td>
       <td>
        <input name="insert" value="Добавить" type="submit"/>
       </td>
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
     <a href="/cgi-bin/gallery/station.pl?lineid={@ID}">
      <xsl:value-of select="@Name"/>
     </a>
    </td>
    <td>
     <input name="edit" type="radio" value="{@ID}" />
    </td>
    <td>
     <input name="delete" type="checkbox" value="{@ID}" />
    </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
