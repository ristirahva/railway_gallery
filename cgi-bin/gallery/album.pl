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

my $strSQL;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $mode;

my $dbh = dbConnect();
if ($cgi->param('add')) {
  $mode = 'add';
  $content = " <album/> ";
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
    $content .= getAlbum($dbh, $id, $mode);
    if ($mode eq 'edit') {
      $content .= listGroupAlbums($dbh);
    }
    $content = "<album>\n$content\n</album>\n";
    #$mode = 'photos';
  }
  else {
    print "Location: /cgi-bin/gallery/album.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
 my $name = $cgi->param('name');
  dbExecute($dbh, "INSERT INTO G_ALBUM (NAME) VALUES ('$name')");
}

elsif ($cgi->param('update')){
  my $name = $cgi->param('name');
  my $albumGroupId = $cgi->param('albumgroupid');

  $strSQL = "UPDATE G_ALBUM SET NAME='$name'" . ($albumGroupId? ", ALBUMGROUPID = $albumGroupId" : '') . " WHERE ID=$id";  
  
  dbExecute($dbh, $strSQL);
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_ALBUM_PHOTO', 'ALBUMID', $delId)) {
    dbExecute($dbh, "DELETE FROM G_ALBUM WHERE ID = $delId");
  } 
 }
}

else {
  $mode = 'list';
  $content = "<album>\n" . listColumns($dbh, 'columns', 'G_ALBUM') . "\n</album>";
}

$dbh->disconnect; 
if ($content) {
  printDocument($content, "album.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/album.pl?id=$id\n\n";
}

