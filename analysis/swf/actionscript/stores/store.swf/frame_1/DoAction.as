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
   this.store_mc.setActive(__flag);
}
function updateBittyByte(__bb)
{
   this.store_mc.updateBittyByte(__bb);
}
function getGrid(Void)
{
   return null;
}
function setMusicVolume(__n)
{
   this.store_mc.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
}
stop();
XML.prototype.ignoreWhite = true;
this._parent.showLoadMessage(load_txt,"welcome",["mart_" + this._parent.sId]);
var xmlData = new XML();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
