<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="category">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
      Тип станции: изменить
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Тип станции: изменение
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/category.pl">
      <input name="id" type="hidden" value="{@id}" />
      <table>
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
         Сокращение: 
        </td>
        <td>
         <input name="shortname" value="{@shortname}" size="5" type="text" />
        </td>
       </tr>
      </table>
      <table>
       <tr>
        <td>
         <input name="list" size="20" value="Список" type="submit"/>
        </td>
        <td>
         <input name="update" size="20" value="Изменить" type="submit"/>
        </td>
       </tr>
      </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
