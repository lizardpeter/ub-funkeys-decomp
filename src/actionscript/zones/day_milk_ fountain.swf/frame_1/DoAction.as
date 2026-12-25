function playIt()
{
   this.fount_sfx.playSound(10000);
   this.mc_anim.gotoAndStop(1);
}
function stopIt()
{
   this.fount_sfx.stopSound();
   this.mc_anim.gotoAndStop(2);
}
var fount_sfx = this.attachMovie("soundfx_mc", "fount_sfx", this.getNextHighestDepth());
this.fount_sfx.init("env_fountain");
this._parent._parent.addSFXSound(this.fount_sfx);
stopIt();
