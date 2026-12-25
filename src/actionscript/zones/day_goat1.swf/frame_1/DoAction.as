function playIt()
{
   this.mc_anim.gotoAndStop(1);
}
function stopIt()
{
   this.mc_anim.gotoAndStop(2);
}
var sound_sfx = this.attachMovie("soundfx_mc", "happy_little_mountain_goat_sfx", this.getNextHighestDepth());
this.sound_sfx.init("happy_little_mountain_goat");
this._parent._parent.addSFXSound(this.sound_sfx);
stopIt();
