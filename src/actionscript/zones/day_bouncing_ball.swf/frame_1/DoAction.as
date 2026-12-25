function playIt()
{
   mc_anim.gotoAndStop(1);
}
function stopIt()
{
   mc_anim.gotoAndStop(2);
}
var sound_sfx = this.attachMovie("soundfx_mc", "bouncing_ball_sfx", this.getNextHighestDepth());
this.sound_sfx.init("bouncing_ball");
this._parent._parent.addSFXSound(this.sound_sfx);
stopIt();
