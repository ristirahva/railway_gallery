<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Список станций
     <xsl:if test="@lineid!=''">
       по направлению
       <xsl:value-of select="@linename"/>
     </xsl:if>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <br />
    <br />
    <br />
    <br />
    <br />
    <div class="header_main">
     Список станций
    </div>
    <table align="center">
      <xsl:apply-templates select="columns"/>
    </table>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:if test="@lineid!=''">
   <div class='header'>
    Направление: 
    <xsl:value-of select="@linename"/>
   </div>
  </xsl:if>
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="columns/list">
  <tr>
   <xsl:choose>
    <xsl:when test="@iselectric='1'">
     <xsl:attribute name="bgcolor">#ddbbbb</xsl:attribute>	
     </xsl:when>
     <xsl:otherwise>
      <xsl:attribute name="bgcolor">#bbddbb</xsl:attribute>
     </xsl:otherwise>
    </xsl:choose>
   <td style="margin-top: 0px; margin-bottom:0px">
    <xsl:value-of select="@code"/>
   </td>
   <td style="padding-left: 15px; padding-top: 5px; padding-bottom:5px; padding-right: 5px; font-face: Arial; margin-top: 0px; margin-bottom:0px">
    <xsl:if test="@categoryshortname='ст.'">
      <xsl:attribute name="class">station</xsl:attribute>
    </xsl:if>
    <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@id}&amp;lineid={//station/@lineid}">
    <xsl:if test="@isexists='0'">
      <xsl:attribute name="class">nonexist</xsl:attribute>
    </xsl:if>
     <xsl:if test="@isexists='0'">
       <xsl:attribute name="class">nonexist</xsl:attribute>
     </xsl:if>
     <xsl:value-of select="@name"/>
     <xsl:text> </xsl:text>
     <xsl:value-of select="@categoryshortname"/>
    </a>
    </td>
    <td style="margin-top: 0px; margin-bottom:0px">
     <xsl:value-of select="@railwayname"/>
   </td>
    <td style="margin-top: 0px; margin-bottom:0px">
     <xsl:value-of select="@regionname"/>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
