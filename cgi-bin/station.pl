#!/usr/local/bin/perl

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

my ($listCategories, $listRegions, $listRailways, $listLines, $listStations, $listLineStations);

my $cgi = new CGI;

my $id   = $cgi->param('id');
my $lineId     = $cgi->param('lineid');
my $lineName   = $cgi->param('linename');
my $regionId   = $cgi->param('regionid');
my $railwayId  = $cgi->param('railwayid');
my $categoryId = $cgi->param('categoryid');

my $previousId           = $cgi->param('previous');
my $km                   = $cgi->param('km');
my $counter              = $cgi->param('counter');

my $mode;

my $content;

my $id                   = $cgi->param('id');

my $dbh = dbConnect();
if ($cgi->param('show')) {
  $mode = 'show';
  $content = getStation($dbh, $id, $mode);
  $content     .= listPhotosInStation($dbh, $id);
}

elsif ($cgi->param('lines')) {
  my $lineId2 = $cgi->param('lineid2');
  if ($lineId2) {
    $mode = 'lines';
    $content = getStation($dbh, $id, $mode, $lineId2) .  &listStations($dbh, $lineId2);
  }
}

else {
 $mode = 'list';
 my $stationName = $cgi->param('stationname');
 if ($lineId) { 
   $content          = listStations($dbh, $lineId, $regionId, $railwayId, $stationName);
 }
 else { 
   $mode = 'search';
   $content          = searchStations($dbh, $stationName);
 }
}

$dbh->disconnect; 
if ($content) {
  printDocument("<station lineid='$lineId' linename='$lineName' regionid='$regionId' railwayid='$railwayId'>$content</station>", "station.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/station.pl?id=$id&amp;lineid=$lineId&amp;categoryid=$categoryId&amp;railwayid=$railwayId&amp;regionid=$regionId\n\n";
}

