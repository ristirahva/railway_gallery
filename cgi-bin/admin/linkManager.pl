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

