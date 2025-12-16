#!/usr/local/bin/perl -w

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use strict;

use CGI; 

use DBI;

use Web::Common;
use Misc::XML;
use DB::Database;
use DB::Util;

use Gallery::Database;

my ($dbTable, $name, $xsltFile);
my $xmlInfo;

my $parseXML = 1;

my $content;

my $cgi = new CGI;

my $id   = $cgi->param('id');

my ($name, $description);
my $mode;

my $lineId;

my $dbh = dbConnect();
open LOG, ">>/home/km/wwwlog/foo.log";

if ($cgi->param('stations')) {
 $lineId = $cgi->param('id');
 my $lineName=$cgi->param('name');
 print "Location: /cgi-bin/station.pl?lineid=$lineId&amp;linename=$lineName&amp;list=1\n\n";
}

else {
 $mode='list';
 $content = listColumns($dbh, 'columns', 'G_LINE');
}
$dbh->disconnect; 
close LOG;

if ($content) {
 printDocument("<line mode='$mode' name='$name'>\n$content\n</line>", "line.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/line.pl?mode=list\n\n";
}

