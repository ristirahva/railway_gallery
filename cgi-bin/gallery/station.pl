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

my ($dbTable, $name, $xsltFile);
my $xmlInfo;

my $parseXML = 1;

my ($listCategories, $listRegions, $listRailways, $listLines, $listStations, $listLineStations);

my $cgi = new CGI;

my $cRegionId   = $cgi->cookie('regionid');
my $cRailwayId  = $cgi->cookie('railwayid');
my $cCategoryId = $cgi->cookie('categoryid');
my $cPreviousId = $cgi->cookie('stationid');

my $id = $cgi->param('id');
my $lineId     = $cgi->param('lineid');
my $lineName   = $cgi->param('linename');
my $regionId   = $cgi->param('regionid');
my $railwayId  = $cgi->param('railwayid');
my $categoryId = $cgi->param('categoryid');

my $wildcard   = $cgi->param('wildcard');

my $previousId           = $cgi->param('previous');
my $km                   = $cgi->param('km');
my $counter              = $cgi->param('counter');
if ($km == '')      { $km = 'NULL'; }
if (!$counter) {
  if ($km) { $counter = $km }
  else { 
    $counter = 'NULL';
  } 
}

my $mode;

my $content = '';

my $id                   = $cgi->param('id');

my $code                 = $cgi->param('code');
my $name                 = $cgi->param('name');
my $isExists             = $cgi->param('isexists');
my $creationYear         = $cgi->param('creationyear'); 
my $destroyYear          = $cgi->param('destroyyear'); 
my $isElectric           = $cgi->param('iselectric'); 
my $electricYear         = $cgi->param('electricyear'); 
my $destroyElectricYear  = $cgi->param('destroyelectricyear'); 
my $comment              = $cgi->param('comment');
my @phIds                = $cgi->param('phid');

if (!$creationYear)         { $creationYear = 'NULL'; }
if (!$electricYear)         { $electricYear = 'NULL'; }
if (!$destroyYear)          { $destroyYear  = 'NULL'; }
if (!$destroyElectricYear)  { $destroyElectricYear  = 'NULL'; }
if (!$km) { $km = 'NULL'; }
if (!$previousId) { $previousId = 'NULL'; }
if (!$counter) {
   if ($km) {
      $counter = $km;	
   } 
   else {
      $counter = 'NULL';
   } 
}

my $mode;

my $strSQL; 

my @errMsg;

my $dbh = dbConnect();

if ($cgi->param('insert') || $cgi->param('update')) {

 @errMsg = validateStation($name, $creationYear, $destroyYear, $electricYear, $destroyElectricYear);

 if ($cgi->param('insert')) {

   if (@errMsg) {
     $content = err2Xml(@errMsg);
     $mode = 'add';
   } 
   else { 
     # добавление данных по станции
     $strSQL =  "INSERT INTO G_STATION " .
                   "(CODE, CATEGORYID, REGIONID, RAILWAYID, NAME, " .
                   "ISEXISTS, CREATIONYEAR, ISELECTRIC, ELECTRICYEAR, DESTROYYEAR, DESTROYELECTRICYEAR, COMMENT) " . 
                   "VALUES ('$code', $categoryId, $regionId, $railwayId, '$name', ".
                   "'$isExists', $creationYear, '$isElectric', $electricYear, $destroyYear, $destroyElectricYear, " .
                   "'$comment')";
     dbExecute($dbh, $strSQL);
     my $lastInsertId = lastInsertId($dbh);
     # добавление данных по направлению
     if ($lineId) {
        $strSQL =  "INSERT INTO G_STATION_LINE(STATIONID, LINEID, KM, PREVIOUSID, COUNTER) " .
                   " VALUES ($lastInsertId, $lineId, $km, $previousId, $counter)";
        dbExecute($dbh, $strSQL);
        $cCategoryId  = $cgi->cookie(-name =>'categoryid', -value=>$categoryId, -expires=>'+3h');
        $cRegionId    = $cgi->cookie(-name =>'regionid',   -value=>$regionId,   -expires=>'+3h');
        $cRailwayId   = $cgi->cookie(-name =>'railwayid',  -value=>$railwayId,  -expires=>'+3h');
        print $cgi->header(-cookie=>[$cRegionId, $cRailwayId], -location=>"/cgi-bin/gallery/line.pl?stations=1&amp;id=$lineId&amp;categoryid=$categoryId&amp;railwayid=$railwayId&amp;regionid=$regionId");
     }
     $mode = 'list';
   }
 }

 elsif($cgi->param('update')) {

   if (@errMsg) {
     $content = err2Xml(@errMsg);
     $mode = 'edit';
   }
   else {
     # изменение данных по станции
     $strSQL = "UPDATE G_STATION SET CATEGORYID=$categoryId, REGIONID=$regionId, RAILWAYID=$railwayId, " . 
               "CODE='$code', NAME='$name', CREATIONYEAR=$creationYear, DESTROYYEAR=$destroyYear, " .
               "ISEXISTS='$isExists', ISELECTRIC='$isElectric', ELECTRICYEAR=$electricYear, DESTROYELECTRICYEAR=$destroyElectricYear, " .
               "COMMENT='$comment' WHERE ID=$id"; 
     dbExecute($dbh, $strSQL);
     # изменение данных по направлению
     if ($lineId) {
       $strSQL = "UPDATE G_STATION_LINE SET KM=$km, " .
                 "PREVIOUSID=$previousId, WHERE STATIONID=$id"; 
       dbExecute($dbh, $strSQL);
     }
     $mode = 'show';
   }   
 }
}

elsif($cgi->param('insertex')) {
   my $stationId = $cgi->param('stationid');
   dbExecute($dbh, "INSERT INTO G_STATION_LINE (STATIONID, LINEID) VALUES($stationId, $lineId)");
   $mode = 'list';
}

elsif($cgi->param('insertphotos')) {
   foreach my $phId (@phIds) {
      dbExecute($dbh, "INSERT INTO G_PHOTO_STATION (PHOTOID, STATIONID) VALUES($phId, $id)");
   }   
   $mode = 'photos';
}

elsif ($cgi->param('rmphotos')) {
   my @rmphotos = $cgi->param('delete');
   dbExecute($dbh, "DELETE FROM G_PHOTO_STATION WHERE STATIONID=$id AND PHOTOID IN(" . join(", ", $cgi->param('rmphoto')) . ")");
   $mode = 'photos';
}

elsif ($cgi->param('rm')) {
   dbExecute($dbh, "DELETE FROM G_STATION_LINE WHERE STATIONID IN (" . join(", ", $cgi->param('delete')) . ")");
   $mode = 'list';
}

elsif ($cgi->param('updatelines')) {
   my $lineId2 = $cgi->param('lineid2');
   dbExecute($dbh, "UPDATE G_STATION_LINE SET PREVIOUSID=$previousId, KM=$km, COUNTER=$counter " .
                   " WHERE STATIONID=$id AND LINEID=$lineId2");
   $mode = 'show';
}

elsif ($cgi->param('add')) {
 $mode = 'add';
}

elsif ($cgi->param('addphoto')) {
 $mode = 'addphoto';
}

elsif ($cgi->param('addex')) {
  $mode = 'addex';
}

elsif ($cgi->param('show')) {
  $mode = 'show';
}

elsif ($cgi->param('edit')) {
  $mode = 'edit';
}

elsif ($cgi->param('lines')) {
  $mode = 'lines';
}

elsif ($cgi->param('photos')) {
  $mode = 'photos';
}

else {
  $mode = 'list';
}

if ($mode eq 'add') {
  $listRegions        = listRegions($dbh);
  $listCategories     = listColumns($dbh, 'categories', 'G_CATEGORY');
  $listRailways       = listColumns($dbh, 'railways', 'G_RAILWAY');
  $listLines          = listColumns($dbh, 'lines', 'G_LINE');
  $listStations       = listStations($dbh, $lineId);

  $content = $listRegions . $listCategories . $listRailways . $listLines . $listStations;
}

elsif ($mode eq 'addphoto') {
  $content  = getStation($dbh, $id, $mode);
  $content  .= listPhotosExStation($dbh, $id, $name, $wildcard);
}

elsif ($mode eq 'addex') {
  $mode = 'addex';
  $content           = listStationsEx($dbh, $lineId);
}

elsif ($mode eq 'show') {
  $mode = 'show';
  $content = getStation($dbh, $id, $mode);
}

elsif($mode eq 'edit') {
 
 $mode = 'edit';
 $content        = listRegions($dbh);
 $content        .= listColumns($dbh, 'categories', 'G_CATEGORY');
 $content       .= listColumns($dbh, 'railways', 'G_RAILWAY');
 $content          .= listColumns($dbh, 'lines', 'G_LINE');
# $listStations       = listStations($dbh);

 $content .= &getStation($dbh, $id, $mode);
}

elsif ($mode eq 'lines') {
  my $lineId2 = $cgi->param('lineid2');
  if ($lineId2) {
    $content = getStation($dbh, $id, $mode, $lineId2) .  &listStations($dbh, $lineId2);
  }
  else {
     $mode = 'list';
  }
}

elsif ($mode eq 'photos') {
  $content     = getStation($dbh, $id, $mode);
  $content     .= listPhotosInStation($dbh, $id);
}

else {
# $mode = 'list';
# $content          = listStations($dbh, $lineId, $regionId, $railwayId);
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
  printDocument("<station lineid='$lineId' linename='$lineName' regionid='$cRegionId' railwayid='$cRailwayId' categoryid='$cCategoryId' previousid='$previousId'>$content</station>", "station.admin.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/station.pl?id=$id&amp;lineid=$lineId&amp;categoryid=$categoryId&amp;railwayid=$railwayId&amp;regionid=$regionId\n\n";
}

