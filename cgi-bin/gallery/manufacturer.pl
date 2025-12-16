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
    print "Location: /cgi-bin/gallery/manufacturer.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
  dbExecute($dbh, "INSERT INTO G_PHOTO_MANUFACTURER (NAME) VALUES ('$name')");
}

elsif ($cgi->param('update')){
  dbExecute($dbh, "UPDATE G_COUNTRY SET NAME='$name' WHERE ID=$id");
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_CAMERA', 'MANUFACTURERID', $delId) && !hasRecords($dbh, 'G_LENSE', 'MANUFACTURERID', $delId)) {
    dbExecute($dbh, "DELETE FROM G_MANUFACTURER WHERE ID = $delId");
  } 
 }
}

elsif ($cgi->param('cameras')) {
  my $name=$cgi->param('name');
  print "Location: /cgi-bin/gallery/camera.pl?ohotomanufacturerid=$id&name=$name\n\n";
  exit(0);
}

elsif ($cgi->param('lenses')) {
  my $name=$cgi->param('name');
  print "Location: /cgi-bin/gallery/lense.pl?photomanufacturerid=$id&name=$name\n\n";
  exit(0);
}

else {
  $mode = 'list';
  $content = listManufacturers($dbh);
}

$dbh->disconnect; 
if ($content) {
  printDocument("<manufacturer>\n$content\n</manufacturer>", "manufacturer.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/manufacturer.pl?id=$id\n\n";
}

