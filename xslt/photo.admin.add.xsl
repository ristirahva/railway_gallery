<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:include href="includes/error.xsl"/>
 <xsl:output encoding="koi8-r" />

 <xsl:template match="photo">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Добавление фото
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Добавление фото
    </div>
    <xsl:apply-templates select="error"/>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/photo.pl" enctype='multipart/form-data' accept-charset="koi8-r">
     <input name="id" type="hidden" value="{@id}" />
     <table style="padding: 30px">
      <tr>
       <td>
        Автор:
       </td>
       <td>
         <select name="authorid">
           <xsl:apply-templates select="//authors/list"/>
         </select>
       </td>
       <td>
         Регион:
       </td>
       <td>
         <select name="regionid">
           <xsl:apply-templates select="//regions/list"/>
         </select>
       </td>
      </tr>
      <tr>
       <td>
        Превьюха:
       </td>
       <td>
        <input name="previewname" value="{@previewname}" type="text" />
       </td> 
       <td>
        Имя файла:
       </td>
       <td>
        <input name="filename" value="{@filename}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Закачка превьюхи:
       </td>
       <td>
        <input name="uploadpreview" value="{@previewname}" type="file" />
       </td> 
       <td>
        Закачка файла:
       </td>
       <td>
        <input name="uploadfile" value="{@filename}" type="file" />
       </td>
      </tr>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input name="name" value="{@name}" type="text" size="40" />
       </td>
       <td>
         Коллекционное?
       </td>
       <td>
         <input type="checkbox" name="iscollection" value="1" />
       </td>
     </tr>
     <tr>
       <td>
        Место съёмки:
       </td>
       <td>
        <input name="place" value="{@place}" type="text" size="40" />
       </td>
       <td>
        Координаты:
       </td>
       <td>
        <input name="xcoord" value="{@xcoord}" size="7" maxlength="7" />
        широта
        <input name="ycoord" value="{@ycoord}" size="7" maxlength="7" />
        долгота
       </td> 
      </tr>
      <tr>
       <td>
        Дата съёмки:
       </td>
       <td>
        <input name="day" value="{@day}" size="2" maxlength="2" />
        день
        <input name="month" value="{@month}" size="2" maxlength="2" />
        месяц
        <input name="year" value="{@year}" size="4" maxlength="4" />
        год
       </td>
       <td>
        Время съёмки:
       </td>
       <td>
        <input name="hour" value="{@hour}" size="2" maxlength="2" />
        часы
        <input name="min" value="{@min}" size="2" maxlength="2" />
        минуты
        <input name="sec" value="{@sec}" size="2" maxlength="2" />
        секунды
       </td>
      </tr>
      <tr>
       <td>
         Примерная:
       </td>
       <td>
         <input type="text" name="creationstr" size="20" maxlength="20" value="{@creationstr}" />
       </td>
      </tr>
      <tr>
        <td>
        Камера:
       </td>
       <td>
         <select name="cameraid">
           <option value="0">нет</option>
           <xsl:apply-templates select="//cameras/list"/>
         </select>
       </td>
        <td>
        Объектив:
       </td>
       <td>
         <select name="lenseid">
           <option value="0">нет</option>
           <xsl:apply-templates select="//lenses/list"/>
         </select>
       </td>
     </tr>
      <tr>
       <td>
        Альбомы:
       </td>
       <td>
        <xsl:apply-templates select="//albums"/>
       </td>
      </tr>
      <tr>
       <td>
        Подпись:
       </td>
       <td colspan="3">
        <input type="text" name="description" value="{@description}" size="80" maxlength="80" />
       </td>
      </tr>
     </table>
     <table>
      <tr>
       <td>
        <input type="submit" name="insert" value="Добавить" /> 
       </td>
      </tr>
     </table>
    </form>
 </xsl:template>

 <xsl:template match="authors/list">
  <option value="{@id}">
   <xsl:if test="@id=//operator/@id">
    <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@surname" />
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="regions/list">
  <option value="{@id}">
   <xsl:choose>
    <xsl:when test="@id = //photo/record/@regionid">
     <xsl:attribute name="selected" value="on"/>
    </xsl:when>
    <xsl:when test="@id = //operator/@preferredregionid and //photo/record/@regionid=''">
      <xsl:attribute name="selected" value="on"/>
    </xsl:when>
   </xsl:choose>
   <xsl:value-of select="@countryname" />
   /
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="albums">
  <select name="albumids" multiple="true">
   <option value="0">нет</option>	
   <xsl:apply-templates select="list"/>
  </select> 
 </xsl:template> 

 <xsl:template match="albums/list">
  <option value="{@id}">
   <xsl:if test="@id=//search/@albumid">
    <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name"/>
  </option>
 </xsl:template>

 <xsl:template match="cameras/list">
  <option value="{@id}">
   <xsl:if test="@id = //photo/record/camera/@id">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@manufacturername" />
   <xsl:text> </xsl:text>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="lenses/list">
  <option value="{@id}">
   <xsl:if test="@id = //photo/record/lense/@id">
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
