#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use strict;

use DBI;

use Web::Common;
use DB::Database;
use DB::Util;

use Misc::XML;

my $parseXML = 1;

my $dbh = dbConnect();

my $content = listColumnsMain($dbh, 'G_TABLES');

$dbh->disconnect;

printDocument("<menu name='Главное меню'>\n$content\n</menu>", 'mainMenu.xsl', $parseXML);

