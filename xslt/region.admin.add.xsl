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
     Добавление региона
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Добавление региона
    </div>
    <form method="post" action="/cgi-bin/gallery/region.pl">
    <div class="header">Добавить новую запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Страна: 
       </td>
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
        <input name="code" type="text" maxlength="4" />
       </td> 
      </tr>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input name="name" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Национальное название:
       </td>
       <td>
        <input name="nationalname" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        <input name="insert" value="Добавить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="regions">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="regions/list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/region.pl?mode=edit&amp;id={@id}">
     <xsl:value-of select="@countryname" />
     / 
     <xsl:value-of select="@name"/>
    </a>
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@id}" />
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="countries/list">
  <option value="{@id}">
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
