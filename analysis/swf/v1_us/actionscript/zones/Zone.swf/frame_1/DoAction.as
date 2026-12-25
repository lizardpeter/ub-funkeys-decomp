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
   return this.zone_mc.grid_mc;
}
function setActive(__flag)
{
   this.zone_mc.setActive(__flag);
}
function updateBittyByte(__bb)
{
   this.zone_mc.bitty_mc.setData(__bb);
}
function onMapLoad()
{
   this._parent.onMapLoad();
}
function setMusicVolume(__n)
{
   this.zone_mc.music_mc.setVolume(__n);
   if(__n == 0)
   {
      this.zone_mc.env_sfx.playSound(1000);
   }
   else
   {
      this.zone_mc.env_sfx.stopSound();
   }
}
function setSoundFXVolume(__n)
{
   if(__n == 0)
   {
      this.zone_mc.env_sfx.stopSound();
   }
   else if(_root.User.getMusicVolume() == 0)
   {
      this.zone_mc.env_sfx.playSound(1000);
   }
   this.zone_mc.setSoundFXVolume(__n);
}
stop();
var xmlData = new XML();
