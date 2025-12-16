<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="photo">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Список фотографий
    </title>
   </header>
   <body>
<!--
    <xsl:copy-of select="document('includes/header.xsl')"/>
-->
    <div class="header_main">
     Список фотографий
    </div>
    <form method="get" action="/cgi-bin/gallery/photo.pl">
     <div class="header"> Выбор фотографий </div>
     <table width="95%" align="center">
       <tr>
         <td>
           По региону
           <xsl:apply-templates select="regions"/>
         </td>
         <td>
           По названию фотографии
           <input type="text" name="searchname" value="{//search/@name}"/>
         </td>
         <td>
           По месту съёмки
           <input type="text" name="searchplace" value="{//search/@place}"/>
         </td>
       </tr>  
     </table>
     <table>
      <tr>
       <td>
        <input name="list" value="Выбрать" type="submit" />
       </td>
      </tr>
     </table>
     <hr/>
     <table>
      <tr>
       <xsl:if test="photos/@total != '0'">
<!--
        <td>
          <input name="rm" value="Удалить" type="submit" />
        </td>
-->
        <td>
          <input name="add" value="Добавить" type="submit" />
        </td>
       </xsl:if>
      </tr> 
      <xsl:apply-templates select="paging"/>
      <xsl:apply-templates select="photos"/>
      <xsl:apply-templates select="paging"/>
      <tr>
       <xsl:if test="photos/@total != '0'">
<!--
        <td>
          <input name="rm" value="Удалить" type="submit" />
        </td>
-->
       </xsl:if>
       <td>
         <input name="add" value="Добавить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="photos">
  <table>
   <xsl:apply-templates select="list"/>
  </table>
 </xsl:template>

 <xsl:template match="photos/list">
<!-- dirty hack! -->
    <xsl:if test="(position()) mod 3 = 1">
      <xsl:text disable-output-escaping="yes">&lt;tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
   <td class='preview'>
     <table align='center' width='90%' class='preview_table'>
       <tr>
         <td>
           <a href="/cgi-bin/gallery/photo.pl?showpic=1&amp;id={@id}">     
              <img src="/{//photo/@path}{@previewname}" />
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
           <xsl:if test="@place!=''">
           ,
           <xsl:value-of select="@place"/>
           </xsl:if>
         </td>
       </tr>
       <tr>
         <td class='date'>
           Дата создания:
           <xsl:value-of select="@creation"/>
         </td>
       </tr>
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
<!--
       <tr>
         <td>
           <input name="delete" type="checkbox" value="{@id}" />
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
   <xsl:apply-templates select="country"/>, 
   <xsl:value-of select="@name"/>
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
