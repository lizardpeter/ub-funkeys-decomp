stop();
this.door_btn._visible = true;
this.door_btn.addHint(_parent._parent.message_cl.getMsgById("gr_slide"));
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent, _loc2_);
};
