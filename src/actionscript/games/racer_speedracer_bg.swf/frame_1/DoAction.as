function stopIt()
{
   this.engine_mech_sfx.stopSound();
}
function playIt()
{
   this.engine_mech_sfx.playSound(10000);
}
var engine_mech_sfx = this.attachMovie("soundfx_mc", "engine_mech_sfx", this.getNextHighestDepth());
this.engine_mech_sfx.init("engine_mech", false);
this._parent._parent.addSFXSound(this.engine_mech_sfx);
stopIt();
