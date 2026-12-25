function playIt()
{
   if(!zone_mc.blnBeachSound)
   {
      beach_sfx.playSound(10000);
   }
   mcSmoke.play();
}
function stopIt()
{
   beach_sfx.stopSound();
   zone_mc.blnBeachSound = false;
   mcSmoke.stop();
}
stop();
var zone_mc = this._parent._parent;
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_ski");
zone_mc.addSFXSound(beach_sfx);
this.door_btn._visible = true;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent, _loc2_);
};
mcSmoke.stop();
