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
      Железная дорога: данные
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Железная дорога: данные
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
  <form method="get" name="/cgi-bin/gallery/railway/pl">
   <input type="hidden" name="id" value="{@id}" />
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
         Название:
       </td>
       <td>
         <xsl:value-of select="@name"/>
       </td>
     </tr>
     <tr>
       <td>
          Год создания:
       </td>
       <td>
         <xsl:value-of select="@creationyear"/>
       </td> 
     </tr>
     <tr>
       <td>
          Год ликвидации:
       </td>
       <td>
         <xsl:value-of select="@destroyyear"/>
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
     <tr> 
       <td>
        <input name="add" value="Добавить" type="submit" />
       </td>
       <td>
        <input name="edit" value="Изменить" type="submit" />
       </td>
       <td>
        <input name="rm" value="Удалить" type="submit" />
       </td>
       <td>
        <input name="list" value="К списку" type="submit" />
       </td>
      </tr>
   </table>
  </form>
 </xsl:template>

</xsl:stylesheet>
