<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="menu">
  <html>
   <header>
    <meta http-equiv="Content-Type" content="text/html; charset=koi8-r" />
    <link rel="stylesheet" type="text/css" href="/styles/main.css" />
    <title>
     <xsl:value-of select="@name"/>
    </title>
   </header>
   <body>
    <div class="header_main">
     <xsl:value-of select="@name"/>
    </div>
    <form method="post" action="/cgi-bin/admin/author.pl">
    <table>
     <xsl:apply-templates select="columns"/>
     <tr>
      <td>
       <input name="rmButton" value="Удалить" type="submit"/>
      </td>
     </tr>
    </table>
    <hr />
    <div class="header">Добавить новую запись</div>
     <input name="id" type="hidden" value="{@id}" />
     <table>
      <tr>
       <td>
        Фамилия: 
        <input name="surname" type="text" />
       </td>
       <td>
        Имя: 
        <input name="name" type="text" />
       </td>
       <td>
        Отчество: 
        <input name="fathername" type="text" />
       </td>
      </tr>
      <tr>
       <td>
        e-mail:
        <input name="email" type="text" />
       </td>
       <td>
        ICQ:
        <input name="uin" type="text" maxlength="12" />
       </td>
       <td>
        Web:
        <input name="url" type="text" />
       </td>
      </tr>
      <tr>
       <td colspan="2">
        Дополнительно:
        <textarea name="info">
        </textarea>
       </td>
       <td>
        <input name="addButton" value="Добавить" type="submit" />
       </td>
      </tr>
     </table>
    </form>
   </body>
  </html>
 </xsl:template>

 <xsl:template match="columns">
  <xsl:apply-templates select="list"/>
 </xsl:template>

 <xsl:template match="list">
  <tr>
   <td>
    <a href="/cgi-bin/admin/author.pl?id={@ID}">
     <xsl:value-of select="@Surname"/>
    </a>
   </td>
   <td>
    <xsl:value-of select="@Name"/>
   </td>
   <td>
    <xsl:value-of select="@Fathername"/>
   </td>
   <td>
    <input name="delete" type="checkbox" value="{@ID}" />
   </td>
  </tr>
 </xsl:template>

</xsl:stylesheet>
