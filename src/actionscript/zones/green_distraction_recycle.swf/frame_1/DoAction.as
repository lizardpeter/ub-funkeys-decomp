function initIt()
{
   this._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_recycle_over"));
}
function clickOnObject() /*: 9 */
{
   this.click_sfx.playSound(1);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 84, y: 42});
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
function startDistraction() /*: 7 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "left_up"});
   this.zone_mc.henchmanStopHunting();
   _global.setTimeout(this.zone_mc.popupMng_mc, "openSmartPopup", 500, "green_forge", {owner_mc: this, fun: "stopDistraction"});
}
function stopDistraction() /*: 4 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.zone_mc.henchmanContinueHunting();
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.click_sfx = this.attachMovie("soundfx_mc", "click_sfx", this.getNextHighestDepth());
this.click_sfx.init("click_snd", false);
this.zone_mc.addSFXSound(this.click_sfx);
