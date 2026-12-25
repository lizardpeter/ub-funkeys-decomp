function playIt()
{
   this.fount_sfx.playSound(10000);
   mcFontain.gotoAndPlay("ani");
}
function stopIt()
{
   this.fount_sfx.stopSound();
   mcFontain.gotoAndStop(1);
}
stop();
var fount_sfx = this.attachMovie("soundfx_mc", "fount_sfx", this.getNextHighestDepth());
this.fount_sfx.init("env_fountain", false);
this._parent._parent.addSFXSound(this.fount_sfx);
