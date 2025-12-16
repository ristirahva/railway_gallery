#!/usr/local/bin/perl

use DBI;
   my $connStr = "DBI:mysql:km:localhost";
   my $dbh = DBI->connect($connStr,
                          'km',
                          'kostya');
   if(!defined $dbh) {
      print DBI->errstr;
      print "error!\n";
   }
   else {
      print "finish!\n";
   }

