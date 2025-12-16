<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <title>
      <xsl:value-of select="record/@categoryname"/>
      <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
      <xsl:value-of select="record/@name"/>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <form method="get" action="/cgi-bin/gallery/station.pl">
      <xsl:apply-templates select="record"/>
      <xsl:apply-templates select="photos"/>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
     <input name="delete" type="hidden" value="{@id}" />
     <input name="lineid" type="hidden" value="{//station/@lineid}" />
     <input name="categoryid" type="hidden" value="{@categoryid}" />
     <input name="regionid" type="hidden" value="{@regionid}" />
     <input name="railwayid" type="hidden" value="{@railwayid}" />
     <input name="id" type="hidden" value="{@id}" />

    <xsl:apply-templates select="lines"/>
    <hr />
    <div class="header_main">
      <table align='center'>
        <tr>
          <td class="header_station">
            <xsl:value-of select="@categoryname"/>
            <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
            <xsl:value-of select="@name"/>
          </td>
        </tr>
        <tr>
          <td>
            <a href="/cgi-bin/gallery/railway.pl?show=1&amp;id={@railwayid}">
              <xsl:value-of select="@railwayname"/>
            </a>      
          </td>
        </tr> 
        <tr>
          <td>
             <xsl:value-of select="@countryname"/>
             ,
             <xsl:value-of select="@regionname"/>
          </td>
        </tr> 
      </table>
    </div>
     <table>
      <tr>
       <td>
        Код:
       </td>
       <td>
        <xsl:value-of select="@code"/>
       </td> 
      </tr>
      <tr>
       <td>
        Состояние:
       </td>
       <td>
        <xsl:choose>
         <xsl:when test="@isexists=1">
          существует
         </xsl:when>
         <xsl:when test="@isexists=0">
          упразднена
         </xsl:when>
         <xsl:otherwise>
          нет данных
         </xsl:otherwise> 
        </xsl:choose>
        </td>
       <td>
        Год постройки:
       </td>
       <td>
        <xsl:value-of select="@creationyear"/>
       </td>
       <td>
        Год закрытия:
       </td>
       <td>
        <xsl:value-of select="@destroyyear"/>
       </td>
      </tr>
      <tr>
       <td>
        Электрификация:
       </td>
       <td>
        <xsl:choose>
         <xsl:when test="@iselectric=1">
          есть
         </xsl:when>
         <xsl:when test="@iselectric=0">
          нет
         </xsl:when>
         <xsl:otherwise>
          нет данных
         </xsl:otherwise> 
        </xsl:choose>
        </td>
       <td>
        Дата электрификации:
       </td>
       <td>
        <xsl:value-of select="@electricyear"/>
       </td>
       <td>
        Дата снятия контактной сети:
       </td>
       <td>
        <xsl:value-of select="@destroyelectricyear"/>
       </td>
      </tr>
      <tr>
       <td>
        Дополнительная информация:
       </td>
       <td colspan="5">
        <xsl:value-of select="@comment"/>
       </td>
      </tr>
     </table>
 </xsl:template>

 <xsl:template match="lines">
     <xsl:apply-templates select="line"/>
   <input type="submit" name="lines" value="Изменить" />
 </xsl:template> 

  <xsl:template match="line">
   <table width="100%">
    <tr class='line'>
     <td width="30%">
       <xsl:if test="@previousid!=''"> 
         <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@previousid}&amp;lineid={@id}">
           <xsl:value-of select="@previousname"/>
         </a>
         &gt;&gt;
       </xsl:if>
     </td>
     <td width="40%">
       Направление
       <a href="/cgi-bin/gallery/line.pl?stations=1&amp;id={@id}">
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
           <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@nextid}&amp;lineid={@id}">
             <xsl:value-of select="@nextname"/>
           </a>
       </xsl:if>  
     </td>
     <td>
       <input type="radio" name="lineid2" value="{@id}" />
     </td>
    </tr>
   </table>
  </xsl:template>

  <xsl:template match="photos">
    <input type="submit" name="insertphotos" value="Добавить фотографии"/>
    <table>
      <xsl:apply-templates select="list"/>
    </table>
    <input type="submit" name="insertphotos" value="Добавить фотографии"/>
  </xsl:template>

 <xsl:template match="photos/list">
<!-- dirty hack! -->
    <xsl:if test="(position()) mod 3 = 1">
      <xsl:text disable-output-escaping="yes">&lt;tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
    <td class='preview_table'>
      <table align='center' width='90%' class='preview'>
        <tr>
          <td>
            <a href="/cgi-bin/gallery/photo.pl?showpic=1&amp;id={@id}">
              <img src="/{//photos/@path}{@previewname}" alt="{@name}"/>
            </a>
          </td>
        </tr>
        <tr>
          <td class='subscription'>
            <xsl:value-of select="@name"/>
            <xsl:if test="@place!=''">,</xsl:if>
            <xsl:value-of select="@place"/>
          </td>
        </tr>
        <tr>
          <td>
            Превью / файл: <xsl:value-of select="@previewname"/> / <xsl:value-of select="@filename"/>
          </td>
        </tr>
        <tr>
          <td>
            Даты съёмки / публикации:
            <xsl:value-of select="@creation"/> / <xsl:value-of select="@publication"/>
          </td>
        </tr>
        <tr>
          <td>
            Автор:
            <xsl:apply-templates select="author"/>
          </td>
        </tr>
        <tr>
          <td>
            Место:
            <xsl:apply-templates select="region"/>
          </td>
        </tr>
      </table>
    </td>
    <td>
      <input name="phid" type="checkbox" value="{@id}" />
    </td>
<!-- dirty hack! -->
    <xsl:if test="(position()+3) mod 3 = 0">
      <xsl:text disable-output-escaping="yes">&lt;/tr&gt;</xsl:text>
    </xsl:if>
<!-- dirty hack end -->
 </xsl:template>

</xsl:stylesheet>
