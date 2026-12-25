function playIt()
{
   if(!zone_mc.blnBeachSound)
   {
      beach_sfx.playSound(10000);
   }
}
function stopIt()
{
   beach_sfx.stopSound();
   zone_mc.blnBeachSound = false;
}
var zone_mc = this._parent._parent;
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_beach");
zone_mc.addSFXSound(beach_sfx);
