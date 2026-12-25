function playIt()
{
   CLogger.trace("Dancing::playIt");
   this.disco_sfx.playSound(10000);
   this.disco_mc.gotoAndPlay("ani");
}
function stopIt()
{
   CLogger.trace("Dancing::stopIt");
   this.disco_sfx.stopSound();
   this.disco_mc.gotoAndStop(1);
}
stop();
this.door_btn._visible = true;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent, _loc2_);
};
var disco_sfx = this.attachMovie("soundfx_mc", "disco_sfx", this.getNextHighestDepth());
this.disco_sfx.init("env_dancing");
this._parent._parent.addSFXSound(this.disco_sfx);
