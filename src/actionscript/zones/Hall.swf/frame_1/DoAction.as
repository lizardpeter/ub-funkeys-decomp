function initScreen(Void)
{
   delete this.onEnterFrame;
   this.attachMovie("loading_mc", "loading_mc", 200);
   var _loc2_ = loading_mc.load_txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   loading_mc.load_txt.setTextFormat(_loc2_);
   loading_mc.load_txt.setNewTextFormat(_loc2_);
   loading_mc.load_txt.embedFonts = true;
   loading_mc.load_txt.text = root.MsgMng.getMsgById("welcome", [root.MsgMng.getMsgById("hall_" + oParams.id)]);
   this.attachMovie("zone_mc", "zone_mc", 100);
   container = zone_mc;
   oParams.oData = root.DataMng.getZoneData(oParams.id);
   container.oParams = oParams;
   container.sId = oParams.id;
   container.sZone = oParams.zoneid;
   if(oParams.oData._xFullData == null)
   {
      root.Comm.loadData("system", oParams.id);
   }
   this.onEnterFrame = function()
   {
      if(this.oParams.oData._xFullData != null)
      {
         this.container.setData(this.oParams.oData._xFullData);
         delete this.onEnterFrame;
      }
   };
}
function initialized()
{
   loading_mc._visible = false;
   loading_mc.removeMovieClip();
   this._parent.ready();
   container.onShowScreen();
   _btn.onRelease = function()
   {
      this._parent.container.onMouseRelease(this._xmouse, this._ymouse);
   };
}
function getGrid(Void)
{
   return container.grid_mc;
}
function getGrid(Void)
{
   return container.grid_mc;
}
function setActive(__flag)
{
   container.setActive(__flag);
}
function updateBittyByte(__bb)
{
   container.updateBittyByte(__bb);
}
function setMusicVolume(__n)
{
   container.music_mc.setVolume(__n);
   if(__n == 0)
   {
      container.env_sfx.playSound(1000);
   }
   else
   {
      container.env_sfx.stopSound();
   }
}
function setSoundFXVolume(__n)
{
   if(__n == 0)
   {
      container.env_sfx.stopSound();
   }
   else if(root.User.getMusicVolume() == 0)
   {
      container.env_sfx.playSound(1000);
   }
   container.setSoundFXVolume(__n);
}
var root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var oParams;
var container;
this._btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.initScreen();
   }
};
