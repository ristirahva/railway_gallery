#!/usr/local/bin/perl -w

BEGIN {
   unshift @INC, "/home/km/modules/";
}

use strict;

use CGI; 

use DBI;

#use Apache::Htpasswd;
##use Authen::Htpasswd;

use Web::Common;
use Misc::XML;
use DB::Database;
use DB::Util;
use Gallery::Database;

my ($dbTable, $name, $xsltFile);
my $xmlInfo;

my $parseXML = 1;

my $list;

my $mode;
my $content;

my $cgi = new CGI;

my $id = $cgi->param('id');

my $usergroupid = $cgi->param('usergroupid');
my $name        = $cgi->param('name');
my $fatherName  = $cgi->param('fathername');
my $surName     = $cgi->param('surname');
my $email       = $cgi->param('email');
my $uin         = $cgi->param('uin');
my $url         = $cgi->param('url');
my $info        = $cgi->param('info');
my $login       = $cgi->param('login');
my $passwd      = $cgi->param('passwd');

my $dbh = dbConnect();
if ($cgi->param('add')) {
   $mode = 'add';
   #$content = ' ';
   $content = listColumns($dbh, 'usergroups', 'G_USERGROUP');
}

elsif ($cgi->param('show') || $cgi->param('edit')){
  if ($cgi->param('show')) {
    $id = $cgi->param('id');
    $mode = 'show';
  }
  if ($cgi->param('edit')) {
    $id = $cgi->param('id');
    $mode = 'edit';
    $content = listColumns($dbh, 'usergroups', 'G_USERGROUP');
  }

  if ($id) {
    $content .= getAuthor($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/author.pl&list=1\n\n";
    exit(0);
  }
}

elsif ($cgi->param('insert')) {
#  my $passwd = new Apache::Htpasswd("/home/km/settings/.htpasswd", 0, 1);
#  if ($passwd->htpasswd($login, $passwd)) {
##  my $passwd = Apache::Htpasswd->new(PasswdFile => '/home/km/settings/.htpasswd', UseMD5 => 1);
##  if ($passwd->htpasswd($login, $passwd)) {
##  my $passwd = Authen::Htpasswd->new("/home/km/settings/.htpasswd");
## if ($passwd->add_user($login, $passwd)) {
   if (1) {
    dbExecute($dbh, "INSERT INTO G_AUTHOR (GROUPID, NAME, FATHERNAME, SURNAME, EMAIL, UIN, URL, INFO, LOGIN) " .
                 "VALUES ($usergroupid, '$name', '$fatherName', '$surName', '$email', '$uin', '$url', '$info', '$login')");
  }
  else {
    # TODO! ошибка регистрации
  }
}

elsif ($cgi->param('update')) {
 dbExecute($dbh, "UPDATE G_AUTHOR SET GROUPID = $usergroupid, FATHERNAME='$fatherName', NAME='$name', SURNAME='$surName', " . 
                                     "EMAIL='$email', UIN='$uin', URL='$url', INFO='$info' , LOGIN='$login'" . 
                                " WHERE ID=$id");
}

elsif ($cgi->param('rm')) {
 my @delId = $cgi->param('delete');
 foreach my $delId (@delId) {
  if (!hasRecords($dbh, 'G_PHOTO', 'AUTHORID', $delId)) {
   dbExecute($dbh, "DELETE FROM G_AUTHOR WHERE ID = $delId");
  } 
#  dbExecute($dbh, "DELETE FROM G_AUTHOR WHERE ID IN (" . join(", ", $cgi->param('delete')) . ")");
 }
}
else {
 $mode = 'list';
 $content = listAuthors($dbh);
}
$dbh->disconnect; 
if ($content) {
 printDocument("<author>\n$content\n</author>", "author.admin.${mode}.xsl", $parseXML); 
}
else {
 print "Location: /cgi-bin/gallery/author.pl?id=$id\n\n";
}

