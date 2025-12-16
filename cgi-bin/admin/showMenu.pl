#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use strict;

use CGI; 

use DBI;

use DB::Database;
use DB::Util;

use Misc::XML;


my $parseXML = 1;
my $contentType;
my ($dbTable, $name, $xsltFile);
my $xmlInfo;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $dbh = dbConnect();

#my $cursor = dbQuery($dbh, "SELECT DBTABLE, NAME, XSLTFILE FROM G_TABLES WHERE ID=$id");

#$cursor->bind_columns(undef, \($dbTable, $name, $xsltFile));
#if ($cursor->fetch) {
#}
#$cursor->finish;

($dbTable, $name, $xsltFile) = getMenuInfo($id);

my $list = listColumns($dbh, $dbTable, $name);

$dbh->disconnect; 

printDocument("<menu id='$id' name='$name'>\n$list\n</menu>", $xsltFile, $parseXML);
