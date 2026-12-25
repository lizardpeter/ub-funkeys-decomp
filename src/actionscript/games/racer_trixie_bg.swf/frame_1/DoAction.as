function stopIt()
{
   this.cooler_sfx.stopSound();
   mcTrixie.gotoAndStop(2);
}
function playIt()
{
   this.cooler_sfx.playSound(10000);
   mcTrixie.gotoAndStop(1);
}
var cooler_sfx = this.attachMovie("soundfx_mc", "cooler_sfx", this.getNextHighestDepth());
this.cooler_sfx.init("cooler", false);
this._parent._parent.addSFXSound(this.cooler_sfx);
stopIt();
