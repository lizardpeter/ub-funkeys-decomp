function playIt()
{
   this.fountain_sfx.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.fountain_sfx.stopSound();
   this.gotoAndStop(1);
}
function setSFXVolume(__n)
{
   this.fountain_sfx.setVolume(__n);
}
stop();
var fountain_sfx = this.attachMovie("soundfx_mc", "fountain_sfx", this.getNextHighestDepth());
this.fountain_sfx.init("env_fountain", false);
this._parent._parent.addSFXSound(this.fountain_sfx);
CLogger.trace("FishFountain - first frame");
