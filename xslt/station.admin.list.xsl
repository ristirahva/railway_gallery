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
       <xsl:value-of select="columns/@linename"/>
     </xsl:if>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список станций
      <xsl:if test="@lineid!=''">
       по направлению
       <xsl:value-of select="columns/@linename"/>
     </xsl:if>
    </div>
    <form method="post" action="/cgi-bin/gallery/station.pl">
      <input type="hidden" name="railwayid" value="{@railwayid}" />
      <input type="hidden" name="regionid" value="{@regionid}" />
      <table>
        <xsl:apply-templates select="columns"/>
        <tr>
          <td>
            <input name="rm" value="Удалить" type="submit" />
          </td>
        </tr>
      </table>
      <xsl:choose>
        <xsl:when test="@lineid=''">
          <input name="add" value="Добавить" type="submit" />
        </xsl:when>
        <xsl:otherwise>
          <input name="add" value="Добавить новую" type="submit" />
          <input name="addex" value="Добавить существующую" type="submit" />
        </xsl:otherwise> 
      </xsl:choose>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:if test="@lineid!=''">
   <input type="hidden" name="lineid" value="{@lineid}" />
   <input type="hidden" name="linename" value="{@linename}" />
  </xsl:if>
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="columns/list">
  <tr>
   <td style="padding-left: 15px; padding-top: 5px; padding-bottom:5px; padding-right: 5px; font-face: Arial">
    <xsl:choose>
     <xsl:when test="@iselectric='1'">
      <xsl:attribute name="bgcolor">#ddbbbb</xsl:attribute>
      </xsl:when>
      <xsl:otherwise>
       <xsl:attribute name="bgcolor">#bbddbb</xsl:attribute>
      </xsl:otherwise>
     </xsl:choose>
    <xsl:if test="@isexists='0'">
      <xsl:attribute name="class">nonexist</xsl:attribute>
    </xsl:if>
    <xsl:if test="@categoryshortname='ст.'">
      <xsl:attribute name="class">station</xsl:attribute>
    </xsl:if>
    <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@id}&amp;lineid={//station/@lineid}">
     <xsl:value-of select="@name"/>
     <xsl:text> </xsl:text>
     <xsl:value-of select="@categoryshortname"/>
    </a>
   </td>
   <td>
     <xsl:apply-templates select="node"/>
   </td>
   <td style="font-size: 10px">
     (<xsl:value-of select="@count"/> фото)
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@id}" />
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="node">
   <table>
     <xsl:apply-templates select="list"/>
   </table>
 </xsl:template>

 <xsl:template match="node/list">
  <tr>
   <td>
    <b>
     -- &gt;&gt;
     направление
     <a href="/cgi-bin/gallery/line.pl?stations=1&amp;id={@lineid}">
      <xsl:value-of select="@linename"/>
     </a>
    </b>
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
