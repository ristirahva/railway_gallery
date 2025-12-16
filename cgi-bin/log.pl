#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

#use IO::File;

use DBI;

use Web::Common;

use DB::Database;
use DB::Util;

my $logdir='/archive/home/km/wwwlog/';
my $logfile=$logdir . "log";
#my $fh = new IO::File->new($logdir . $logfile);
#print $fh "test!\n";
#undef $fh;
my @accessTime = localtime(time());
open LOGFILE, ">>$logfile";                                 
print LOGFILE $accessTime[3] . "/" . ($accessTime[4] + 1) . "/" . ($accessTime[5] + 1900) . 
      sprintf(" %02u:%02u:%02u\t", $accessTime[2], $accessTime[1], $accessTime[0]) .
        $ENV{DOCUMENT_URI} . 
        "\t$ENV{REMOTE_ADDR}\t$ENV{HTTP_REFERER}\t$ENV{HTTP_USER_AGENT}\n";
close LOGFILE;

my $dbh = dbConnect();
if (!$dbh) {
 exit(0);
}
else {
# print "finish!\n";
}
my @envVars = getEnv();
if (@envVars) {
  log2DB(@envVars);
}

