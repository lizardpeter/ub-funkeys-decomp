function clickOnObject() /*: 9 */
{
   this.click_sfx.playSound(1);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 11, y: 27});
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
function startDistraction() /*: 9 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "left_down"});
   if(this.screens_arr.length == 0)
   {
      this.createScreenArray();
   }
   var _loc3_ = random(this.screens_arr.length);
   this.zone_mc.henchmanStopHunting();
   _global.setTimeout(this.zone_mc.popupMng_mc, "openSmartPopup", 500, "realm_scope", {owner_mc: this, fun: "stopDistraction", id: this.screens_arr.splice(_loc3_, 1)});
}
function stopDistraction() /*: 4 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.zone_mc.henchmanContinueHunting();
}
function createScreenArray()
{
   for(var _loc2_ = 0; _loc2_ < 14; _loc2_++)
   {
      this.screens_arr.push(_loc2_ + 1);
   }
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.screens_arr = new Array();
this.click_sfx = this.attachMovie("soundfx_mc", "click_sfx", this.getNextHighestDepth());
this.click_sfx.init("click_snd", false);
this.zone_mc.addSFXSound(this.click_sfx);
