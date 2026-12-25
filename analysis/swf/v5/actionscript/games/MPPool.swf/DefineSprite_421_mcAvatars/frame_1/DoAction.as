function selectedAvatar(AvId)
{
   trace("selectedAvatar=" + AvId);
   _root.oPlayer.setLogo(AvId);
   NameAv = AvId.substring(4,AvId.lastIndexOf("."));
   _root.SaveChangeAvatar(NameAv);
   this.removeMovieClip();
}
function initPane(arrAvatars)
{
   mcLogoList = spAvatars.content;
   with(mcLogoList)
   {
      var numY = -40;
      var numX = 2;
      var numCnt = 0;
      trace(arrAvatars.length);
      var i = 0;
      while(i < arrAvatars.length)
      {
         var objLogo = attachMovie("mcSeat","logo" + i,i);
         objLogo.name = arrAvatars[i].name;
         objLogo.mcLogo.loadMovie(arrAvatars[i].location);
         objLogo.id = arrAvatars[i].fileid;
         if(numCnt % 4 == 0)
         {
            numX = 10 + objLogo._width / 2;
            numY += objLogo._height + 4;
         }
         else
         {
            numX += objLogo._width + 4;
         }
         objLogo._x = numX;
         objLogo._y = numY;
         arrLogos.push(objLogo);
         numCnt++;
         if(avatarId == objLogo.id)
         {
            objLogo.gotoAndStop("select");
            objSelected = objLogo;
         }
         i++;
      }
   }
   spAvatars.vScrollPolicy = "auto";
   spAvatars.border_mc._alpha = 0;
}
function selectAvatar(pAvatar)
{
   if(avatarId != pAvatar.id)
   {
      objSelected.gotoAndStop("unselect");
      pAvatar.gotoAndStop("select");
      objSelected = pAvatar;
      avatarId = pAvatar.id;
   }
}
winBack.useHandCursor = false;
var avatarID = null;
var icons_array = _global.g_User.logo_array;
initPane(icons_array);
btnCancel.onPress = function()
{
   this._parent.removeMovieClip();
};
