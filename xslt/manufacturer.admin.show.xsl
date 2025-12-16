<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="manufacturer">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Производитель фототехники
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Производитель: просмотр
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="get" action="/cgi-bin/gallery/manufacturer.pl">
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
      </table>
      <table>
       <tr> 
        <td>
         <input name="edit" value="Изменить" type="submit"/>
        </td>
        <td>
         <input name="rm" value="Удалить" type="submit"/>
        </td>
        <td>
         <input name="cameras" value="Фотокамеры" type="submit"/>
        </td>
        <td>
         <input name="lenses" value="Объективы" type="submit"/>
        </td>
       </tr>
       </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
