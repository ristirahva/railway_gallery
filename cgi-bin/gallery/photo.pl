#!/usr/local/bin/perl -w

BEGIN {
   unshift @INC, "/home/km/modules/";
}

#use strict;

use CGI; 

use DBI;

use Web::Common;
use Misc::XML;

use DB::Database;
use DB::Util;

use Locale::Recode;

use Image::Resize;
use GD::Image;

use Gallery::Database;
use Gallery::Web;
use Gallery::Image;

my $xmlInfo;

my $parseXML = 1;

my ($listAuthors, $listRegions, $listAlbums, $listPhotos);

my $cgi = new CGI;

my ($id, $fileName, $previewName, $uploadFile, $uploadPreview, 
    $isCollection, $name, $place, $creation, $creationStr, $xCoord, $yCoord, $description, $comment, $authorId, $regionId); 

my ($cDay, $cMonth, $cYear, $cHour, $cMin, $cSec);

my ($searchCameraId, $searchLenseId, $searchRegionId, $searchAuthorId, $searchAlbumId, $searchLenseId, $searchName, $searchNameEncoded, $searchPlace, $searchPlaceEncoded);

my ($userId, $userName, $userSurname, $userFathername, $code, $login, $preferredRegionId);

my $albumId;

my $cameraId;

my $lenseId;

my $albumIds;

my $dbh = dbConnect();

if (!isAuthorized($cgi)) {
   ($userId, $code, $userName, $userSurname, $userFathername, $preferredRegionId) = authorize($dbh, $ENV{REMOTE_USER});
   $cUserId             = $cgi->cookie(-name =>'userid', -value=>$userId, -expires=>'+2h');
   $cUserName           = $cgi->cookie(-name =>'username', -value=>$userName, -expires=>'+2h');
   $cUserSurname        = $cgi->cookie(-name =>'usersurname', -value=>$userSurname, -expires=>'+2h');
   $cUserFathername     = $cgi->cookie(-name =>'userfathername', -value=>$userFathername, -expires=>'+2h');
   $cPreferredRegionId  = $cgi->cookie(-name =>'preferredregionid', -value=>$preferredRegionId, -expires=>'+2h');
   $cCode               = $cgi->cookie(-name =>'code', -value=>$code, -expires=>'+2h');
   $cLogin              = $cgi->cookie(-name =>'login', -value=>$ENV{REMOTE_USER}, -expires=>'+2h');

}
else {
   $userId   = $cgi->cookie('userid');
   $userName   = $cgi->cookie('username');
   $userSurname = $cgi->cookie('usersurname');
   $userFathername   = $cgi->cookie('userfathername');
   $preferredRegionId   = $cgi->cookie('preferredRegionId');
   $code   = $cgi->cookie('code');
   $login  = $cgi->cookie('login');
}

$id            = $cgi->param('id');
$cameraId      = $cgi->param('cameraid');
$lenseId       = $cgi->param('lenseid');
$authorId      = $cgi->param('authorid');
$regionId      = $cgi->param('regionid');
$fileName      = $cgi->param('filename');
if ($#filename > 36) {
   exit(0);
}
$previewName   = $cgi->param('previewname');
$uploadPreview = $cgi->param('uploadpreview');
$uploadFile    = $cgi->param('uploadfile');
$creation      = $cgi->param('creation');
$creationStr   = $cgi->param('creationstr');
$name          = $cgi->param('name');
$isCollection  = $cgi->param('iscollection');
if (!$isCollection) { $isCollection = '0'; }
$place         = $cgi->param('place');
$description   = $cgi->param('description');

$cDay           = $cgi->param('day');
$cMonth         = $cgi->param('month');
$cYear          = $cgi->param('year');

$cHour          = $cgi->param('hour');
$cMin           = $cgi->param('min');
$cSec           = $cgi->param('sec');

$xCoord        = $cgi->param('xcoord');
$yCoord        = $cgi->param('ycoord');
$comment       = $cgi->param('comment');

#$albumId      = $cgi->param('albumid');

@albumIds      = $cgi->param('albumids');

$searchRegionId     = $cgi->param('searchregionid');
$searchAuthorId     = $cgi->param('searchauthorid');
$searchAlbumId      = $cgi->param('searchalbumid');
$searchCameraId     = $cgi->param('searchcameraid');
$searchLenseId      = $cgi->param('searchlenseid');
$searchName         = $cgi->param('searchname');
$searchNameEncoded  = urlEncode($searchName);
$searchPlace        = $cgi->param('searchplace');
$searchPlaceEncoded = urlEncode($searchPlace);
$searchFileName     = $cgi->param('searchfile');

my $from        = $cgi->param('from');
if (!$from) { $from = 0; } 

my $mode;

my $strSQL;

my $content = '';

my @errMsg;

my $creation = sprintf("%04u%02u%02u%02u%02u%02u", $cYear, $cMonth, $cDay, $cHour, $cMin, $cSec);
if ($cgi->param('insert')) {

#  my $cd = Locale::Recode->new (from => 'WINDOWS-1251', to => 'KOI8-R');
#  $cd->recode($name);
#  $cd->recode($place);
  my $galleryDir = '/www/km.spb.ru/gallery/';

  if ($uploadFile) {
    if (-e $galleryDir . $uploadFile) {
      unshift(@errMsg, "∆¡ Ã ${galleryDir}${uploadFile} ’÷≈ ”’›≈”‘◊’≈‘");
      $content = err2Xml(@errMsg);
      $content .= "  <record regionid='$regionId' filename='$fileName' previewname='$previewName' name='$name' place='$place' " .
                    "day='$cDay' month='$cMonth' year='$cYear' hour='$cHour' min='$cMin' sec='$cSec' " .
                    "xcoord='$xCoord' ycoord='$yCoord' description='$description'><lense id='$lenseId'/></record>\n";
      $mode = 'add';
    }
    else {
      my $savedFile = $uploadFile;
      if ($uploadFile !~ /^\s+$/) {
        $savedFile =~ tr/ &+·‚˜Á‰Â≥ˆ˙ÈÍÎÏÌÓÔÚÛÙıÊË„˛˚˝ˇ˘¯¸‡Ò¡¬◊«ƒ≈£÷⁄… ÀÃÕŒœ–“”‘’∆»√ﬁ€›ﬂŸÿ‹¿—/___ABVGDEOJZIJKLMNOPRSTUFHCCSSYYYEYAabvgdeojzijklmnoprstufhccssyyyeya/;
      }
#      saveUploadedFile($uploadFile, $savedFile, $uploadPreview);
      my $buffer;
      open (OUTFILE,">$galleryDir" . $savedFile);
      while ($bytesread=read($uploadFile,$buffer,1024)) {
         print OUTFILE $buffer;
      }
      close(OUTFILE);
      $exifTool = new Image::ExifTool;

      my $info =  $exifTool->ImageInfo($galleryDir . $savedFile);
      my $width = $exifTool->GetValue('ImageWidth');
      my $height = $exifTool->GetValue('ImageHeight');
      if ($width > 1200 || $heigth > 1200) {
      }
      if ($uploadPreview) {
        open (OUTFILE,">$galleryDir" . $uploadPreview);
        while ($bytesread=read($uploadPreview,$buffer,1024)) {
          print OUTFILE $buffer;
        }
        close(OUTFILE);
      }
      else {
        my ($previewX, $previewY);
        if ($width >= $height) {
          $previewX = 300;
          $previewY = $previewX * ($height/$width);
        }
        else {
          $previewY = 270;
          $previewX = $previewY * ($width/$height); 
        }
        $image = Image::Resize->new($galleryDir . $savedFile);
        #my $gd = GD::Image->newFromJpeg($galleryDir . $uploadFile);
        my $gd = $image->resize($previewX, $previewY);
        $savedFile =~ /(^.+)\.(jpg|JPG)$/;

        $uploadPreview = $1 . '.s.jpg';
        open(FH, ">$galleryDir" . $uploadPreview);
        print FH $gd->jpeg();
        close(FH);
      }   

    $strSQL = "INSERT INTO G_PHOTO " .
                " (FILENAME, PREVIEWNAME, CAMERAID, LENSEID, AUTHORID, REGIONID, ISCOLLECTION, NAME, PLACE, XCOORD, YCOORD, " .
                 "CREATION, CREATIONSTR, PUBLICATION, DESCRIPTION) " .
                " VALUES ('$savedFile', '$uploadPreview', $cameraId, $lenseId, $authorId, $regionId, '$isCollection', '$name', '$place', '$xCoord', '$yCoord', " .
                         "'$creation', '$creationStr', CURRENT_TIMESTAMP(), '$description')";
    dbExecute($dbh, $strSQL);
    

    }

  }
  else {
    @errMsg = validatePhoto($fileName, $previewName, $description, $creation, 
                            $cDay, $cMonth, $cYear);
    if (@errMsg) {
      $content = err2Xml(@errMsg);
      $content .= "  <record regionid='$regionId' filename='$fileName' previewname='$previewName' name='$name' place='$place' " .
                    "day='$cDay' month='$cMonth' year='$cYear' hour='$cHour' min='$cMin' sec='$cSec' " .
                    "xcoord='$xCoord' ycoord='$yCoord' description='$description'>\n";
      $content .=   "      <camera id='$cameraId' name='$cameraName'/>\n" .
                    "      <lense id='$lenseId' name='$lName' focuswide='$lFocusWide' focustele='$lFocusTele' aperturewide='$lApertureWide' aperturetele='$lApertureTele'/>\n" ;
      $content .=" </record>\n";

      $mode = 'add';
    }
    else {
      $strSQL = "INSERT INTO G_PHOTO " .
                " (FILENAME, PREVIEWNAME, AUTHORID, REGIONID, CAMERAID, LENSEID, ISCOLLECTION, NAME, PLACE, " .
                  "XCOORD, YCOORD, CREATION, CREATIONSTR, PUBLICATION, DESCRIPTION) " .
                " VALUES ('$fileName', '$previewName', $authorId, $regionId, $cameraId, $lenseId, '$isCollection', '$name', '$place', " .
                  "'$xCoord', '$yCoord', '$creation', '$creationStr', CURRENT_TIMESTAMP(), '$description')";
      dbExecute($dbh, $strSQL);
    }
  }
#  if ($albumId) {
#    my $photoId = lastInsertId($dbh);
#    $strSQL = "INSERT INTO G_ALBUM_PHOTO (PHOTOID, ALBUMID) VALUES($photoId, $albumId)";
#    dbExecute($dbh, $strSQL);
#  }
  if (@albumIds) {
    my $photoId = lastInsertId($dbh);
    for (my $i = 0; $i <= $#albumIds; ++$i) {
      $strSQL = "INSERT INTO G_ALBUM_PHOTO (PHOTOID, ALBUMID) VALUES($photoId, $albumIds[$i])";
      dbExecute($dbh, $strSQL);
    }
  }
}

elsif ($cgi->param('update')) {
  @errMsg = validatePhoto($fileName, $previewName, $description, $creation, $cDay, $cMonth, $cYear);
  if (@errMsg) {
     $mode = 'edit';
     $content = err2Xml(@errMsg);
  }
  else {
    my $creation = sprintf("%04u%02u%02u%02u%02u%02u", $cYear, $cMonth, $cDay, $cHour, $cMin, $cSec);
    dbExecute($dbh, "UPDATE G_PHOTO SET PREVIEWNAME='$previewName', FILENAME='$fileName', " .
                                       "ISCOLLECTION='$isCollection', NAME='$name', " . 
                                       "PLACE='$place', EDITPHOTO=CURRENT_TIMESTAMP, DESCRIPTION='$description', " .
                                       "CREATION='$creation', " .
                                       "CREATIONSTR='$creationStr', " .
                                       "XCOORD='$xCoord', YCOORD='$yCoord', " . 
                                       "REGIONID=$regionId, AUTHORID=$authorId, CAMERAID=$cameraId, LENSEID=$lenseId WHERE ID=$id");
  }
}

elsif ($cgi->param('updatealbums')) {
#  @albumIds = $cgi->param('albumids');
  dbExecute($dbh, "DELETE FROM G_ALBUM_PHOTO WHERE PHOTOID=$id");
  for (my $i = 0; $i <= $#albumIds; ++$i) {
    dbExecute($dbh, "INSERT INTO G_ALBUM_PHOTO (ALBUMID, PHOTOID) VALUES(" . $albumIds[$i] . ", $id)");
  }
  print "Location: /cgi-bin/gallery/photo.pl?id=$id\n\n";
} 

elsif ($cgi->param('rm')) {
  my $delId = $cgi->param('delete');
  if (isPhotoInAlbums($dbh, $delId)) {
     unshift @errMsg, "∆œ‘œ«“¡∆…— –“…”’‘”‘◊’≈‘ ◊ ¡Ãÿ¬œÕ¡»";  
  }
  if (isPhotoInStations($dbh, $delId)) {
     unshift @errMsg, "∆œ‘œ«“¡∆…— –“…À“≈–Ã≈Œ¡ À ”‘¡Œ√…—Õ";  
  }
  if (@errMsg) {
     $content = err2Xml(@errMsg);
     $mode = 'list';
  }
  else {
     rmPhoto($dbh, $delId);
     $mode = 'list';
  }
}

elsif ($cgi->param('rmphoto')) {
  my $delPhotoId = $cgi->param('delete');
  if ($delPhotoId) {
    rmPhotoStation($dbh, $delPhotoId);
  }
  $mode = 'photos';
}

elsif ($cgi->param('add')) {
  $content = "   <record regionid=''/>\n";
  $mode = 'add';
}

elsif ($cgi->param('showpic')) {
  $mode = 'showpic';
}

elsif ($cgi->param('edit')) {
  $mode = 'edit';
}

elsif ($cgi->param('albums')) {
  $mode = 'albums';
}

else {
  $mode = 'list';
}

if ($mode eq 'add') {
  $content .= "   <search albumid='$searchAlbumId'/>\n";
  $content .= listAuthors($dbh);
  $content .= listRegions($dbh);
  $content .= listCameras($dbh);
  $content .= listLenses($dbh);
  $content .= listColumns($dbh, "albums", "G_ALBUM");
open(LOG, ">>/archive/home/km/tmp/foo3.log");
print LOG "*****Content='$content'\n";
}

elsif ($mode eq 'showpic' || $mode eq 'edit' || $mode eq 'albums'){
  if ($mode eq 'edit') {
    $content .= listAuthors($dbh);
    $content .= listRegions($dbh);
    $content .= listCameras($dbh);
    $content .= listLenses($dbh);
    $content .= listAlbumsPhoto($dbh, $id);
open(LOG, ">>/archive/home/km/tmp/foo3.log");
print LOG "*****Content='$content'\n";
  }
  elsif ($mode eq 'albums') {
    $content .= listAlbumsPhoto($dbh, $id);
  }
  elsif ($mode eq 'showpic') {
#    $content .= exifInfo($webRoot . '/' . $pathGallery . $fileName);
#    print $webRoot . '/' . $pathGallery . '/' . $fileName;
  } 
  if ($id) {
    $content .= getPhoto($dbh, $id, $mode);
  }
  else {
    print "Location: /cgi-bin/gallery/photo.pl&amp;searchalbumid=$searchAlbumId\n\n";
    exit(0);
  }
 print LOG "content='$content'\n";
}

elsif ($mode eq 'list') {
  if ($code ne 'admin') {
    $searchAuthorId = $userId;
  }
  $content .= listPhotos($dbh, $searchRegionId, $searchAuthorId, $searchAlbumId, $searchCameraId, $searchLenseId, $searchName, $searchPlace, $searchFileName, $from);
  $content .= listAuthors($dbh);
  $content .= listRegions($dbh);
  $content .= listCameras($dbh);
  $content .= listLenses($dbh);
  $content .= listColumns($dbh, "albums", "G_ALBUM");
}
close(LOG);

$dbh->disconnect; 
if ($content) {
#  printDocument("<photo path='$pathGallery'>\n$content\n</photo>", "photo.admin.${mode}.xsl", $parseXML); 
  $content = "  <operator id='$userId' name='$userName' surname='$userSurname' fathername='$userFathername' "
           . "preferredregionid='$preferredRegionId' code='$code'/>\n" . $content;
  printDocument("<photo path='$pathGallery'>\n$content\n</photo>", "photo.${code}.${mode}.xsl", $parseXML); 
}
else {
  print "Location: /cgi-bin/gallery/photo.pl?id=$id&amp;searchalbumid=$albumId\n\n";
}
