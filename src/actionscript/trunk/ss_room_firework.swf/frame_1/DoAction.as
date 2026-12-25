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
if(this.soundfx_mc == null)
{
   var sound_sfx = this.attachMovie("soundfx_mc", "sound1", this.getNextHighestDepth());
   this.sound_sfx.init("cannon", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound2", this.getNextHighestDepth());
   this.sound_sfx.init("crates", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound3", this.getNextHighestDepth());
   this.sound_sfx.init("firework_pot", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound4", this.getNextHighestDepth());
   this.sound_sfx.init("firework_pot_2", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound5", this.getNextHighestDepth());
   this.sound_sfx.init("heartshaped_fireworks", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound6", this.getNextHighestDepth());
   this.sound_sfx.init("sparkler_tubes", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound7", this.getNextHighestDepth());
   this.sound_sfx.init("sparklers", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound8", this.getNextHighestDepth());
   this.sound_sfx.init("watermelon", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound9", this.getNextHighestDepth());
   this.sound_sfx.init("singlefirework_1", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound10", this.getNextHighestDepth());
   this.sound_sfx.init("singlefirework_2", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound11", this.getNextHighestDepth());
   this.sound_sfx.init("singlefirework_3", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
   var sound_sfx = this.attachMovie("soundfx_mc", "sound12", this.getNextHighestDepth());
   this.sound_sfx.init("widefireworks", false);
   this._parent._parent.addSFXSound(this.sound_sfx);
}
