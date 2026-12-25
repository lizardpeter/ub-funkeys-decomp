function playIt()
{
   this.waterfall_mc.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.waterfall_mc.stopSound();
   this.gotoAndStop(1);
}
stop();
var waterfall_mc = this.attachMovie("soundfx_mc", "waterfall_mc", this.getNextHighestDepth());
this.waterfall_mc.init("waterfall", false);
this._parent._parent.addSFXSound(this.waterfall_mc);
