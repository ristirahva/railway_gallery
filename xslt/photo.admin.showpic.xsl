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
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <title>
     Просмотр фотографии
     <xsl:text> &lt;&lt;</xsl:text>
     <xsl:value-of select="//record/@name"/>
     <xsl:text>&gt;&gt;</xsl:text>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <br/>
    <form method="get" action="/cgi-bin/gallery/photo.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table align="center">
      <tr>
       <td align="center" class='photo'>
        <a href="/cgi-bin/gallery/photo.pl?edit=1&amp;id={@id}">
          <img src="/{//photo/@path}{@filename}" />
        </a>
       </td> 
     </tr>
     <tr>
      <td class="header_main_r">
       <xsl:value-of select="@name"/>
      </td>
     </tr>
     <tr>
      <td class="header">
      <xsl:apply-templates select="region"/>
      <xsl:if test="@place!=''">,</xsl:if>
      <xsl:value-of select="@place"/>
      </td>
     </tr>
     <tr>
       <td class='author_full'>
         Автор: 
         <xsl:apply-templates select="author"/>
         <xsl:if test="@iscollection='1'">
           <xsl:text> (коллекция)</xsl:text>
         </xsl:if> 
       </td>
      </tr>
      <tr>
       <td align="center" class='date'>
        <xsl:choose>
         <xsl:when test="@creationstr=''">
          Дата съёмки:
          <xsl:value-of select="creation/@string"/>
         </xsl:when>
         <xsl:otherwise>
          Примерная дата съёмки:
          <xsl:value-of select="@creationstr"/>
         </xsl:otherwise>
        </xsl:choose>
       </td>
      </tr>
      <tr>
       <td align="center" class='date'>
        Дата публикации:
        <xsl:value-of select="@publication"/>
       </td>
      </tr>
      <xsl:if test="//lense/@name!=''">
      <tr>
       <td align="center">
        Камера:
        <xsl:value-of select="//camera/@manufacturername"/>
        /
        <xsl:value-of select="//camera/@name"/>
       </td>
      </tr>
      <tr>
       <td align="center">
        Объектив:
        <xsl:value-of select="//lense/@manufacturername"/>
        /
        <xsl:value-of select="//lense/@name"/>
        <xsl:text> </xsl:text>
        <xsl:value-of select="//lense/@focuswide"/>
        <xsl:if test="//lense/@focustele!='0'">
         -
         <xsl:value-of select="//lense/@focustele"/>
        </xsl:if> 
        /
        <xsl:value-of select="//lense/@aperturewide"/>
        <xsl:if test="//lense/@aperturetele!='0.0'">
         -
         <xsl:value-of select="//lense/@aperturetele"/>
        </xsl:if> 
       </td>
      </tr>
      </xsl:if>
      <tr>
       <td align='center'>
        Количество просмотров:
        <xsl:value-of select="@counter"/>
       </td>
      </tr>
      <tr>
       <td>
        Подпись:
        <xsl:value-of select="description"/>
       </td>
      </tr>
     <xsl:if test = "@xcoord != 0 and @ycoord != 0">
      <tr>
       <td align="center">
        <a href="/cgi-bin/gmap_simple.pl?xcoord={@xcoord}&amp;ycoord={@ycoord}">
         Google Map
        </a>
       </td>
      </tr>
     </xsl:if>
     </table>
     <xsl:apply-templates select="exif"/>
     <table align="center">
      <tr>
       <td>
        <input type="submit" name="edit" value="Изменить"/>
       </td>
       <td>
        <input type="submit" name="albums" value="Альбомы"/>
       </td>
      </tr>
     </table>
    </form>
 </xsl:template>

 <xsl:template match="author">
   <xsl:value-of select="@surname"/>
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@name"/>
   <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
   <xsl:value-of select="@fathername"/>
 </xsl:template> 

 <xsl:template match="region">
   <xsl:apply-templates select="country"/>,
   <xsl:value-of select="@name"/>
 </xsl:template>

 <xsl:template match="country">
   <xsl:value-of select="@name"/>
 </xsl:template>

 <xsl:template match="exif">
   <table align="center" border="1">
    <tr><th colspan="2">EXIF</th></tr>
    <xsl:if test="@make!=''">
     <tr>
       <td>Производитель:</td>
       <td><xsl:value-of select="@make"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@model!=''">
     <tr>
       <td>Модель:</td>
       <td><xsl:value-of select="@model"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@focallength!=''">
     <tr>   
       <td>Фокусное расстояние:</td>
       <td><xsl:value-of select="@focallength"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@iso!=''">
     <tr>
       <td>ISO:</td>
       <td><xsl:value-of select="@iso"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@aperture!=''">
     <tr>
       <td>Диафрагма:</td>
       <td><xsl:value-of select="@aperture"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@exposuretime!=''">
     <tr>
       <td>Выдержка:</td>
       <td><xsl:value-of select="@exposuretime"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@exposuremode!=''">
     <tr>
       <td>Режим:</td>
       <td><xsl:value-of select="@exposuremode"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@datetimeoriginal!=''">
     <tr>
       <td>Время:</td>
       <td><xsl:value-of select="@datetimeoriginal"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@meteringmode!=''">
     <tr>
       <td>Экспозамер:</td>
       <td><xsl:value-of select="@meteringmode"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@whitebalance!=''">
     <tr>
       <td>Баланс белого:</td>
       <td><xsl:value-of select="@whitebalance"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@contrast!=''">
     <tr>
       <td>Контрастность:</td>
       <td><xsl:value-of select="@contrast"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@saturation!=''">
     <tr>
       <td>Насыщенность:</td>
       <td><xsl:value-of select="@saturation"/></td>
     </tr>
    </xsl:if>
    <xsl:if test="@sharpness!=''">
     <tr>
       <td>Резкость:</td>
       <td><xsl:value-of select="@sharpness"/></td>
     </tr>
    </xsl:if>
   </table>
 </xsl:template>

</xsl:stylesheet>
