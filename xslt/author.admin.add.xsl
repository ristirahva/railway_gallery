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
    <div class="header_main">
     <xsl:value-of select="@name"/>
    </div>
    <form method="post" action="/cgi-bin/gallery/author.pl">
    <div class="header">Добавить новую запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table border="1" align="center">
      <tr>
       <xsl:apply-templates select="usergroups"/>
      </tr>
      <tr>
       <td>
        Регистрационное имя:
       </td>
       <td>
        <input name="login" type="text" size="15" maxlength="15"/>
       </td>
      </tr>
      <tr>
       <td>
        Пароль:
       </td>
       <td>
        <input name="passwd" type="password" size="8" maxlength="8"/>
       </td>
      </tr>
      <tr>
       <td>
        Фамилия:
       </td>
       <td> 
        <input name="surname" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Имя:
       </td>
       <td> 
        <input name="name" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Отчество:
       </td>
       <td> 
        <input name="fathername" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        e-mail:
       </td>
       <td>  
        <input name="email" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        ICQ:
       </td>
       <td>
        <input name="uin" type="text" maxlength="12" />
       </td>
      </tr>
      <tr>
       <td>
        Web:
       </td>
       <td>
        <input name="url" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        Дополнительно:
       </td>
       <td>
        <textarea name="info">
        </textarea>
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

 <xsl:template match="usergroups">
  <td>
   Группа:
  </td>
  <td>
   <select name="usergroupid">
    <xsl:apply-templates select="list"/>
   </select>
  </td>
 </xsl:template> 

 <xsl:template match="list">
  <option value="{@id}">
   <xsl:value-of select="@name"/>
  </option>
 </xsl:template>

</xsl:stylesheet>
