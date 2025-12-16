<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="log">
  <html>
   <header>
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <title>
     Статистика
    </title>
   </header>
   <body>
    <div class="header_main">Статистика</div>
    <form method="GET" action="/cgi-bin/admin/logManager.pl">
     <table border="1" width="100%">
      <tr>
       <th>Дата</th><th>Время</th><th>Агент</th><th>Документ</th><th>Уд. адрес</th><th>Со страницы</th><th>Удалить</th>
      </tr>
      <xsl:apply-templates select="access"/>
     </table>   
     <input type="submit" value="Удалить" />
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="access">
  <tr>
   <td>
    <xsl:value-of select="@date"/>
   </td>
   <td>
    <xsl:value-of select="@time"/>
   </td>
   <td>
    <xsl:value-of select="@userAgent"/>
   </td>
   <td>
    <a href="{@documentUri}">
     <xsl:value-of select="@documentUri"/>
    </a>
   </td>
   <td>
    <xsl:value-of select="@remoteAddr"/>
   </td>
   <td>
    <a href="{@httpReferer}">
     <xsl:value-of select="substring(@httpReferer,1,41)"/>
    </a>
   </td>
   <td>
    <input type="checkbox" name="delete" value="{@ID}"/>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
