#!/usr/local/bin/perl

BEGIN {
   unshift @INC, "/home/km/modules/";
}

#use strict;

use CGI;

use DBI;

use Web::Common;
use Misc::XML;
use DB::Database;

my $cgi = new CGI;

my $xcoord = $cgi->param('xcoord');
my $ycoord = $cgi->param('ycoord');

print "Content-type: text/html\n\n";

print<<EOT1;

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Strict//EN"
  "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
  <head>
    <meta http-equiv="content-type" content="text/html; charset=windows-1251"/>
    <title>лБТФБ НЕУФОПУФЙ</title>
    <script 
src="http://maps.google.com/maps?file=api&amp;v=2&amp;key=ABQIAAAAvMN8WfnuIshCRY1QhTpayBSULD_VExyWwRxRVku7bPoYrHSQxxQJktztX2MIFQ1u93ud8Z2pMtbBgA"
      type="text/javascript"></script>
    <script type="text/javascript">

    //<![CDATA[

    function load() {
      if (GBrowserIsCompatible()) {
        var map = new GMap2(document.getElementById("map"));
EOT1
print "        map.setCenter(new GLatLng($xcoord, $ycoord), 14);\n";
print<<EOT2;
               map.addControl(new GSmallMapControl());
               map.addControl(new GMapTypeControl());
               map.setMapType(G_SATELLITE_MAP );
               map.openInfoWindow(map.getCenter(), document.createTextNode("нЕУФП УЯЈНЛЙ: $xcoord x $ycoord")); 
      }
    }

    //]]>
    </script>
  </head>

  <body onload="load()" onunload="GUnload()">
    <div id="map" style="width: 770px; height: 550px"></div>
  </body>
</html>

EOT2
