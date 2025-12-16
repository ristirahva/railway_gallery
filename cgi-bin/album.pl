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

my $id = $cgi->param('id');

my $mode;

my $dbh = dbConnect();

if ($cgi->param('photos') && $cgi->param('id')){
#    $id = $cgi->param('id');
    $content .= getAlbum($dbh, $id, $mode);
    $mode = 'photos';
}

else {
  $mode = 'list';
  $content = "<album>\n" . listAlbums($dbh) . "\n</album>";
}

$dbh->disconnect; 
if ($content) {
  printDocument($content, "album.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/album.pl?id=$id\n\n";
}

