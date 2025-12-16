<?xml version="1.0" encoding="koi8-r"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">
 <xsl:output encoding="koi8-r" />

 <xsl:template match="error">
   <table>
   <xsl:apply-templates select="list"/>
   </table>
 </xsl:template>

 <xsl:template match="list">
   <tr>
     <td class='error'>
       <xsl:value-of select="@name"/>
     </td>
   </tr>
 </xsl:template>

</xsl:stylesheet>
