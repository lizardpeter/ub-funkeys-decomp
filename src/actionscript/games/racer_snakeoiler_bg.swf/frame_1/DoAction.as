function stopIt()
{
   clearTimeout(sndInt);
   mcAnimation.gotoAndStop(2);
}
function playIt()
{
   this.hiss_1_sfx.playSound();
   mcAnimation.gotoAndStop(1);
   clearTimeout(sndInt);
   sndInt = setTimeout(this, "startSnd", 3000);
}
function startSnd()
{
   var _loc2_ = Math.floor(Math.random() * 5) + 1;
   if(_loc2_ == 1)
   {
      this.hiss_1_sfx.playSound();
   }
   else if(_loc2_ == 2)
   {
      this.hiss_2_sfx.playSound();
   }
   else if(_loc2_ == 3)
   {
      this.hiss_3_sfx.playSound();
   }
   else if(_loc2_ == 4)
   {
      this.slither_1_sfx.playSound();
   }
   else if(_loc2_ == 5)
   {
      this.slither_2_sfx.playSound();
   }
   else if(_loc2_ == 6)
   {
      this.slither_3_sfx.playSound();
   }
   sndInt = setTimeout(this, "startSnd", 3000);
}
var hiss_1_sfx = this.attachMovie("soundfx_mc", "hiss_1_sfx", this.getNextHighestDepth());
var hiss_2_sfx = this.attachMovie("soundfx_mc", "hiss_2_sfx", this.getNextHighestDepth());
var hiss_3_sfx = this.attachMovie("soundfx_mc", "hiss_3_sfx", this.getNextHighestDepth());
var slither_1_sfx = this.attachMovie("soundfx_mc", "slither_1_sfx", this.getNextHighestDepth());
var slither_2_sfx = this.attachMovie("soundfx_mc", "slither_2_sfx", this.getNextHighestDepth());
var slither_3_sfx = this.attachMovie("soundfx_mc", "slither_3_sfx", this.getNextHighestDepth());
this.hiss_1_sfx.init("hiss_1", false);
this._parent._parent.addSFXSound(this.hiss_1_sfx);
this.hiss_2_sfx.init("hiss_2", false);
this._parent._parent.addSFXSound(this.hiss_2_sfx);
this.hiss_3_sfx.init("hiss_3", false);
this._parent._parent.addSFXSound(this.hiss_3_sfx);
this.slither_1_sfx.init("slither_1", false);
this._parent._parent.addSFXSound(this.slither_1_sfx);
this.slither_2_sfx.init("slither_2", false);
this._parent._parent.addSFXSound(this.slither_2_sfx);
this.slither_3_sfx.init("slither_3", false);
this._parent._parent.addSFXSound(this.slither_3_sfx);
stopIt();
