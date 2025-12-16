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

my $id   = $cgi->param('id');

my ($name, $description);
my $mode;

my $lineId;

my $railwayId = $cgi->param('railwayId');

my $dbh = dbConnect();

my ($userId, $userName, $userSurname, $userFathername, $preferredRegionId);
my ($cUserId, $cUserName, $cUserSurname, $cUserFathername, $cPreferredRegionId);

my $operContent;

if (!$cgi->cookie() && !$cgi->cookie('userid')) {
   my $login = $ENV{REMOTE_USER};
   ($userId, $userName, $userSurname, $userFathername, $preferredRegionId) = authorize($dbh, $login);
   $cUserName           = $cgi->cookie(-name =>'username', -value=>$userName, -expires=>'+3h');
   $cUserSurname        = $cgi->cookie(-name =>'usersurname', -value=>$userSurname, -expires=>'+3h');
   $cUserFathername     = $cgi->cookie(-name =>'userfathername', -value=>$userFathername, -expires=>'+3h');
   $cPreferredRegionId  = $cgi->cookie(-name =>'preferredregionid', -value=>$preferredRegionId, -expires=>'+3h');
}

open LOG, ">>/home/km/wwwlog/foo.log";

if ($cgi->param('add')) {
  $mode = 'add';
  $content = "   <add/>\n";
}

elsif ($cgi->param('insert')) {
  $mode='add';
  $name = $cgi->param('name');
  $description = $cgi->param('description');
  dbExecute($dbh, "INSERT INTO G_LINE (NAME, DESCRIPTION) VALUES ('$name', '$description')");
}

elsif ($cgi->param('update')) {
  $id   = $cgi->param('id');
  $name = $cgi->param('name');
  $description = $cgi->param('description');
  dbExecute($dbh, "UPDATE G_LINE SET NAME='$name', DESCRIPTION='$description' WHERE ID=$id");
print LOG "Done!!!\n\n";
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) { 
    $lineId = $cgi->param('id');
    $mode = 'show'; 
  }
  if ($cgi->param('edit')) { 
    $lineId = $cgi->param('id');
    $mode = 'edit'; 
  }
  if ($lineId) {
    $content = getLine($dbh, $lineId, $mode);
    $content .= listStations($dbh, $lineId);
  }
  else {
    print "Location: /cgi-bin/gallery/line.pl\n\n";
    exit(0);
  }
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
print LOG "rmButton\n\n";
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_STATION_LINE', 'LINEID', $delId)) {
   dbExecute($dbh, "DELETE FROM G_LINE WHERE ID = $delId");
  } 
 }
}

elsif ($cgi->param('stations')) {
 $lineId = $cgi->param('id');
 my $lineName=$cgi->param('name');
 print "Location: /cgi-bin/gallery/station.pl?lineid=$lineId&amp;linename=$lineName&amp;railwayId=$railwayId&amp;list=1\n\n";
 exit(0);
}

else {
 $mode='list';
 $content = listColumns($dbh, 'columns', 'G_LINE');
}
$dbh->disconnect; 
close LOG;

if ($content) {
 printDocument("<line mode='$mode' name='$name'>\n$content\n</line>", "line.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/line.pl?mode=list\n\n";
}

