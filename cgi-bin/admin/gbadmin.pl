#!/usr/local/bin/perl

use CGI;

my $gbdir='/archive/home/km/wwwlog/';
my $gbfile=$gbdir . "gb";

my $co = new CGI;

if ($co->param()) {
   gb_write();
}

 

print "Content-Type: text/html\n\n";

print <<HEADER;
<HTML>
 <header>
  <META HTTP-EQUIV="Content-Type" CONTENT="text/html; charset=koi8-r">
  <meta http-equiv="Expires" content="Thu, 01 Dec 1994 20:00:00 GMT"/>
  <meta http-equiv="Pragma" content="no-cache"/>
  <meta http-equiv="Cache-Control" content="private,no-cache,no-store"/>
   <link rel="stylesheet" type="text/css" href="/styles/main.css">
   <title>
     Гостевая книга
   </title>
   <script>
    function validation() {
      var errMsg = '';
      if (!document.getElementById("name").value) {
         errMsg += 'имя не может быть пустым\\n';
      }
      if (!document.getElementById("message").value) {
         errMsg += 'текст не может быть пустым';
      }
      if (errMsg) {
         alert(errMsg);
         return false;
      }
      else {
         return true;
      } 
    }
   </script>
 </header>		
 <BODY>
  <div class="header_main">Гостевая книга</div>
  <form method="post" action="/cgi-bin/gb.pl" method="post" onSubmit="return validation()">
   <table>
    <tr>
     <td>
      Имя/ник:
     </td>
     <td>
      <input type="text" name="name" id="name" length="20">
     </td>
    </tr>
    <tr>
     <td>
      e-mail:
     </td>
     <td>
      <input type="text" name="email" length="30">
     </td>
    </tr>
    <tr>
     <td>
      ICQ:
     </td>
     <td>
      <input type="text" name="icq" length="15">
     </td>
    </tr>
    <tr>
     <td>
      текст:
     </td>
     <td>
      <textarea name="message" id="message"></textarea>
     </td>
    </tr>


   </table>

   <input type="submit" value="Добавить">
  </form>
HEADER

my $str;
my ($timestamp, $name, $email, $icq, $message, $IPAddress);
my @gb;
print " <table border='1' align='center' width='80%'>\n";

 open GBFILE, "<$gbfile";

while ($str=<GBFILE>) {
   unshift @gb, $str;
}
for (my $i = 0; $i < $#gb; $i++) {
 ($timestamp, $name, $email, $icq, $message, $IPAddress) = split(/\t/, $gb[$i]); 
 print "  <tr>\n <td>\n";
 print "    <table>\n";
 print "     <tr><td>Время:</td><td><i>$timestamp</i></td></tr>\n";
 print "     <tr><td>IP:</td><td><i>$IPAddress</i></td></tr>\n";
 print "     <tr><td>Имя:</td><td><b>$name</b></td></tr>\n";
 print "     <tr><td>e-mail:</td><td><a href='mailto:$email'>$email</a></td></tr>\n";
 print "     <tr><td>ICQ:</td><td>$icq</td></tr>\n";
 print "     <tr><td colspan='2'>$message</td></tr>\n";
 print "     <tr>";
 print "       <td><a href='/cgi-bin/admin/gbadmin.pl?num=$i&action=delete'>Удалить</a></td>";
 print "       <td><a href='/cgi-bin/admin/gbadmin.pl?num=$i&action=comment'>Добавить комментарий</a></td>";
 print "     </tr>\n";
 print "    </tr>\n</table>\n";
 print "   </td>\n  </tr>\n";
}
 close GBFILE;
 
print "  </tr>\n</table>\n";


print <<FOOTER;
  </body>
</html>
FOOTER

sub gb_write() {
  my @accessTime = localtime(time());
  open GBFILE, ">>$gbfile";                            
  my $message = $co->param('message');
  my $strOut = $accessTime[3] . "/" . ($accessTime[4] + 1) . "/" . ($accessTime[5] + 1900) . 
      sprintf(" %02u:%02u:%02u\t", $accessTime[2], $accessTime[1], $accessTime[0]) .
      $co->param('name') . "\t" . $co->param('email') . "\t" . $co->param('icq') . "\t" . $message . "\t" .
      $ENV{REMOTE_ADDR};
  $strOut =~ s/\n/ /g;
  $strOut =~ s/<script.*>.*<\/script>//gi;
  $strOut =~ s/<img.*?>//gi;
  $strOut =~ s/<\!--//gi;

  print GBFILE "$strOut\n";
  close GBFILE;
}

###