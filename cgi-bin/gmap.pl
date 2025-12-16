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

my $parseXML = 1;

my $cgi = new CGI;

my $xcoord = $cgi->param('xcoord');
my $ycoord = $cgi->param('ycoord');

my $content = "<map xcoord='$xcoord' ycoord='$ycoord'/>\n";

printDocument($content, "gmap.xsl", $parseXML);
