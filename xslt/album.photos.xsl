<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="/">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     <xsl:value-of select="album/@name"/>
    </title>
   </header>
   <body>
    <div class="header_main">
     <xsl:value-of select="album/@name"/>
    </div>
      <xsl:apply-templates select="//photos"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="photos">
  <table align='center'>
   <xsl:apply-templates select="list"/>
  </table>
 </xsl:template>

 <xsl:template match="photos/list">
<!-- dirty hack! -->
    <xsl:if test="(position()) mod 3 = 1">
      <xsl:text disable-output-escaping="yes">&lt;tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
   <td class='preview_container'>
     <table align='center' width='90%' class='preview_table'>
       <tr>
         <td>
           <a href="/cgi-bin/photo.pl?showpic=1&amp;id={@id}&amp;albumid={//album/@id}">     
              <img src="/{//photos/@path}{@previewname}" />
           </a>
         </td>
       </tr>
       <tr>
         <td class='subscription'>
           <xsl:value-of select="position()"/>
           <xsl:text>. </xsl:text>
           <xsl:value-of select="@name"/>
         </td>
       </tr>
       <tr>
         <td class='place'>
           <xsl:if test="@place!=''">
             <xsl:value-of select="@place"/>
             <xsl:text>, </xsl:text>
           </xsl:if>
           <xsl:apply-templates select="region"/>
         </td>
       </tr>
       <tr>
         <td class='date'>
           <xsl:value-of select="substring(@creation,1,10)"/>
           <xsl:text>, </xsl:text>
           <xsl:apply-templates select="author"/>                   
         </td>
       </tr>
     </table>
   </td>
<!-- dirty hack! -->
    <xsl:if test="(position()+3) mod 3 = 0">
      <xsl:text disable-output-escaping="yes">&lt;/tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
 </xsl:template>

 <xsl:template match="authors">
   <select name="searchauthorid">
     <option value="0">все</option>
     <xsl:apply-templates select="list"/>
   </select>
 </xsl:template>

 <xsl:template match="authors/list">
  <option value="{@id}">
   <xsl:value-of select="@surname" />
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="author">
   <xsl:value-of select="@surname"/>
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@name"/>
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@fathername"/>
 </xsl:template>

 <xsl:template match="albums">
   <select name="searchalbumid">
     <option value="0">все</option>
     <xsl:apply-templates select="list"/>
   </select>
 </xsl:template>

 <xsl:template match="albums/list">
  <option value="{@id}">
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="album">
   <xsl:value-of select="@name"/>
 </xsl:template>

 <xsl:template match="region">
   <xsl:apply-templates select="country"/>
   <xsl:if test="@name != ''">
     <xsl:text>, </xsl:text> 
     <xsl:value-of select="@name"/>
   </xsl:if>
 </xsl:template>

 <xsl:template match="country">
   <xsl:value-of select="@name"/>
 </xsl:template>

 <xsl:template match="regions">
   <select name="searchregionid">
     <option value="0">все</option>
     <xsl:apply-templates select="list"/>
   </select>
 </xsl:template>

 <xsl:template match="regions/list">
   <option value="{@id}">
     <xsl:if test="@id = //search/@regionid">
       <xsl:attribute name="selected" value="on"/>
     </xsl:if>
     <xsl:value-of select="@countryname"/>
     /
     <xsl:value-of select="@name"/>
   </option>
 </xsl:template>

 <xsl:template match="paging">
   <div>
     <xsl:apply-templates select="list"/>
   </div>
 </xsl:template>

 <xsl:template match="paging/list">
  <span>
    [
    <a href="/cgi-bin/gallery/photo.pl?from={@from}&amp;searchname={//search/@name}&amp;searchplace={//search/@place}&amp;searchregionid={//search/@regionid}">
      <xsl:value-of select="@from+1"/>
      -
      <xsl:value-of select="@to+1"/>
    </a>
    ]
  </span>
 </xsl:template>

 <!--
 <xsl:template name="paging">
     <xsl:param name="from"/>
     <xsl:param name="total"/>
     <td>
       <xsl:value-of select="$from"/>
       -
       <xsl:choose>
         <xsl:when test="$total &lt; $from + 9">
           <xsl:value-of select="$total"/>
         </xsl:when>
         <xsl:otherwise>
           <xsl:value-of select="$from + 9"/>
           <xsl:call-template name="paging">
             <xsl:with-param name="from" select="$from+10"/>
             <xsl:with-param name="total" select="$total"/>
           </xsl:call-template>
         </xsl:otherwise>
       </xsl:choose>
     </td>
 </xsl:template>
 -->

</xsl:stylesheet>
