function playIt()
{
   this.toy_sfx.playSound(10000);
   this.gotoAndPlay("ani");
}
function stopIt()
{
   this.toy_sfx.stopSound();
   this.gotoAndStop(1);
}
stop();
var toy_sfx = this.attachMovie("soundfx_mc","toy_sfx",this.getNextHighestDepth());
this.toy_sfx.init("env_fountain");
this._parent._parent.addSFXSound(this.toy_sfx);
