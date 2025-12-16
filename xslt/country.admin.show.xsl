<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="country">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Страна
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Страна: просмотр
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="get" action="/cgi-bin/gallery/country.pl">
      <input name="name" type="hidden" value="{@name}" />
      <input name="name_orig" type="hidden" value="{@name_orig}" />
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
         Национальное название: 
        </td>
        <td>
         <xsl:value-of select="@name_orig"/>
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
         <input name="regions" value="Регионы" type="submit"/>
        </td>
        <td>
         <input name="railways" value="Железные дороги" type="submit"/>
        </td>
       </tr>
       </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
