<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="lense">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Добавление объектива
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Добавление объектива
    </div>
    <form method="post" action="/cgi-bin/gallery/lense.pl">
    <div class="header">Добавить новую запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Производитель: 
       </td>
       <td>
         <select name="photomanufacturerid">
         <xsl:apply-templates select="//photomanufacturers/list"/>
        </select>
       </td>
      </tr>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input name="name" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Фокусное расстояние (для зумов минимальное):
       </td>
       <td>
        <input name="focuswide" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Максимальное фокусное расстояние для зумов:
       </td>
       <td>
        <input name="focustele" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Светосила (для зумов при минимальном фокусном):
       </td>
       <td>
        <input name="aperturewide" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Светосила при максимальном фокусном для зумов:
       </td>
       <td>
        <input name="aperturetele" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        <input name="insert" value="Добавить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>
<!--
 <xsl:template match="lenses">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="lenses/list">
  <tr>
   <td>
    <a href="/cgi-bin/gallery/lense.pl?mode=edit&amp;id={@id}">
     <xsl:value-of select="@photomanufacturername" />
     / 
     <xsl:value-of select="@name"/>
    </a>
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@id}" />
   </td>
  </tr>
 </xsl:template>
-->
 <xsl:template match="//photomanufacturers/list">
  <option value="{@id}">
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
