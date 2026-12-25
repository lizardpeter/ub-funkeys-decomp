function playIt()
{
   this.bubble_mc.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.bubble_mc.stopSound();
   this.gotoAndStop(1);
}
stop();
var bubble_mc = this.attachMovie("soundfx_mc", "bubble_mc", this.getNextHighestDepth());
this.bubble_mc.init("bubble");
this._parent._parent.addSFXSound(this.bubble_mc);
