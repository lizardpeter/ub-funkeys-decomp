function getData(Void)
{
   return xmlData;
}
function setData(__data)
{
   xmlData = __data;
}
function getGrid(Void)
{
   return this.gameroom_mc.grid_mc;
}
function onContainerLoad(Void)
{
   this.gameroom_mc.onContainerLoad();
}
function setActive(__flag)
{
   this.gameroom_mc.setActive(__flag);
}
function updateBittyByte(__bb)
{
   this.gameroom_mc.bitty_mc.setData(__bb);
}
function onMapLoad()
{
   this._parent.onMapLoad();
}
function setMusicVolume(__n)
{
   this.gameroom_mc.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
   this.gameroom_mc.setSoundFXVolume(__n);
}
stop();
XML.prototype.ignoreWhite = true;
var _fmt = this.load_txt.getTextFormat();
_fmt.font = "DefFont_b";
this.load_txt.setTextFormat(_fmt);
this.load_txt.setNewTextFormat(_fmt);
this.load_txt.embedFonts = true;
this._parent.showLoadMessage(this.load_txt, "welcome", ["gr_" + this._parent.sId]);
var xmlData = new XML();
var xmlAccess = new XML();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= this.getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
