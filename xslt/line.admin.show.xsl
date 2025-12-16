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
      Направление
      <xsl:value-of select="record/@name" />
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     <xsl:value-of select="Направление"/>
    </div>

    <xsl:apply-templates select="record"/>     

   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/line.pl">
     <div class="header">
       Направление
       <xsl:value-of select="@name" />
     </div>
     <input name="id" type="hidden" value="{@id}" />
     <input name="delete" type="hidden" value="{@id}" />
     <input name="name" type="hidden" value="{@name}" />
     <input name="description" type="hidden" value="{@description}" />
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
        Описание:
       </td>
       <td>
        <xsl:value-of select="@description"/>
       </td>
      </tr>
     </table>
     <table>
      <tr>
       <td>
        <input name="add" value="Добавить" type="submit"/>
       </td>
       <td>
        <input name="edit" value="Изменить" type="submit"/>
       </td>
       <td>
        <input name="rm" value="Удалить" type="submit"/>
       </td>
       <td>
        <input name="stations" value="Список станций" type="submit"/>
       </td>
      </tr>
     </table>
    </form>
 </xsl:template>
 
 <xsl:template match="list">
 </xsl:template>

</xsl:stylesheet>
