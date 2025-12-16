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
     Данные о регионе
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Регион
    </div>
    <div class="header">Данные о регионе</div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/region.pl">
     <input name="countryid" type="hidden" value="{@countryid}" />
     <input name="id" type="hidden" value="{@id}" />
     <input name="delete" type="hidden" value="{@id}" />
     <input name="name" type="hidden" value="{@name}" />
     <input name="description" type="hidden" value="{@description}" />
     <table>
      <tr>
       <td>
        Страна:
       </td>
       <td>
         <xsl:value-of select="@countryname"/>
       </td>
      </tr>
      <tr> 
       <td>
        Код:
       </td>
       <td>
        <xsl:choose>
          <xsl:when test="@code != ''">
            <xsl:value-of select="@code"/>
          </xsl:when>
          <xsl:otherwise>
            нет
          </xsl:otherwise>
        </xsl:choose>
       </td>
      </tr>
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
        <xsl:value-of select="@nationalname"/>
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

</xsl:stylesheet>
