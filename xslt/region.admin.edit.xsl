<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="region">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Редактирование данных региона
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Редактирование данных региона
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="get" action="/cgi-bin/gallery/region.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>Страна:</td>
       <td>
        <select name="countryid">
         <xsl:apply-templates select="//countries/list"/>
        </select>
       </td>
      </tr>
      <tr>
       <td>
        Код:
       </td>
       <td>
        <input type="text" name="code" value="{@code}"/>
       </td>
      </tr>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input type="text" name="name" value="{@name}" />
       </td>
      </tr>
      <tr>
       <td>
        Национальное название:
       </td>
       <td>
        <input type="text" name="nationalname" value="{@nationalname}" />
       </td>
      </tr>
      <tr>
       <td>
        Описание:
       </td>
       <td>
        <input type="text" name="description" value="{@description}" />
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

 <xsl:template match="countries/list">
  <option value="{@id}">
   <xsl:if test="@id = //region/record/@countryid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name"/>
  </option>
 </xsl:template>

</xsl:stylesheet>
