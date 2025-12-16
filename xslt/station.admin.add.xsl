<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:include href="includes/error.xsl"/>
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Добавление станции
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
     Добавление станции
     <xsl:if test="@lineid!=''">
      по направлению
      <xsl:value-of select="@linename"/>
     </xsl:if>
    </div>
    <xsl:apply-templates select="error"/>
    <form method="get" action="/cgi-bin/gallery/station.pl">
    <div class="header">Добавить новую запись</div>
     <input name="lineid" type="hidden" value="{@lineid}" />
     <table>
      <tr>
       <td>
        Название:
       </td>
       <td>
        <input name="name" size="32" maxlength="32" type="text" />
       </td>
       <td>
        Категория:
       </td>
       <td>
         <select name="categoryid">
           <xsl:apply-templates select="//categories/list"/>
         </select>
       </td>
     </tr>
     <tr>
       <td>
        Регион:
       </td>
       <td>
        <select name="regionid">
          <xsl:apply-templates select="//regions/list"/>
        </select>
       </td>
       <td>
         Железная дорога:
       </td>
       <td>
         <select name="railwayid">
           <option value="0">неизвестна</option>
           <xsl:apply-templates select="//railways/list"/>
         </select>
        </td>
      </tr>
      <tr>
       <td>
        Код:
       </td>
       <td>
        <input name="code" type="text" size="6" maxlength="6" />
       </td> 
      </tr>
      <tr>
       <td>
        Состояние:
       </td>
       <td>
        <select name="isexists">
         <option value="1">существует</option>
         <option value="0">упразднена</option>
         <option value="-1">нет данных</option>
        </select>
        </td>
        <td>
          Электрификация:
        </td>
        <td>
          <select name="iselectric">
            <option value="1">есть</option>
            <option value="0" selected="on">нет</option>
            <option value="-1">нет данных</option>
          </select>
        </td>
      </tr>
      <tr>
        <td>
           Год постройки:
         </td>
         <td>
           <input name="creationyear" type="text" />
         </td>
         <td>
           Год закрытия:
         </td>
         <td>
           <input name="destroyyear" type="text" />
         </td>
      </tr>
      <tr>
       <td>
         Год электрификации:
       </td>
       <td>
         <input name="electricdateyear" type="text" />
       </td>
       <td>
         Год снятия контактной сети:
       </td>
       <td>
        <input name="destroyelectricyear" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Дополнительная информация:
       </td>
       <td colspan="5">
        <textarea name="comment" cols="64">
        </textarea>
       </td>
      </tr>
      <xsl:if test="@lineid!=''">
       <tr>
        <td>
         Направление:
        </td>
        <td>
          <select name="lineid">
            <option value="0">неизвестно</option>
            <xsl:apply-templates select="//lines/list"/>
          </select>
         </td>
         <td>
           Предыдущая:
         </td>
         <td>
           <select name="previous">
             <option value="-1">неизвестна</option>
             <option value="0">нет</option>
             <xsl:apply-templates select="//columns/list"/>
           </select>
         </td>
        </tr>
        <tr>
          <td>
            Расстояние по линии:
          </td>
          <td>
           <input name="km" type="text" size="5" maxlenght="5" />
          </td>
          <td>
           Счётчик:
          </td>
          <td>
           <input name="counter" type="text" size="5" maxlenght="5" />
          </td>
        </tr>
      </xsl:if>

     </table>
     <input name="insert" value="Добавить" type="submit" />
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="categories/list">
  <option value="{@id}">
   <xsl:if test="@id = //station/@categoryid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="regions/list">
  <option value="{@id}">
   <xsl:if test="@id = //station/@regionid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@countryname" />
   /
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="railways/list">
  <option value="{@id}">
   <xsl:if test="@id = //station/@railwayid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="lines/list">
  <option value="{@id}">
   <xsl:if test="@id = //station/@lineid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

 <xsl:template match="columns/list">
   <xsl:if test="@id = //station/@previousid">
     <xsl:attribute name="selected" value="on"/>
   </xsl:if>
  <option value="{@id}">
   <xsl:if test='position() = last()'>
     <xsl:attribute name='selected' value='on'/>
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>

</xsl:stylesheet>
