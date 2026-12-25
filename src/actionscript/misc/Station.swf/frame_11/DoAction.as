stop();
this._btn.useHandCursor = false;
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.station_mc.clickOnDoor(_loc2_);
};
this.door_btn._visible = true;
this.station_mc.onShowScreen();
