function clickOnObject() /*: 9 */
{
   if(!this.click_bln)
   {
      return;
   }
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 44, y: 45});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startDistraction", arg: null});
   }
}
function startDistraction() /*: 8 */
{
   this.click_bln = false;
   this.bitty_mc.addAction({name: "rotateTo", arg: "up"});
   this.zone_mc.henchmanStopHunting();
   _global.setTimeout(this.zone_mc.popupMng_mc, "openSmartPopup", 500, "realm_candle", {owner_mc: this, fun: "stopDistraction", firstTime: this.IsFirstTime});
}
function stopDistraction() /*: 4 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.zone_mc.henchmanContinueHunting();
   this.candle_mc.flame._visible = true;
   this.addTimer(600000);
}
function addTimer(__num)
{
   this.timeout_num = setTimeout(this, "permitClick", __num);
}
function permitClick()
{
   clearTimeout(this.timeout_num);
   this.timeout_num = null;
   this.click_bln = true;
   this.candle_mc.flame._visible = false;
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.click_bln = true;
this.timeout_num = 0;
this.candle_mc.flame._visible = false;
