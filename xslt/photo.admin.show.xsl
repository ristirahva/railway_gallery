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
     Просмотр данных о фотографии
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Просмотр данных о фотографии
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/photo.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table align="center">
      <tr>
       <td align="center">
        <a href="/cgi-bin/gallery/photo.pl?showpic=1&amp;id={@id}">
          <img src="/{//photo/@path}{@previewname}" alt="{@previewname}" border="0"/>
        </a>
       </td> 
     </tr>
     <tr>	
       <td>
         Название: <b><xsl:value-of select="@name"/></b>
       </td>
     </tr>
     <tr>
       <td>
         Регион:  
         <xsl:apply-templates select="region"/>
       </td>
     </tr>
     <tr>
       <td>
         Автор: 
         <i><xsl:apply-templates select="author"/></i>
       </td>
      </tr>
      <tr>
       <td>
        Координаты:
        <xsl:value-of select="@xcoord"/>
        ,
        <xsl:value-of select="@ycoord"/>
       </td> 
      </tr>
      <tr>
       <td>
        Дата создания:
         <xsl:value-of select="@creation"/>
       </td>
      </tr>
      <tr>
       <td>
         Дата публикации: 
         <xsl:value-of select="@publication"/>
       </td>
      </tr>
      <tr>
       <td>
        Подпись:
        <xsl:value-of select="@description"/>
       </td>
      </tr>
     </table>
     <table>
      <tr>
       <td>
        <input type="submit" name="edit" value="Изменить" /> 
       </td>
       <td>
        <input type="submit" name="del" value="Удалить" /> 
       </td>
       <td>
        <input type="submit" name="list" value="К списку" /> 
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
   <xsl:value-of select="@name"/>
 </xsl:template>

</xsl:stylesheet>
