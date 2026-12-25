stop();
this._btn.useHandCursor = false;
this.book_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnBioBook(_loc2_);
};
this.blueprints_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnBlueprints(_loc2_);
};
this.door_btn.onRelease = function() /*: 5 */
{
   var _loc2_ = {x: this._x, y: this._y};
   localToGlobal(_loc2_);
   this._parent.gameroom_mc.clickOnDoor(_loc2_);
};
this.gameroom_mc.onShowScreen(this);
