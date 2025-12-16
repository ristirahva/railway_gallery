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

my ($listManufacturers, $listLenses, $focusWide, $focusTele, $apertureWide, $apertureTele);

my $cgi = new CGI;

my $id = $cgi->param('id');

my $mode;

my $content;

my ($id, $name, $manufacturerId); 

$id             = $cgi->param('id');
$manufacturerId = $cgi->param('photomanufacturerid');

$name           = $cgi->param('name');
$focusWide      = $cgi->param('focuswide');
$focusTele      = $cgi->param('focustele');
$apertureWide   = $cgi->param('aperturewide');
$apertureTele   = $cgi->param('aperturetele');

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = listColumns($dbh, 'photomanufacturers', 'G_PHOTO_MANUFACTURER');
}

elsif ($cgi->param('insert')) {
 dbExecute($dbh, "INSERT INTO G_LENSE (NAME, MANUFACTURERID, FOCUSWIDE, FOCUSTELE, APERTUREWIDE, APERTURETELE) " . 
                 "VALUES ('$name', $manufacturerId, '$focusWide', '$focusTele', '$apertureWide', '$apertureTele')");
}

elsif ($cgi->param('update')) {
  dbExecute($dbh, "UPDATE G_LENSE SET NAME='$name', MANUFACTURERID=$manufacturerId, FOCUSWIDE=$focusWide, FOCUSTELE=$focusTele, APERTUREWIDE=$apertureWide, APERTURETELE=$apertureTele WHERE ID=$id");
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
    $content .= getLense($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/lense.pl\n\n";
    exit(0);
  }
}

else {
  $mode = 'list';
  $listLenses = listLenses($dbh, $manufacturerId);
  $listManufacturers = listColumns($dbh, 'photomanufacturers', 'G_PHOTO_MANUFACTURER');
  $content = $listLenses . $listManufacturers;
}

$dbh->disconnect; 
if ($content) {
  printDocument("<lense>\n$content\n</lense>", "lense.admin.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/lense.pl?id=$id\n\n";
}
