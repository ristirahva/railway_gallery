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

my ($listCountries, $listRegions);

my $cgi = new CGI;

my $id = $cgi->param('id');

my $mode;

my $content;

my ($id, $name, $nationalName, $description, $code, $countryId); 

$id        = $cgi->param('id');
$countryId = $cgi->param('countryid');

$code          = $cgi->param('code');
$name          = $cgi->param('name');
$nationalName  = $cgi->param('nationalname');

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = listColumns($dbh, 'countries', 'G_COUNTRY');
}

elsif ($cgi->param('insert')) {
 $nationalName  = $cgi->param('nationalname');
 dbExecute($dbh, "INSERT INTO G_REGION (CODE, NAME, NAME_ORIG, COUNTRYID) " . 
                 "VALUES ('$code', '$name', '$nationalName', $countryId)");
}

elsif ($cgi->param('update')) {
  $description = $cgi->param('description');
  dbExecute($dbh, "UPDATE G_REGION SET CODE='$code', NAME='$name', NAME_ORIG='$nationalName', DESCRIPTION='$description', COUNTRYID=$countryId WHERE ID=$id");
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) {
    $id = $cgi->param('id');
    $mode = 'show';
  }
  if ($cgi->param('edit')) {
    $countryId = $cgi->param('countryid');
    $id = $cgi->param('id');
    $mode = 'edit';
    $content = listColumns($dbh, 'countries', 'G_COUNTRY');
  }
  if ($id) {
    $content .= getRegion($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/region.pl\n\n";
    exit(0);
  }
}

elsif ($cgi->param('rm')) {
  my @delId = $cgi->param('delete');
  foreach my $delId (@delId) {
    if (!hasRecords($dbh, 'G_STATION', 'REGIONID', $delId)) {
       dbExecute($dbh, "DELETE FROM G_REGION WHERE ID = $delId");
    }
  }
}

else {
  $mode = 'list';
  $listRegions = listRegions($dbh, $countryId);
  $listCountries = listColumns($dbh, 'countries', 'G_COUNTRY');
  $content = $listRegions . $listCountries;
}

$dbh->disconnect; 
if ($content) {
  printDocument("<region>\n$content\n</region>", "region.admin.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/region.pl?id=$id\n\n";
}
