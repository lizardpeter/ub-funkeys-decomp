stop();
this._btn.useHandCursor = false;
this.game_btn.addHint(this.root.MsgMng.getMsgById("rib_slide_view"));
this.game_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnGame(_loc2_);
};
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnDoor(_loc2_);
};
this.left_btn.onRelease = function()
{
   this._parent.gameroom_mc.onLeftPress();
};
this.right_btn.onRelease = function()
{
   this._parent.gameroom_mc.onRightPress(crd);
};
this.play_btn.onRelease = function()
{
   this._parent.gameroom_mc.onPlayPress();
};
this.gameroom_mc.onShowRoom(this);
