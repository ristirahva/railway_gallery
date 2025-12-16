<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="menu">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <title>
     <xsl:value-of select="@name"/>
    </title>
   </header>
   <body>
    <div class="header_main">
     <xsl:value-of select="@name"/>
    </div>
<!--
    <table>
     <xsl:apply-templates select="columns"/>
    </table>
-->
    <hr />
    <table>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/country.pl?list=1">
         Страны
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/region.pl?list=1">
         Регионы
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/railway.pl?list=1">
         Железные дороги
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/line.pl?list=1">
         Линии
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/category.pl?list=1">
         Типы станций
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/author.pl?list=1">
         Авторы
        </a>
       </td>
      </tr>
      <tr>
       <td>
        <a href="/cgi-bin/gallery/photo.pl?list=1">
         Фотографии
        </a>
       </td>
      </tr>
    </table>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/{@ScriptName}?id={@ID}&amp;mode=list">
     <xsl:value-of select="@Name"/>
    </a>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
