stop();
this._btn.useHandCursor = false;
this.game_btn.onRelease = function()
{
   var _loc2_ = {x:this._x,y:this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnGame(_loc2_);
};
this.store_btn.onRelease = function()
{
   var _loc2_ = {x:this._x,y:this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnStore(_loc2_);
};
this.door_btn.onRelease = function()
{
   var _loc2_ = {x:this._x,y:this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnDoor(_loc2_);
};
this.gameroom_mc.onShowRoom(this);
