<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
<xsl:include href="includes/error.xsl"/>
 <xsl:output encoding="koi8-r" />

 <xsl:template match="photo">
  <xsl:variable name="cols" select="3"/>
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
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Список фотографий
    </div>
    <br/>
    <form method="post" action="/cgi-bin/gallery/photo.pl">
     <div class="header"> Выбор фотографий </div>
     <br/>
<!--
     <table align='center'>
       <tr>
         <xsl:call-template name="paging">
           <xsl:with-param name="from" select="1"/>
           <xsl:with-param name="total" select="@total"/>
         </xsl:call-template>
       </tr>
     </table>
-->
     <table width="95%" align="center">
       <tr>
         <td>
           Регион
         </td>
         <td>
           <xsl:apply-templates select="regions"/>
         </td>
         <td>
           Место
         </td>
         <td>
           <input type="text" name="searchplace" value="{//search/@place}"/>
         </td>
         <td>
           Альбом
         </td>
         <td>
           <xsl:apply-templates select="albums"/>
         </td>
       </tr>
       <tr>
         <td>
           Название
         </td>
         <td>
           <input type="text" name="searchname" value="{//search/@name}"/>
         </td>
         <td>
           Автор
         </td>
         <td>
           <xsl:apply-templates select="authors"/>
         </td>
         <td>
           Файл
         </td>
         <td>
           <input type="text" name="searchfile" value="{//search/@file}"/>
         </td>
       </tr>
       <tr>
        <td>
         Фотокамера:
        </td>
        <td>
         <select name="searchcameraid">
           <option value="0">все</option>
           <option value="-1">неизвестна</option>
           <xsl:apply-templates select="//cameras/list"/>
         </select>
        </td>
        <td>
         Объектив:
        </td>
        <td>
         <select name="searchlenseid">
           <option value="0">все</option>
           <option value="-1">неизвестен</option>
           <xsl:apply-templates select="//lenses/list"/>
         </select>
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
        <td>
          <input name="rm" value="Удалить" type="submit" />
        </td>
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
        <td>
          <input name="rm" value="Удалить" type="submit" />
        </td>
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
  <table align="center" width="90%">
   <xsl:apply-templates select="list"/>
  </table>
 </xsl:template>

 <xsl:template match="photos/list">
<!-- dirty hack! -->
    <xsl:if test="(position()) mod 3 = 1">
      <xsl:text disable-output-escaping="yes">&lt;tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
   <td>
     <table align='center' width='90%' class='preview'>
       <tr>
         <td align="center">
           <a href="/cgi-bin/gallery/photo.pl?showpic=1&amp;id={@id}">     
              <img src="/{//photo/@path}{@previewname}" />
           </a>
         </td>
       </tr>
       <tr>
         <td class='subscription'>
           <a href="/cgi-bin/photo.pl?showpic=1&amp;id={@id}" target="_blank">
           <xsl:value-of select="@name"/>
           </a>
         </td>
       </tr>
       <tr>
         <td class='place'>
           <xsl:apply-templates select="region"/>
           <xsl:if test="@place!=''">
           ,
           <xsl:value-of select="@place"/>
           </xsl:if>, 
          <xsl:choose>
           <xsl:when test="@creationstr=''">
            <xsl:value-of select="@creation"/>
           </xsl:when>
           <xsl:otherwise>
            ~
            <xsl:value-of select="@creationstr"/>
           </xsl:otherwise>
          </xsl:choose>,
           <xsl:apply-templates select="author"/>           
           <xsl:if test="@iscollection='1'">
             <xsl:text> (коллекция)</xsl:text>
           </xsl:if>
         </td>
       </tr>
       <tr>
         <td>
           Preview:
           <xsl:value-of select="@previewname"/>
         </td>
       </tr>
       <tr>
        <td colspan="2">
         <xsl:text> </xsl:text>
         <xsl:value-of select="camera/manufacturer/@name"/>
         <xsl:text> </xsl:text>
         <xsl:value-of select="camera/@name"/>
        </td>
       </tr>
       <tr>
        <td colspan="2">
         <xsl:text> </xsl:text>
         <xsl:value-of select="lense/manufacturer/@name"/>
         /
         <xsl:value-of select="lense/@name"/>
        </td>
       </tr>
       <tr> 
         <td>
           Имя файла:
           <xsl:value-of select="@filename"/>
         </td> 
       </tr>
       <tr>
         <td class='publication'>
           Дата публикации:
           <xsl:value-of select="@publication"/>
         </td>
       </tr>
       <tr>
         <td class='publication'>
           Дата редактирования:
           <xsl:value-of select="@editphoto"/>
         </td>
       </tr>
       <tr>
         <td>
           <input name="delete" type="radio" value="{@id}" />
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
     <xsl:if test="@id = //search/@authorid">
       <xsl:attribute name="selected" value="on"/>
     </xsl:if>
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
    <xsl:if test="@id = //search/@albumid">
      <xsl:attribute name="selected" value="on"/>
    </xsl:if>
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
    <xsl:choose> 
      <xsl:when test="//photos/@from = @from">
       <b>
       <xsl:value-of select="@from+1"/>
       -
       <xsl:value-of select="@to+1"/>
       </b>
      </xsl:when>
      <xsl:otherwise>
       <a href="/cgi-bin/gallery/photo.pl?from={@from}&amp;searchname={//search/@nameEncoded}&amp;searchplace={//search/@placeEncoded}&amp;searchcameraid={//search/@cameraid}&amp;searchlenseid={//search/@lenseid}&amp;searchregionid={//search/@regionid}&amp;searchalbumid={//search/@albumid}&amp;searchauthorid={//search/@authorid}">
       <xsl:value-of select="@from+1"/>
       -
       <xsl:value-of select="@to+1"/>
       </a>
      </xsl:otherwise>
    </xsl:choose>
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

 <xsl:template match="cameras/list">
  <option value="{@id}">
     <xsl:if test="@id = //search/@cameraid">
       <xsl:attribute name="selected" value="on"/>
     </xsl:if>
   <xsl:value-of select="@manufacturername" />
   /
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="lenses/list">
  <option value="{@id}">
     <xsl:if test="@id = //search/@lenseid">
       <xsl:attribute name="selected" value="on"/>
     </xsl:if>
   <xsl:value-of select="@manufacturername" />
   /
   <xsl:value-of select="@name" />
   <xsl:text> </xsl:text>
   <xsl:value-of select="@focuswide" />
   <xsl:if test="@focustele!=0">
    -
   <xsl:value-of select="@focustele" />
   </xsl:if>
   /
   <xsl:value-of select="@aperturewide" />
   <xsl:if test="@aperturetele!=0">
    -
   <xsl:value-of select="@focustele" />
   </xsl:if>
  </option>
 </xsl:template>


</xsl:stylesheet>
