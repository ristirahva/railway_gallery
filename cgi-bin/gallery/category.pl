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

my $mode;

my $content;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $dbh = dbConnect();

if ($cgi->param('add')) {
  $mode  = 'add';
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
    $content .= getCategory($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/category.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
  my $shortName = $cgi->param('shortname');
  my $name = $cgi->param('name');
  dbExecute($dbh, "INSERT INTO G_CATEGORY (SHORTNAME, NAME) VALUES ('$shortName', '$name')");
}

elsif ($cgi->param('update')) {
  my $shortName = $cgi->param('shortname');
  my $name = $cgi->param('name');
  dbExecute($dbh, "UPDATE G_CATEGORY SET NAME='$name', SHORTNAME='$shortName' WHERE ID=$id"); 
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_STATION', 'CATEGORYID', $delId)) {
   dbExecute($dbh, "DELETE FROM G_CATEGORY WHERE ID = $delId");
  } 
 }
}
else {
  $mode = 'list';
  $content = listColumns($dbh, 'columns', 'G_CATEGORY');
}
$dbh->disconnect; 
if ($content) {
 printDocument("<category>$content</category>", "category.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/category.pl?id=$id\n\n";
}

