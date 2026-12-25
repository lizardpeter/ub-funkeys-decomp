function setActive(__flag)
{
   container.setActive(__flag);
}
function setMusicVolume(__n)
{
   this.container.music_mc.setVolume(__n);
}
function setSoundFXVolume(__n)
{
   this.container.setSoundFXVolume(__n);
}
stop();
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() >= this.getBytesTotal())
   {
      this._parent.loaded();
      this.gotoAndStop("init");
      delete this.onEnterFrame;
   }
};
