function playIt()
{
   this.bubble_mc_2.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.bubble_mc_2.stopSound();
   this.gotoAndStop(1);
}
stop();
var bubble_mc_2 = this.attachMovie("soundfx_mc", "bubble_mc_2", this.getNextHighestDepth());
this.bubble_mc_2.init("bubble");
this._parent._parent.addSFXSound(this.bubble_mc_2);
