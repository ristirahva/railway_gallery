<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
      <xsl:value-of select="record/@categoryname"/>
      <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
      <xsl:value-of select="record/@name"/>
    </title>
   </header>
   <body>

    <xsl:copy-of select="document('includes/search.xsl')"/>

    <xsl:apply-templates select="record/lines"/>
    <hr />
    <div class="header_main">
      <table align='center'>
        <tr>
          <td class="header_station">
            <xsl:value-of select="record/@categoryname"/>
            <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
            <xsl:value-of select="record/@name"/>
          </td>
        </tr>
        <tr>
          <td>
            <xsl:if test="record/@code != ''">
              <xsl:value-of select="record/@code"/>
              ,
            </xsl:if> 
            <xsl:value-of select="record/@railwayname"/>
          </td>
        </tr> 
        <tr>
          <td>
             <xsl:value-of select="record/@countryname"/>
             <xsl:if test="record/@regionname != ''">
                ,
                <xsl:value-of select="record/@regionname"/>
             </xsl:if>
          </td>
        </tr> 
      </table>
    </div>
    <xsl:apply-templates select="record"/>
    <hr />
    <xsl:apply-templates select="photos"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">

     <table>
      <tr>
       <td colspan="5">
        <xsl:copy-of select="comment"/>
       </td>
      </tr>
     </table>
 </xsl:template>

 <xsl:template match="lines">
     <xsl:apply-templates select="line"/>
 </xsl:template> 

  <xsl:template match="line">
   <table width="100%">
    <tr class='line'>
     <td width="30%">
       <xsl:if test="@previousid!=''"> 
         <a href="/cgi-bin/station.pl?show=1&amp;id={@previousid}&amp;lineid={@id}">
           <xsl:value-of select="@previousname"/>
         </a>
         &gt;&gt;
       </xsl:if>
     </td>
     <td width="40%">
       Направление
       <a href="/cgi-bin/line.pl?stations=1&amp;id={@id}">
         <xsl:value-of select="@name"/>
       </a>
       <xsl:if test="@km!=''"> 
         ,
         <xsl:value-of select="@km"/>
         км
       </xsl:if>
     </td>
     <td>
       <xsl:if test="@nextid!=''">
         &gt;&gt;
           <a href="/cgi-bin/station.pl?show=1&amp;id={@nextid}&amp;lineid={@id}">
             <xsl:value-of select="@nextname"/>
           </a>
       </xsl:if>  
     </td>
    </tr>
   </table>
  </xsl:template>

  <xsl:template match="photos">
    <div class="header">Фотографии</div>
    <table align='center'>
      <xsl:apply-templates select="list"/>
    </table>
  </xsl:template>

  <xsl:template match="list">
<!-- dirty hack! -->
    <xsl:if test="(position()) mod 3 = 1">
      <xsl:text disable-output-escaping="yes">&lt;tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->

    <td class='preview_table'>
     <table align='center' width='90%' class='preview'>
       <tr>
         <td>
           <a href="/cgi-bin/photo.pl?showpic=1&amp;id={@id}&amp;stationid={/station/record/@id}">
             <img src="/{//photos/@path}{@previewname}" />
           </a>
         </td>
       </tr>
       <tr>
         <td class='subscription'>
           <xsl:value-of select="@name"/>
         </td>
       </tr>
       <tr>
         <td class='place'> 
           <xsl:apply-templates select="region"/>
           <xsl:if test="@place!=''">,</xsl:if>
           <xsl:value-of select="@place"/>
         </td>
       </tr>
       <tr>
         <td class='date'>

          <xsl:choose>
           <xsl:when test="@creationstr=''">
            <xsl:value-of select="substring(@creation,1,8)"/>
           </xsl:when>
           <xsl:otherwise>
            <xsl:value-of select="@creationstr"/>
           </xsl:otherwise>
          </xsl:choose>
           <xsl:text>, </xsl:text>
           <xsl:apply-templates select="author"/>
           <xsl:if test="@iscollection='1'">
             <xsl:text> (коллекция)</xsl:text>
           </xsl:if>
         </td>
       </tr>
<!--
       <tr>
         <td class='publication'>
           Дата публикации:
           <xsl:value-of select="@publication"/>
         </td>
       </tr>
       <tr>
         <td class='author'>
           Автор:
           <xsl:apply-templates select="author"/>
           <xsl:if test="@iscollection='1'">
             <xsl:text> (коллекция)</xsl:text>
           </xsl:if>
         </td>
       </tr>
-->
     </table>
    </td>
<!-- dirty hack! -->
    <xsl:if test="(position()+3) mod 3 = 0">
      <xsl:text disable-output-escaping="yes">&lt;/tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
  </xsl:template>

  <xsl:template match="region">
       <xsl:apply-templates select="country"/>,
       <xsl:value-of select="@name"/>
  </xsl:template>

  <xsl:template match="country">
     <xsl:value-of select="@name"/>
  </xsl:template>

  <xsl:template match="author">
     <xsl:value-of select="@surname"/>
     <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
     <xsl:value-of select="@name"/>
  </xsl:template>


</xsl:stylesheet>
