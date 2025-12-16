<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="railway">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
      Железная дорога: добавление
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Железная дорога: добавление
    </div>
    <form method="post" name="/cgi-bin/gallery/railway/pl">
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
        Название:
       </td>
       <td>
        <input name="name" type="text" />
       </td>
     </tr>
     <tr>
       <td>
         Год создания:
       </td>
       <td>
         <input name="creationyear" type="text" size="4" maxlength="4"/>
       </td>
     </tr>
     <tr>
       <td>
         Год ликвидации:
       </td>
       <td>
         <input name="destroyyear" type="text" size="4" maxlength="4"/>
       </td>
     </tr>
     <tr>
       <td>
        Описание:
      </td>
      <td>
        <textarea name="description">
        </textarea>
       </td>
     </tr>
     <tr> 
       <td>
        <input name="insert" value="Добавить" type="submit" />
       </td>
       <td>
        <input name="list" value="Назад" type="submit" />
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

 <xsl:template match="countries/list">
  <option value="{@id}">
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
