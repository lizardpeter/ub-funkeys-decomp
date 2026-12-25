function playIt()
{
   this.wateranime_2.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.wateranime_2.stopSound();
   this.gotoAndStop(1);
}
stop();
var wateranime_2 = this.attachMovie("soundfx_mc", "wateranime_2", this.getNextHighestDepth());
this.wateranime_2.init("running_water");
this._parent._parent.addSFXSound(this.wateranime_2);
