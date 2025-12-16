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
     <xsl:value-of select="@name"/>
    </title>
   </header>
   <body>
    <xsl:copy-of select="document('includes/header.xsl')"/>
    <xsl:apply-templates select="record"/>
   </body>
  </html>
 </xsl:template>

   <xsl:template match="record">
    <div class="header_main">
     Автор
     <xsl:value-of select="@surname"/>
     <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
     <xsl:value-of select="@name"/>
     <xsl:text disable-output-escaping="yes"><![CDATA[ ]]></xsl:text>
     <xsl:value-of select="@fathername"/>
    </div>
    <form method="post" action="/cgi-bin/gallery/author.pl">
     <input name="id" type="hidden" value="{@id}" />
     <table align="center">
      <xsl:apply-templates select="//usergroups"/> 
      <tr>
       <td>
        Регистрационное имя:
       </td>
       <td>
        <input name="login" value="{@login}" type="text" size="15" maxlength="15"/>
       </td>
      </tr>
      <tr>
       <td>
        Фамилия:
       </td>
       <td>  
        <input name="surname" value="{@surname}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Имя:
       </td>
       <td> 
        <input name="name" value="{@name}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Отчество:
       </td>
       <td> 
        <input name="fathername" value="{@fathername}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        e-mail:
       </td>
       <td>
        <input name="email" value="{@email}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        ICQ:
       </td>
       <td>
        <input name="uin" value="{@uin}" type="text" maxlength="12" />
       </td>
      </tr>
      <tr>
       <td>      
        Web:
       </td>
       <td>
        <input name="url" value="{@url}" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Дополнительно:
       </td>
       <td>
        <textarea name="info">
         <xsl:value-of select="@info"/>
        </textarea>
       </td>
       <td>
        <input name="update" value="Изменить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </xsl:template>

 <xsl:template match="usergroups">
  <tr>
   <td>
    Группа:
   </td>
   <td>
    <select name="usergroupid">
     <xsl:apply-templates select="list"/>
    </select>
   </td>
  </tr>
 </xsl:template>

 <xsl:template match="list">
  <option value="{@id}">
   <xsl:if test="@id=//record/@groupid">
    <xsl:attribute name="selected" value="on"/>
   </xsl:if>
   <xsl:value-of select="@name"/>
  </option>
 </xsl:template>

</xsl:stylesheet>
