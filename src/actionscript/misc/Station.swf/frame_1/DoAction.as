function getData(Void)
{
   return xmlData;
}
function setData(__data)
{
   xmlData = __data;
}
function setActive(__flag)
{
   this.station_mc.setActive(__flag);
}
function getGrid(Void)
{
   return this.station_mc.grid_mc;
}
function updateBittyByte(__bb)
{
   this.station_mc.bitty_mc.setData(__bb);
}
function onMapLoad()
{
   this._parent.onMapLoad();
}
function setMusicVolume(__n)
{
   this.station_mc.music_mc.setVolume(__n);
   if(__n == 0)
   {
      this.station_mc.env_sfx.playSound(1000);
   }
   else
   {
      this.station_mc.env_sfx.stopSound();
   }
}
function setSoundFXVolume(__n)
{
   if(__n == 0)
   {
      this.station_mc.env_sfx.stopSound();
   }
   else if(_root.User.getMusicVolume() == 0)
   {
      this.station_mc.env_sfx.playSound(1000);
   }
   this.station_mc.setSoundFXVolume(__n);
}
stop();
XML.prototype.ignoreWhite = true;
var _fmt = this.load_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.load_txt.setTextFormat(_fmt);
this.load_txt.setNewTextFormat(_fmt);
this.load_txt.embedFonts = true;
this._parent.showLoadMessage(load_txt, "welcome", ["station"]);
var xmlData = new XML();
var xmlAccess = new XML();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
