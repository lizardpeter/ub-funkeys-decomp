function stopIt()
{
   mc_light1.gotoAndStop(1);
   mc_light2.gotoAndStop(1);
}
function playIt()
{
   mc_light1.play();
   mc_light2.play();
}
stop();
this.door_btn._visible = true;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent, _loc2_);
};
stopIt();
