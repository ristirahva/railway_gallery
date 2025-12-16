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
use Gallery::Web;

my $xmlInfo;

my $parseXML = 1;

my ($listAuthors, $listRegions, $listPhotos);

my $cgi = new CGI;

my ($id, $fileName, $previewName, $name, $creation, $xCoord, $yCoord, $description, $comment, $authorId, $regionId, $albumId, $stationId); 

my ($cDay, $cMonth, $cYear, $cHour, $cMin, $cSec);

$id            = $cgi->param('id');
$authorId      = $cgi->param('authorid');
$regionId      = $cgi->param('regionid');
$albumId       = $cgi->param('albumid');
$stationId     = $cgi->param('stationid');
$fileName      = $cgi->param('filename');
$creation      = $cgi->param('creation');
$previewName   = $cgi->param('previewname');
$name          = $cgi->param('name');
$description   = $cgi->param('description');

$cDay           = $cgi->param('day');
$cMonth         = $cgi->param('month');
$cYear          = $cgi->param('year');

$cHour          = $cgi->param('hour');
$cMin           = $cgi->param('min');
$cSec           = $cgi->param('sec');

$xCoord        = $cgi->param('xcoord');
$yCoord        = $cgi->param('ycoord');
$comment       = $cgi->param('comment');

my $mode;

my $strSQL;

my $content = '';

my @errMsg;

my $dbh = dbConnect();

if($cgi->param('showpic')) {
   $mode = 'showpic';
}
else {
  $mode = 'list';
}

if ($mode eq 'add') {
  $content .= listAuthors($dbh);
  $content .= listRegions($dbh);
}

elsif ($mode eq 'showpic'){
  if ($id) {
    $content .= getPhoto($dbh, $id, $mode, $albumId, $stationId);
  }
  else {
    print "Location: /\n\n";
    exit(0);
  }
}


elsif ($mode eq 'list') {
  $content .= listPhotos($dbh, $authorId);
}

$dbh->disconnect; 
if ($content) {
  printDocument("<photo path='$pathGallery'>\n$content\n</photo>", "photo.${mode}.xsl", $parseXML); 
}
else {
#  print "Location: /cgi-bin/gallery/photo.pl?id=$id\n\n";
  print "Location: /\n\n";
}
