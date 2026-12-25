function setFish(theNum)
{
   fishCnt = theNum;
}
function getFish()
{
   return fishCnt;
}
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
var bittyDirection = "right";
var fishCnt = random(3) + 5;
var zone_mc = this._parent._parent;
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_beach");
zone_mc.addSFXSound(beach_sfx);
