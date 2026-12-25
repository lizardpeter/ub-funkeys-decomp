function playIt()
{
   this.fountain_2_sfx.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.fountain_2_sfx.stopSound();
   this.gotoAndStop(1);
}
stop();
var fountain_2_sfx = this.attachMovie("soundfx_mc", "fountain_2_sfx", this.getNextHighestDepth());
this.fountain_2_sfx.init("env_fountain", false);
this._parent._parent.addSFXSound(this.fountain_2_sfx);
