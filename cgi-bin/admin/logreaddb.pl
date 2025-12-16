#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use DBI;
use DB::Database;

my $logdir='/archive/home/km/wwwlog/';
my $logfile=$logdir . "log";
#my $fh = new IO::File->new($logdir . $logfile);
#print $fh "test!\n";
#undef $fh;

print "Content-Type: text/html\n\n";

print <<HEADER;
<HTML>
 <header>
   <link rel="stylesheet" type="text/css" href="/styles/main.css">
   <title>
     Statistics
   </title>
 </header>		
 <BODY>
   <TABLE border="1">
     <TR>
       <TH>Date</th><th>Time</th><th>User Agent</th><th>Document</th><th>Address</th><th>Referer</th>
     </TR>
HEADER

 my ($accessDate, $accessTime,
                              $userAgent, $documentUri,
                              $remoteAddr, $httpReferer);
my $dbh = dbConnect();
my $res = dbQuery($dbh, "SELECT ACCESS_DATE, ACCESS_TIME, 
                                             USER_AGENT, 
                                             DOCUMENT_URI, 
                                             REMOTE_ADDR, 
                                             HTTP_REFERER FROM HTTP_LOG");

$res->bind_columns(undef, \($accessDate, $accessTime, 
                              $userAgent, $documentUri, 
                              $remoteAddr, $httpReferer));

while ($res->fetch) {
   print "<tr><td>$accessDate</td><td>$accessTime</td><td>$userAgent</td><td>$documentUri</td><td>$remoteAddr</td><td>$httpReferer</td></tr>";
}

$res->finish;

$dbh->disconnect;

print <<FOOTER;
    </table>
  </body>
</html>
FOOTER
###

sub dbConnect {
   my $connStr = "DBI:mysql:km:localhost";
   my $dbh1 = DBI->connect($connStr, 'km', 'kostya');
   return $dbh1;
}

sub dbQuery {
   my $dbh = shift;
   my $strSQL = shift;

   my $req;
   my $rc;

   $req = $dbh->prepare($strSQL);
   if(!defined $req) {
#      errMsg('ошибка запроса', "ошибка запроса к БД:", $strSQL);
#      $dbh->rollback;
      return undef;
   }
   $rc = $req->execute();
   if (!defined $rc) {
#      errMsg('ошибка выполнения запроса', "ошибка выполнения запроса:", $strSQL, $req->errstr());
#      $dbh->rollback;
      return undef;
   }
   return $req;
}
