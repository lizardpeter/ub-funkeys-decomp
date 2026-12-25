function stopIt()
{
   this.Zen_Gong_sfx.stopSound();
}
function playIt()
{
   this.Zen_Gong_sfx.playSound(10000);
}
var Zen_Gong_sfx = this.attachMovie("soundfx_mc", "Zen_Gong_sfx", this.getNextHighestDepth());
this.Zen_Gong_sfx.init("Zen_Gong", false);
this._parent._parent.addSFXSound(this.Zen_Gong_sfx);
stopIt();
