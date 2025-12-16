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
    <link rel="stylesheet" type="text/css" href="/styles/railways.css" />
    <title>
     Направления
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
    <form method="get" action="/cgi-bin/gallery/line.pl?mode=update">
     <div class="header">Редактировать запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <input name="showid" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input name="name" type="text" value="{@name}"/>
       </td>
       <td>
        Описание:
       </td>
       <td>
        <textarea name="description">
         <xsl:value-of select="@description"/>
        </textarea>
       </td>
      </tr>
     </table>
     <table>     
      <tr>
       <td>
        <input name="show" value="Отменить" type="submit"/>
       </td>
       <td>
        <input name="update" value="Изменить" type="submit"/>
       </td>
      </tr>
     </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
