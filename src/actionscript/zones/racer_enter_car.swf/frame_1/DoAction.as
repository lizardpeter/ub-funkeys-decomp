function playIt()
{
   _global.setTimeout(this.car1_sfx, "playSound", 100, 10000);
   _global.setTimeout(this.car2_sfx, "playSound", 500, 10000);
   _global.setTimeout(this.car3_sfx, "playSound", 1000, 10000);
   _global.setTimeout(this.car4_sfx, "playSound", 1500, 10000);
   this.zone_mc.bitty_mc.setGuided(true);
   this.play();
}
stop();
this.zone_mc = this._parent._parent;
var car1_sfx = this.attachMovie("soundfx_mc", "car1_sfx", this.getNextHighestDepth());
var car2_sfx = this.attachMovie("soundfx_mc", "car2_sfx", this.getNextHighestDepth());
var car3_sfx = this.attachMovie("soundfx_mc", "car3_sfx", this.getNextHighestDepth());
var car4_sfx = this.attachMovie("soundfx_mc", "car4_sfx", this.getNextHighestDepth());
this.car1_sfx.init("close_car1");
this.car2_sfx.init("close_car2");
this.car3_sfx.init("close_car1");
this.car4_sfx.init("close_car2");
this.zone_mc.addSFXSound(this.car1_sfx);
this.zone_mc.addSFXSound(this.car2_sfx);
this.zone_mc.addSFXSound(this.car3_sfx);
this.zone_mc.addSFXSound(this.car4_sfx);
_global.setTimeout(this, "playIt", 10000);
