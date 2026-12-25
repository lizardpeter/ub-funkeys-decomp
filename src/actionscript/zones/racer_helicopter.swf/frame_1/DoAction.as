function stopIt()
{
   this.helicopter_sfx.stopSound();
   mcHelicopter.gotoAndStop(2);
}
function playIt()
{
   if(this.mcHelicopter)
   {
      this.helicopter_sfx.playSound(10000);
   }
   mcHelicopter.gotoAndStop(1);
}
function showFly()
{
   mcHelicopter.gotoAndStop(3);
}
stop();
var helicopter_sfx = this.attachMovie("soundfx_mc", "helicopter_sfx", this.getNextHighestDepth());
this.helicopter_sfx.init("helicopter", false);
this._parent._parent.addSFXSound(this.helicopter_sfx);
stopIt();
