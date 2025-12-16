#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use CGI;

use DBI;
use DB::Database;

use IO::File;

my $q = new CGI();

my @ids = $q->param('delete');

my $strSQL = 'DELETE FROM HTTP_LOG WHERE ID IN(' . join(', ', @ids) . ')';

my $dbh = dbConnect();
if ($dbh) {
 dbExecute($dbh, $strSQL);
 $dbh->disconnect;
}

print "Location: /cgi-bin/admin/logreaddbxml.pl\n\n";
