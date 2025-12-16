<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:include href="includes/error.xsl"/>
 <xsl:output encoding="koi8-r" />

 <xsl:template match="photo">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Альбомы
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <div class="header_main">
     Альбомы
    </div>
    <xsl:apply-templates select="/photo/error"/>
    <form method="post" action="/cgi-bin/gallery/photo.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table  align='center' width='30%' class='preview'>
      <tr>
       <td align="center">
        <img src="/gallery/{@previewname}" /> 
       </td>
      </tr>
      <tr>
       <td>
         <xsl:value-of select="//author/@surname"/>
         <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
         <xsl:value-of select="//author/@name"/>
       </td>
      </tr>
      <tr>
       <td class='place'>
         <xsl:value-of select="//region/@name"/>
       </td>
      </tr>
      <tr>
       <td class='subscription'>
        <xsl:value-of select="@name" />
       </td>
      </tr>
     </table>
     <br/>
     <table align="center">
      <caption class="caption_albums">
       Альбомы
      </caption>
      <xsl:apply-templates select="//albums/list"/>
     </table>
     <br/>
     <table>
      <tr>
       <td>
        <input type="submit" name="updatealbums" value="Изменить" /> 
       </td>
       <td>
        <input type="submit" name="list" value="Список" /> 
       </td>
      </tr>
     </table>
    </form>
 </xsl:template>

 <xsl:template match="photos">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="photos/list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/photo.pl?mode=edit&amp;id={@ID}">
     <xsl:value-of select="@photoname" />
     / 
     <xsl:value-of select="@name"/>
    </a>
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@id}" />
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="authors/list">
  <option value="{@id}">
   <xsl:value-of select="@surname" />
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="albums/list">
  <tr>
   <td>
    <xsl:value-of select="@name" />
   </td>
   <td>
    <xsl:choose>
     <xsl:when test="@included='true'">
      <input name="albumids" type="checkbox" value="{@id}" checked="true"/>
     </xsl:when>
     <xsl:otherwise>
      <input name="albumids" type="checkbox" value="{@id}" />
     </xsl:otherwise>
    </xsl:choose>
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="regions/list">
  <option value="{@id}">
   <xsl:if test="@id = //photo/record/region/@id">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@countryname" />
   /
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
