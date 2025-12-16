<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:include href="includes/error.xsl"/>
 <xsl:output encoding="koi8-r" />

 <xsl:template match="photo">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/gallery.css"/>
    <link rel="stylesheet" type="text/css" href="/styles/railways.css"/>
    <title>
     <xsl:value-of select="record/@name"/>
    </title>
   </header>
   <body>
    <xsl:apply-templates select="record"/>
    <xsl:copy-of select="document('includes/footer.xsl')"/>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="record">
    <form method="post" action="/cgi-bin/gallery/photo.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table align="center" class="picture_table">
      <xsl:choose>
       <xsl:when  test="//navigation/@albumid != ''"> 
        <tr>
         <td>
           <table align="center" width="20%">
            <tr>
             <td width="100px">
              <xsl:if test="//navigation/@previd != ''">
               <a href="/cgi-bin/photo.pl?showpic=1&amp;id={//navigation/@previd}&amp;albumid={//navigation/@albumid}"> <img src="/images/arrow_left.png" border="0" /></a>
              </xsl:if>
             </td>
             <td width="100px">
              <a href="/cgi-bin/album.pl?photos=1&amp;id={//navigation/@albumid}"><img src="/images/arrow_up.png" border="0" /></a>
             </td>
             <td width="100px">
              <xsl:if test="//navigation/@nextid != ''">
               <a href="/cgi-bin/photo.pl?showpic=1&amp;id={//navigation/@nextid}&amp;albumid={//navigation/@albumid}"> <img src="/images/arrow_right.png" border="0" /></a>
              </xsl:if>
             </td>
            </tr>
           </table>
         </td>
        </tr>
       </xsl:when>
       <xsl:when  test="//navigation/@stationid != ''"> 
        <tr>
         <td>
           <table align="center" width="20%">
            <tr>
             <td width="100px">
              <xsl:if test="//navigation/@previd != ''">
               <a href="/cgi-bin/photo.pl?showpic=1&amp;id={//navigation/@previd}&amp;stationid={//navigation/@stationid}"> <img src="/images/arrow_left.png" border="0" /></a>
              </xsl:if>
             </td>
             <td width="100px">
              <a href="/cgi-bin/station.pl?show=1&amp;id={//navigation/@stationid}"><img src="/images/arrow_up.png" border="0" /></a>
             </td>
             <td width="100px">
              <xsl:if test="//navigation/@nextid != ''">
               <a href="/cgi-bin/photo.pl?showpic=1&amp;id={//navigation/@nextid}&amp;stationid={//navigation/@stationid}"> <img src="/images/arrow_right.png" border="0" /></a>
              </xsl:if>
             </td>
            </tr>
           </table>
         </td>
        </tr>
       </xsl:when>
      </xsl:choose>
      <tr>
       <td align="center" class='photo'>
         <xsl:choose>
           <xsl:when  test="//navigation/@nextid != ''">
             <a href="/cgi-bin/photo.pl?showpic=1&amp;id={//navigation/@nextid}&amp;albumid={//navigation/@albumid}&amp;stationid={//navigation/@stationid}">
               <img src="/{//photo/@path}{@filename}" align="center" alt="{@name}" />
             </a>
           </xsl:when>
           <xsl:otherwise>
             <img src="/{//photo/@path}{@filename}" align="center" alt="{@name}" />
           </xsl:otherwise>
         </xsl:choose>
       </td>
     </tr>
     <tr>	
       <td style="height:25px;">
       </td>
     </tr>
     <tr>
      <td class="header_main">
       <xsl:value-of select="@name"/>
      </td>
     </tr>
     <tr>
      <td class="header">
      <xsl:apply-templates select="region"/>
      <xsl:if test="@place!=''">, </xsl:if>
      <xsl:value-of select="@place"/>
      </td>
     </tr>
     <tr>
       <td align="center">
         <table class="signature_table">
          <tr>
           <td>
            <b>
            Автор: 
            <i>
               <xsl:apply-templates select="author"/>
               <xsl:if test="@iscollection='1'">
                 <xsl:text> (коллекция)</xsl:text>
               </xsl:if>
            </i>
            </b>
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
        </table>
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
      <tr>
       <td>
        <xsl:apply-templates select="exif"/>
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
   <xsl:apply-templates select="country"/>
   <xsl:if test="@name!=''">
     <xsl:text>, </xsl:text>
     <xsl:value-of select="@name"/>
   </xsl:if>
 </xsl:template>

 <xsl:template match="country">
   <xsl:value-of select="@name"/>
 </xsl:template>

 <xsl:template match="exif">
   <table align="center" border="1" class='exif'>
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
