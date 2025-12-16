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

my $name = $cgi->param('name');
my $nameOrig = $cgi->param('name_orig');

my $mode;

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = "  ";
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) {
    $id = $cgi->param('id');
    $mode = 'show';
  }
  if ($cgi->param('edit')) {
    $id = $cgi->param('id');
    $mode = 'edit';
  }

  if ($id) {
    $content .= getCountry($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/country.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
  dbExecute($dbh, "INSERT INTO G_COUNTRY (NAME, NAME_ORIG) VALUES ('$name', '$nameOrig')");
}

elsif ($cgi->param('update')){
  dbExecute($dbh, "UPDATE G_COUNTRY SET NAME='$name', NAME_ORIG='$nameOrig' WHERE ID=$id");
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_REGION', 'COUNTRYID', $delId) && !hasRecords($dbh, 'G_RAILWAY', 'COUNTRYID', $delId)) {
    dbExecute($dbh, "DELETE FROM G_COUNTRY WHERE ID = $delId");
  } 
 }
}

elsif ($cgi->param('regions')) {
  my $name=$cgi->param('name');
  print "Location: /cgi-bin/gallery/region.pl?countryid=$id&name=$name\n\n";
  exit(0);
}

elsif ($cgi->param('railways')) {
  my $name=$cgi->param('name');
  print "Location: /cgi-bin/gallery/railway.pl?countryid=$id&name=$name\n\n";
  exit(0);
}

else {
  $mode = 'list';
  $content = listCountries($dbh);
}

$dbh->disconnect; 
if ($content) {
  printDocument("<country>\n$content\n</country>", "country.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/country.pl?id=$id\n\n";
}

