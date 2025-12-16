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
      Железная дорога: изменение
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Железная дорога: изменение
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

  <xsl:template match="record">
    <form method="post" name="/cgi-bin/gallery/railway/pl">
    <input type="hidden" name="id" value="{@id}" />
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
         <input name="name" value="{@name}" type="text" />
       </td>
     </tr>
     <tr>
       <td>
         Год создания:
       </td>
       <td>
         <input name="creationyear" value="{@creationyear}" type="text" />
       </td>
     </tr>
     <tr>
       <td>
         Год ликвидации:
       </td>
       <td>
         <input name="destroyyear" value="{@destroyyear}" type="text" />
       </td>
     </tr>
     <tr>
       <td>
         Описание:
       </td>
     </tr>
     <tr>
       <td>
         <textarea name="description">
           <xsl:value-of select="@description"/>
         </textarea>
       </td> 
       <td>
        <input name="update" value="Изменить" type="submit" />
       </td>
       <td>
        <input name="list" value="Назад" type="submit" />
       </td>
      </tr>
     </table>
    </form>
  </xsl:template>

 <xsl:template match="countries/list">
  <option value="{@id}">
   <xsl:if test="@id = //railway/record/@countryid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
