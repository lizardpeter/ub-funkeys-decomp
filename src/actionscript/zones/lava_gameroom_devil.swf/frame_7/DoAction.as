function playIt()
{
   this.duece_mc.gotoAndPlay("ani");
}
function stopIt()
{
   this.duece_mc.gotoAndStop(1);
}
stop();
this.door_btn._visible = true;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent, _loc2_);
};
