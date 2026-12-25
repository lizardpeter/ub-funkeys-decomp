function getData(Void)
{
   return container.xmlData;
}
function setData(__data)
{
   container.xmlData = __data;
}
function getGrid(Void)
{
   return container.grid_mc;
}
function onContainerLoad(Void)
{
   container.onContainerLoad();
}
function setActive(__flag)
{
   container.setActive(__flag);
}
function updateBittyByte(__bb)
{
   container.bitty_mc.setData(__bb);
}
function onMapLoad()
{
   this._parent.onMapLoad();
}
function setMusicVolume(__n)
{
   container.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
   container.setSoundFXVolume(__n);
}
function initIt(Void)
{
   door_btn.enabled = false;
   this.attachMovie("loading_mc", "loading_mc", 200);
   var _loc2_ = loading_mc.load_txt.getTextFormat();
   _loc2_.font = "DefFont_b";
   loading_mc.load_txt.setTextFormat(_loc2_);
   loading_mc.load_txt.setNewTextFormat(_loc2_);
   loading_mc.load_txt.embedFonts = true;
   loading_mc.load_txt.text = root.MsgMng.getMsgById("welcome", [root.MsgMng.getMsgById("chat_" + oParams.id)]);
   container = chat_mc;
   container.oParams = oParams;
   oParams.oData = root.DataMng.getChatRoomData(oParams.id);
   container.setData(oParams.oData.xmlData);
}
function initialized(Void) /*: 5 0 */
{
   loading_mc._visible = false;
   loading_mc.removeMovieClip();
   this._parent.ready();
   container.onShowScreen();
   door_btn.onRelease = function() /*: 5 */
   {
      var _loc2_ = {x: this._x, y: this._y};
      localToGlobal(_loc2_);
      this._parent.container.clickOnDoor(_loc2_);
   };
   door_btn.enabled = true;
   _btn.onRelease = function()
   {
      this._parent.container.onMouseRelease(this._xmouse, this._ymouse);
   };
}
function updateBittyByte(__bb)
{
   container.bitty_mc.setData(__bb);
   container.onUpdateAvatar();
}
function updateDirtLevel(__newLevel)
{
   container.bitty_mc.updateDirtLevel(__newLevel);
   container.onUpdateAvatar();
}
function setFamiliar(__fam)
{
   container.setFamiliar(__fam);
   container.onUpdateAvatar();
}
function setMood(__mood)
{
   container.setMood(__mood);
   container.onUpdateAvatar();
}
utils.storages.CStaticStorage.setData("playing_chat", true);
var root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var oParams;
var container;
_btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.initIt();
      delete this.onEnterFrame;
   }
};
