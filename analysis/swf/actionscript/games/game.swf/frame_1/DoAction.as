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
   return null;
}
function setMusicVolume(__n)
{
   this.game_mc.music_mc.setVolume(__n);
}
stop();
XML.prototype.ignoreWhite = true;
var xmlData = new XML();
var startLoading = getTimer();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
