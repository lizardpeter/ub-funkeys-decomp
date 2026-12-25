function onReleaseBtn() /*: 10 */
{
   this.click_sfx.playSound(1);
   var _loc3_ = {x: 21, y: 238};
   localToGlobal(_loc3_);
   var _loc2_ = this.zone_mc.grid_mc.getNodeAtCrd(_loc3_);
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
   this.bitty_mc.rotate("right_up");
   var _loc2_ = this.user_cls.getDistraction(this._parent.kind).attributes.time;
   var _loc3_ = _loc2_ == null ? 0 : Number(_loc2_);
   var _loc4_ = Number(this.zone_mc.objDataSet.getSettings("sphinx_timeout"));
   var _loc5_ = this.user_cls.getTimeAsMinutes(new Date());
   if(_loc2_ != null && _loc3_ + _loc4_ > _loc5_)
   {
      _loc6_ = this.zone_mc.message_cl.getMsgById("dis_" + this._parent.kind + "_ad");
      this.zone_mc.root.toolBar_mc.showMessage(_loc6_);
      return;
   }
   if(this.zone_mc.henchmen_array.length > 0)
   {
      this.zone_mc.henchmanStopHunting();
   }
   this.zone_mc.bitty_mc.setActive(false);
   this.popUp_mc = this.zone_mc.popupMng_mc.openSmartPopup("night_sphinx", {type_str: "sphinx", dis_mc: this, zone_mc: this.zone_mc});
   this.eyes_mc.play();
   this.click_sfx.playSound(1);
}
function playDistraction()
{
   this.popUp_mc.content_mc.screen_mc.startGame();
}
function stopDistraction()
{
   this.eyes_mc.gotoAndStop(1);
}
var zone_mc = this._parent._parent;
var user_cls = this.zone_mc.user_cls;
var bitty_mc = this.zone_mc.bitty_mc;
var popUp_mc;
var click_sfx = this.attachMovie("soundfx_mc", "click_sfx", this.getNextHighestDepth());
this.click_sfx.init("sphinx_click");
