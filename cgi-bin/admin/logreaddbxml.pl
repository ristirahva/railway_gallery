#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use DB::Database;
use DBI;

my $site='http://km.spb.ru';
my $logdir='/archive/home/km/wwwlog/';
my $logfile=$logdir . "log";
#my $fh = new IO::File->new($logdir . $logfile);
#print $fh "test!\n";
#undef $fh;

print "Content-Type: text/xml\n\n";

print "<?xml version='1.0' encoding='koi8-r'?>\n";
print "<?xml-stylesheet type='text/xml' href='http://km.spb.ru/xslt/log.xsl'?>\n";

 my ($accessDate, $accessTime,
                              $userAgent, $documentUri,
                              $remoteAddr, $httpReferer);
my $dbh = dbConnect();
my $res = dbQuery($dbh, "SELECT ID, ACCESS_DATE, ACCESS_TIME, 
                                             USER_AGENT, 
                                             DOCUMENT_URI, 
                                             REMOTE_ADDR, 
                                             HTTP_REFERER 
                                           FROM HTTP_LOG
                                             ORDER BY ID");

print "<log>\n";
$res->bind_columns(undef, \($ID, $accessDate, $accessTime, 
                              $userAgent, $documentUri, 
                              $remoteAddr, $httpReferer));

while ($res->fetch) {
   $documentUri =~ s/\&/\&amp;/g;
   $httpReferer =~ s/\&/\&amp;/g;
   print " <access ID='$ID' date='$accessDate' time='$accessTime' userAgent='$userAgent' documentUri='$site$documentUri' remoteAddr='$remoteAddr' httpReferer='$httpReferer'/>\n";
}

$res->finish;

$dbh->disconnect;

print "</log>";

