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
     <xsl:value-of select="@name"/>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     <xsl:value-of select="@name"/>
    </div>
    <form method="post" action="/cgi-bin/gallery/railway.pl">
      <table>
        <xsl:apply-templates select="columns"/>
        <tr>
          <td>
            <input name="add" value="Добавить" type="submit" />
          </td>
          <td>
            <input name="rm" value="Удалить" type="submit" />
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

 <xsl:template match="columns/list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/railway.pl?show=1&amp;id={@id}">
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
