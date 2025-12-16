<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="station">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     Просмотр станции
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <div class="header_main">
      <table align='center'>
        <tr>
          <td>
            <xsl:value-of select="record/@categoryname"/>
            <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
            <xsl:value-of select="record/@name"/>
          </td>
        </tr>
        <tr>
          <td>
            <a href="/cgi-bin/gallery/railway.pl?show=1&amp;id={record/@railwayid}">
              <xsl:value-of select="record/@railwayname"/>
            </a>      
          </td>
        </tr> 
        <tr>
          <td>
             <xsl:value-of select="record/@countryname"/>
             ,
             <xsl:value-of select="record/@regionname"/>
          </td>
        </tr> 
      </table>
    </div>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="get" action="/cgi-bin/gallery/station.pl">
     <input name="delete" type="hidden" value="{@id}" />
     <input name="lineid" type="hidden" value="{@lineid}" />
     <input name="categoryid" type="hidden" value="{@categoryid}" />
     <input name="regionid" type="hidden" value="{@regionid}" />
     <input name="railwayid" type="hidden" value="{@railwayid}" />
     <input name="id" type="hidden" value="{@id}" />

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
        Дата постройки:
       </td>
       <td>
        <xsl:value-of select="@creationyear"/>
       </td>
       <td>
        Дата закрытия:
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
     <hr />
     <xsl:apply-templates select="lines"/>

    </form>
 </xsl:template>

 <xsl:template match="lines">
   <xsl:if test="line/@id=//station/@lineid">
     <xsl:apply-templates select="line"/>
   </xsl:if>
 </xsl:template> 

  <xsl:template match="line">
   <xsl:if test="@id=//station/columns/@lineid">
    <input type="hidden" name="lineid2" value="{@id}"/>
    <div class='header'>
      Направление
      <xsl:value-of select="@name"/>
    </div>
    <table width="90%">
     <tr>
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
         <td>
           Следующая:
         </td>
          <td>
            <a href="/cgi-bin/gallery/station.pl?show=1&amp;id={@nextid}">
              <xsl:value-of select="@nextname"/>
            </a>
          </td>
        </tr>
        <tr>
          <td>
            Расстояние по линии:
          </td>
          <td>
           <input name="km" value="{@km}" type="text" size="5" maxlenght="5" />
          </td>
          <td>
           Счётчик:
          </td>
          <td>
           <input name="counter" value="{@counter}" type="text" size="5" maxlenght="5" />
          </td>
      </tr>
    </table>
    <input type="submit" name="updatelines" value="Изменить" />
   </xsl:if>
  </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="columns/list">
  <option value="{@id}">
   <xsl:if test="@id=//station/record/lines/line/@previousid">
     <xsl:attribute name="selected" value="on"/>   
   </xsl:if>
   <xsl:value-of select="@name" />
  </option>
 </xsl:template>


</xsl:stylesheet>
