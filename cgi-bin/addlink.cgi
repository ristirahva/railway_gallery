#!/usr/local/bin/perl

use CGI;

my $webRoot = '/home/httpd/vhosts/km.spb.ru';

my $unsorted = $webRoot . '/links/unsorted/unsorted.html';
my $returnPage = '/links/addlink.html';

my $co = new CGI;


my ($day, $month, $year) = (localtime(time()))[3..5];

$year += 1900;
$month++;


open UNSORTED, ">>$unsorted";

print UNSORTED "<a href='" . $co->param("URL") ."' target='blank'>" . $co->param("description") . "</a>";
print UNSORTED "<!-- Date: $day/$month/$year --><br>\n";

close UNSORTED;



print "Location: $returnPage\n\n";


###