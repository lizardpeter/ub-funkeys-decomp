function onPressBtn() /*: 5 */
{
   var _loc2_ = {x: 70, y: 15};
   localToGlobal(_loc2_);
   this._parent._parent.clickOnObject(this._parent, _loc2_, "left_down");
}
stop();
