function onBtnClick() /*: 7 */
{
   this.bitty_mc.walkToNode({x: 107, y: 6});
   if(this.user_cls.hasGem(this.zone_mc.sId))
   {
      this.zone_mc.root.toolBar_mc.showMessage(this.message_cl.getMsgById("pineapple_king_yes"));
   }
   else if(this.bitty_mc.node.x == 107 && this.bitty_mc.node.y == 6)
   {
      this.addNewGem();
   }
   else
   {
      this.bitty_mc.addEvent({node: {x: 107, y: 6}, owner: this, method: "addNewGem"});
   }
}
function addNewGem()
{
   if(this.user_cls.hasPineapple() == false)
   {
      this.zone_mc.root.toolBar_mc.showMessage(this.message_cl.getMsgById("pineapple_king_no"));
      return;
   }
   this.user_cls.addShard("island_gem", this.zone_mc.sId);
   this.user_cls.completeGame("2");
   this.user_cls.setPineapple(false);
   this.zone_mc.popupMng_mc.openMilestonePopup("16", null, this.zone_mc, "showPineapple");
   this.user_cls.addMilestone("16");
   var _loc2_ = this.zone_mc.getActiveObject("mart", "36");
   if(_loc2_ != null)
   {
      _loc3_ = this.zone_mc.message_cl.getMsgById("mart_36");
      _loc2_.sObjectName = _loc3_;
      _loc2_.container_mc.door_btn.addHint(_loc3_);
   }
}
function playIt()
{
   if(!zone_mc.blnBeachSound)
   {
      beach_sfx.playSound(10000);
   }
}
function stopIt()
{
   beach_sfx.stopSound();
   zone_mc.blnBeachSound = false;
}
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
var user_cls = this.zone_mc.user_cls;
var message_cl = this.zone_mc.message_cl;
this._btn.addHint(this.message_cl.getMsgById("pineapple_king"));
this.attachMovie("soundfx_mc", "beach_sfx", this.getNextHighestDepth());
this.beach_sfx.init("env_village");
zone_mc.addSFXSound(beach_sfx);
