<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="groupalbum">
  <html>
   <head>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <title>
      Фотогалерея
    </title>
    <script>
     function render(element) {
      if (element.style.display == 'none') {
         element.style.display = 'block';
      }
      else {
         element.style.display = 'none';
      }
     }
    </script>

   </head>
   <body>
    <table align="center" border="0">
     <tr>
      <td style="height: 60px" class="header_main">
      </td>
     </tr>
     <xsl:apply-templates select="group"/>
    </table>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="group">
  <tr>
   <xsl:variable name="pos" select="concat('group', position())"/>
   <td onClick="render(document.getElementById('{$pos}'))" class="album_group">
    <xsl:value-of select="@name"/>
     <table id="{$pos}" style="display: none">
      <xsl:apply-templates select="columns"/>
     </table>
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="columns">
  <tr>
   <td>
    <xsl:apply-templates select="list"/>
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="list">
  <tr>
   <td class='album'>
    <a href="/cgi-bin/album.pl?photos=1&amp;id={@id}">
     <xsl:value-of select="@name"/>
    </a>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
