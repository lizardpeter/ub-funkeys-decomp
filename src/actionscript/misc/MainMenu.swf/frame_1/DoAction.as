function init(Void)
{
   delete this.onEnterFrame;
   container = mainMenu_mc;
}
function setActive(__flag)
{
   container.setActive(__flag);
}
function setMusicVolume(__n)
{
   container.setMusicVolume(__n);
}
function initialized()
{
   this._parent.ready();
   container.onShowScreen();
}
var root = <MovieClip>(CStaticStorage.getData("APP_ROOT", ""));
var oParams;
var container;
this._btn.useHandCursor = false;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == getBytesTotal())
   {
      this._parent.loaded();
      this.init();
   }
};
