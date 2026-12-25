function initIt(Void)
{
   CLogger.trace("initIt = " + this.oParams);
   if(this.oParams == null)
   {
      return;
   }
   this.attachMovie("loading_mc", "loading_mc", 200);
   var _loc2_ = loading_mc.load_txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   loading_mc.load_txt.setTextFormat(_loc2_);
   loading_mc.load_txt.setNewTextFormat(_loc2_);
   loading_mc.load_txt.embedFonts = true;
   false;
   loading_mc.load_txt.text = root.MsgMng.getMsgById("welcome", [root.MsgMng.getMsgById("ss_room_" + oParams.id)]);
   this.container = this.attachMovie("ssRoom_mc", "container", 100);
   this.container.setData(this.oParams);
}
function initialized() /*: 5 */
{
   door_btn.enabled = true;
   door_btn.onRelease = function() /*: 5 */
   {
      var _loc2_ = {x: this._x, y: this._y};
      localToGlobal(_loc2_);
      this._parent.container.clickOnDoor(_loc2_);
   };
   _btn.onRelease = function()
   {
      this._parent.container.onMouseRelease(this._xmouse, this._ymouse);
   };
   loading_mc._visible = false;
   loading_mc.removeMovieClip();
   this._parent.ready();
   container.onShowScreen();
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
this.door_btn.enabled = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.initIt();
      delete this.onEnterFrame;
   }
};
