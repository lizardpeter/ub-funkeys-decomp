function playIt()
{
   this.wateranime_1.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.wateranime_1.stopSound();
   this.gotoAndStop(1);
}
stop();
var wateranime_1 = this.attachMovie("soundfx_mc", "wateranime_1", this.getNextHighestDepth());
this.wateranime_1.init("running_water");
this._parent._parent.addSFXSound(this.wateranime_1);
