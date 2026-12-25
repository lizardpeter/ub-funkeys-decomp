stop();
this._btn.onRelease = function()
{
   var _loc2_ = {x:this._x,y:this._y};
   localToGlobal(_loc2_);
   this._parent._parent._parent.clickOnObject(this._parent._parent,_loc2_,"right_down");
};
