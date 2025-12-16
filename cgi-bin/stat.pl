#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use strict;

use DBI;

use DB::Database;
use DB::Util;

use Misc::XML;

my $parseXML = 1;

my ($id, $name, $count);

my $cursor;

my $strSQL = "select s.id, s.name, (select count(*) from G_PHOTO_STATION WHERE stationid = s.id) c from G_STATION s order by c desc LIMIT 20";

my $content = '';

my $dbh = dbConnect();

$cursor = dbQuery($dbh, $strSQL);

$cursor->bind_columns(undef, \($id, $name, $count));

while($cursor->fetch) {
   $content .= "    <list id='$id' name='$name' count='$count'/>\n";
}

$content = "<stat>\n$content</stat>\n";

$cursor->finish;

$dbh->disconnect;

#print "Content-type: text-xml\n\n$content\n";

if ($content) {
   printDocument($content, "stat.xsl", $parseXML);
}
