function playIt()
{
   if(!zone_mc.blnJungleSound)
   {
      beach_sfx.playSound(10000);
   }
}
function stopIt()
{
   beach_sfx.stopSound();
   zone_mc.blnJungleSound = false;
}
var zone_mc = this._parent._parent;
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_jungle");
zone_mc.addSFXSound(beach_sfx);
