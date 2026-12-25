function playIt()
{
   this.dock_sfx.playSound(10000);
}
function stopIt()
{
   this.dock_sfx.stopSound();
}
stop();
var dock_sfx = this.attachMovie("soundfx_mc", "dock_sfx", this.getNextHighestDepth());
this.dock_sfx.init("dock_environment", false);
this._parent._parent.addSFXSound(this.dock_sfx);
