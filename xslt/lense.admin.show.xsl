<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="lense">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Объектив
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Объектив
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/lense.pl">
     <input name="photomanufacturerid" type="hidden" value="{@photomanufactirerid}" />
     <input name="id" type="hidden" value="{@id}" />
     <input name="delete" type="hidden" value="{@id}" />
     <input name="name" type="hidden" value="{@name}" />
     <table>
      <tr>
       <td>
        Производитель:
       </td>
       <td>
         <xsl:value-of select="@photomanufacturername"/>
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
        Фокусное расстояние:
       </td>
       <td>
        <xsl:value-of select="@focuswide"/>
        <xsl:if test="@focustele!='0'">
         -
         <xsl:value-of select="@focustele"/>
        </xsl:if>
       </td>
      </tr>
      <tr>  
       <td>
        Светосила:
       </td>
       <td>
        <xsl:value-of select="@aperturewide"/>
        <xsl:if test="@focustele!='0'">
         -
         <xsl:value-of select="@aperturetele"/>
        </xsl:if>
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
