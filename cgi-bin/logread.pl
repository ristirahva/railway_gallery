#!/usr/local/bin/perl

#use IO::File;

my $logdir='/archive/home/km/wwwlog/';
my $logfile=$logdir . "log";
#my $fh = new IO::File->new($logdir . $logfile);
#print $fh "test!\n";
#undef $fh;

print "Content-Type: text/html\n\n";

print <<HEADER;
<HTML>
 <header>
   <link rel="stylesheet" type="text/css" href="/styles/main.css">
   <title>
     Statistics
   </title>
 </header>		
 <BODY>
   <TABLE border="1">
     <TR>
       <TH>Time</th><th>Page</th><th>Address</th><th>Referer</th><th>User Agent</th>
     </TR>
HEADER


open LOGFILE, "<$logfile";                                 

my ($str, @tr, $td);
while ($str = <LOGFILE>) {
   @tr = split(/\t/, $str);
   print "     <tr>\n";
   
   print "<td>$tr[0]</td><td><a href='$tr[1]'>$tr[1]</a></td><td>$tr[2]</td><td><a href='$tr[3]'>$tr[3]</a></td><td>$tr[4]</td>\n";

   print "     </tr>\n";
}

close LOGFILE;

print <<FOOTER;
    </table>
  </body>
</html>
FOOTER
###
