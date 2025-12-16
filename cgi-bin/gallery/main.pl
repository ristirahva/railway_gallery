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
use Gallery::Web;

my ($dbTable, $name, $xsltFile);
my $xmlInfo;

my $parseXML = 1;

my $content;

my ($name, $description);
my $mode;

my $lineId;

my $cgi = new CGI;

my $dbh = dbConnect();

my ($userId, $userName, $userSurname, $userFathername, $code);
my ($cUserId, $cUserName, $cUserSurname, $cUserFathername, $cCode, $cLogin);

my $login = $ENV{REMOTE_USER};
#if (!$cgi->cookie() || !$cgi->cookie('userid') || !$cgi->cookie('code') || !$cgi->cookie('login') || $cgi->cookie('login') ne $login) {
if (!isAuthorized($cgi)) {
   ($userId, $code, $userName, $userSurname, $userFathername) = authorize($dbh, $login);
   $cUserId          = $cgi->cookie(-name =>'userid', -value=>$userId, -expires=>'+2h');
   $cUserName        = $cgi->cookie(-name =>'username', -value=>$userName, -expires=>'+2h');
   $cUserSurname     = $cgi->cookie(-name =>'usersurname', -value=>$userSurname, -expires=>'+2h');
   $cUserFathername  = $cgi->cookie(-name =>'userfathername', -value=>$userFathername, -expires=>'+2h');
   $cCode            = $cgi->cookie(-name =>'code', -value=>$code, -expires=>'+2h');
   $cLogin           = $cgi->cookie(-name =>'login', -value=>$code, -expires=>'+2h');
}

#print $cgi->header(-cookie=>[$cUserId, $cUserName, $cUserSurname, $cUserFathername, $cCode, $cLogin], -location=>"/cgi-bin/gallery/photo.pl?searchauthorid=$userId");
print $cgi->header(-cookie=>[$cUserId, $cUserName, $cUserSurname, $cUserFathername, $cCode, $cLogin], -refresh=>"0; URL=/cgi-bin/gallery/photo.pl?searchauthorid=$code");
#print $cgi->header(-cookie=>[$cUserId, $cUserName, $cUserSurname, $cUserFathername, $cCode, $cLogin]);

#print "<html><body><a href='/cgi-bin/gallery/photo.pl?searchauthorid=$userId'>Вход</a></body></html>";
