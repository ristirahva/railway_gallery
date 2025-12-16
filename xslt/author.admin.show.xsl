<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="author">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Автор
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     <xsl:value-of select="record/@surname"/>
     <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
     <xsl:value-of select="record/@name"/>
     <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
     <xsl:value-of select="record/@fathername"/>
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/author.pl">
      <input name="name" type="hidden" value="{@name}" />
      <input name="id" type="hidden" value="{@id}" />
      <input name="delete" type="hidden" value="{@id}" />
      <table align="center">
       <tr>
        <td>
         Группа:
        </td>
        <td>
         <i>
         <xsl:value-of select="@groupname"/>
         </i> 
        </td>
       </tr>
       <tr>
        <td>
         Регистрационное имя:
        </td>
        <td>
          <xsl:value-of select="@login"/>
        </td>
       </tr>
       <tr>
        <td>
         email:
        </td>
        <td>
         <a href="mailto:{@email}">
           <xsl:value-of select="@email"/>
         </a>
        </td>
       </tr>
       <tr>
        <td>
         ICQ:
        </td>
        <td>
         <xsl:value-of select="@uin"/>
        </td>
       </tr>
       <tr>
        <td>
         Домашняя страница:
        </td>
        <td>
         <a href="{@url}">
          <xsl:value-of select="@url"/>
         </a>
        </td>
       </tr>
       <tr>
        <td>
         Дополнительная информация:
        </td>
        <td colspan='5'>
         <xsl:value-of select="@info"/>
        </td>
       </tr>
      </table>
      <table>
       <tr> 
        <td>
         <input name="edit" value="Изменить" type="submit"/>
        </td>
        <td>
         <input name="rm" value="Удалить" type="submit"/>
        </td>
        <td>
         <input name="regions" value="Фотографии" type="submit"/>
        </td>
       </tr>
       </table>
    </form>
 </xsl:template>

</xsl:stylesheet>
