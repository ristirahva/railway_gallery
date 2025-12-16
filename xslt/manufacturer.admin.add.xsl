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
     Производитель: добавление
    </div>
    <form method="get" action="/cgi-bin/gallery/manufacturer.pl">
    <div class="header">Добавить новую запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Название: 
        <input name="name" type="text" />
       </td>
       <td>
        <input name="insert" value="Добавить" type="submit"/>
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

</xsl:stylesheet>
