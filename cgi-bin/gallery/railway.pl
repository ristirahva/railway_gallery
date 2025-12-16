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

my $mode;

my ($listCountries, $listRailways);

my $content;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $dbh = dbConnect();

my $countryId  = $cgi->param('countryid');

my $name         = $cgi->param('name');
my $creationYear = $cgi->param('creationyear');
my $destroyYear  = $cgi->param('destroyyear');
my $description  = $cgi->param('description');

if (!$creationYear) { $creationYear = 'NULL' };
if (!$destroyYear)  { $destroyYear = 'NULL' };

if ($cgi->param('add')) {
  $mode = 'add';
  $content = listColumns($dbh, 'countries', 'G_COUNTRY');
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) {
    $mode = 'show';
  }
  if ($cgi->param('edit')) {
    $mode = 'edit';
    $content = listColumns($dbh, 'countries', 'G_COUNTRY');
  }
  if ($id) {
    $content .= getRailway($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/railway.pl\n\n";
    exit(0);
  }
}


elsif ($cgi->param('insert')) {
  dbExecute($dbh, "INSERT INTO G_RAILWAY (COUNTRYID, NAME, CREATIONYEAR, DESTROYYEAR, DESCRIPTION) " . 
                  "VALUES ($countryId, '$name', $creationYear, $destroyYear, '$description')");
}

elsif ($cgi->param('update')) {
  dbExecute($dbh, "UPDATE G_RAILWAY SET NAME='$name', CREATIONYEAR='$creationYear', DESTROYYEAR='$destroyYear', DESCRIPTION='$description', COUNTRYID='$countryId' WHERE ID=$id");
}

elsif ($cgi->param('rm')) {
  my @delId = $cgi->param('delete');
  foreach my $delId (@delId) {
    if (!hasRecords($dbh, 'G_STATION', 'RAILWAYID', $delId)) {
       dbExecute($dbh, "DELETE FROM G_RAILWAY WHERE ID = $delId");
    }
  }
}

else {
  $mode = 'list';
  $listRailways = listRailways($dbh, $countryId);
  $listCountries = listColumns($dbh, 'countries', 'G_COUNTRY');
  $content = $listRailways . $listCountries;
}

$dbh->disconnect; 
if ($content) {
  printDocument("<railway>$content</railway>", "railway.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/railway.pl?id=$id\n\n";
}

