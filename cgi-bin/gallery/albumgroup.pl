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

my $mode;

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = " <albumgroup/> ";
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
    $content .= getAlbumGroup($dbh, $id, $mode);
    $content = "<albumgroup>\n$content\n</albumgroup>\n";
    #$mode = 'photos';
  }
  else {
    print "Location: /cgi-bin/gallery/albumgroup.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
 my $name = $cgi->param('name');
  dbExecute($dbh, "INSERT INTO G_ALBUM_GROUP (NAME) VALUES ('$name')");
}

elsif ($cgi->param('update')){
  my $name = $cgi->param('name');
  dbExecute($dbh, "UPDATE G_ALBUM_GROUP SET NAME='$name' WHERE ID=$id");
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_ALBUM', 'ALBUMGROUPID', $delId)) {
    dbExecute($dbh, "DELETE FROM G_ALBUM_GROUP WHERE ID = $delId");
  } 
 }
}

else {
  $mode = 'list';
  $content = "<albumgroup>\n" . listColumns($dbh, 'columns', 'G_ALBUM_GROUP') . "\n</albumgroup>";
}

$dbh->disconnect; 
if ($content) {
  printDocument($content, "albumgroup.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/albumgroup.pl?id=$id\n\n";
}

