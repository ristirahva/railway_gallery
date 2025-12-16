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

my ($dbTable, $xsltFile);
my $xmlInfo;

my $parseXML = 1;

my $listManufacturers;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $mode;

my $content;

my $listCameras;

my ($id, $name, $manufacturerId); 

$id             = $cgi->param('id');
$manufacturerId = $cgi->param('photomanufacturerid');

$name           = $cgi->param('name');

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = listColumns($dbh, 'photomanufacturers', 'G_PHOTO_MANUFACTURER');
}

elsif ($cgi->param('insert')) {
 dbExecute($dbh, "INSERT INTO G_CAMERA (NAME, MANUFACTURERID) " . 
                 "VALUES ('$name', $manufacturerId)");
}

elsif ($cgi->param('update')) {
  dbExecute($dbh, "UPDATE G_CAMERA SET NAME='$name' WHERE ID=$id");
}


elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_PHOTO', 'CAMERAID', $delId)) {
    dbExecute($dbh, "DELETE FROM G_CAMERA WHERE ID = $delId");
  }
 }
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) {
    $id = $cgi->param('id');
    $mode = 'show';
  }
  if ($cgi->param('edit')) {
    $manufacturerId = $cgi->param('manufacturerid');
    $id = $cgi->param('id');
    $mode = 'edit';
    $content = listColumns($dbh, 'photomanufacturers', 'G_PHOTO_MANUFACTURER');
  }
  if ($id) {
    $content .= getCamera($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/camera.pl\n\n";
    exit(0);
  }
}

else {
  $mode = 'list';
  $listCameras = listCameras($dbh, $manufacturerId);
  $listManufacturers = listColumns($dbh, 'photomanufacturers', 'G_PHOTO_MANUFACTURER');
  $content = $listCameras . $listManufacturers;
}

$dbh->disconnect; 
if ($content) {
  printDocument("<camera>\n$content\n</camera>", "camera.admin.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/camera.pl?id=$id\n\n";
}
