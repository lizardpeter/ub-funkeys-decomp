function onPressBtn() /*: 5 */
{
   var _loc2_ = {x: 0, y: 30};
   localToGlobal(_loc2_);
   this._parent._parent.clickOnObject(this._parent, _loc2_, "right");
}
stop();
