function enterCave() /*: 7 */
{
   CLogger.trace("Distraction::Enter_cave");
   bitty_mc.rotate("left_up");
   this._btn.enabled = false;
   if(blnUpDir)
   {
      zone_mc.addEventForNode({node: arrNodes[2], owner: this, method: "playAnimation", arg: [arrNodes[2]]});
      zone_mc.addEventForNode({node: arrNodes[5], owner: this, method: "playAnimation", arg: [arrNodes[5]]});
      zone_mc.addEventForNode({node: arrNodes[6], owner: this, method: "leaveCave", arg: [arrNodes[6]]});
      for(_loc2_ = 2; _loc2_ < arrNodes.length; _loc2_++)
      {
         zone_mc.addEventForNode({node: arrNodes[_loc2_ - 1], owner: bitty_mc, method: "walkToNodeAsGhost", arg: [arrNodes[_loc2_]]});
      }
   }
   else
   {
      zone_mc.addEventForNode({node: arrNodes[1], owner: this, method: "playAnimation", arg: [arrNodes[1]]});
      zone_mc.addEventForNode({node: arrNodes[3], owner: this, method: "playAnimation", arg: [arrNodes[3]]});
      zone_mc.addEventForNode({node: arrNodes[0], owner: this, method: "leaveCave", arg: [arrNodes[0]]});
      for(_loc2_ = 0; _loc2_ < arrNodes.length - 2; _loc2_++)
      {
         zone_mc.addEventForNode({node: arrNodes[_loc2_ + 1], owner: bitty_mc, method: "walkToNodeAsGhost", arg: [arrNodes[_loc2_]]});
      }
   }
   playAnimation();
   enter_sfx.playSound(1);
}
function activeBridge()
{
   mcStone._visible = false;
}
function playAnimation(n)
{
   if(blnUpDir)
   {
      eval("mcCave" + nCurAction).play();
   }
   else
   {
      eval("mcRCave" + nCurAction).play();
   }
   nCurAction++;
}
function startMoving()
{
   bitty_mc.setActive(true);
   bitty_mc._visible = false;
   setGuided(false);
   if(blnUpDir)
   {
      bitty_mc.walkToNodeAsGhost(arrNodes[1]);
      zone_mc.grid_mc.setNodeFree(arrNodes[0]);
   }
   else
   {
      bitty_mc.walkToNodeAsGhost(arrNodes[5]);
      zone_mc.grid_mc.setNodeFree(arrNodes[6]);
   }
   this.zone_mc.popupMng_mc.openBlock();
}
function leaveCave(n)
{
   bAllowDecay = true;
   bitty_mc.rotate("right_down");
   if(blnUpDir)
   {
      zone_mc.grid_mc.setNodeBusy(arrNodes[6]);
   }
   else
   {
      zone_mc.grid_mc.setNodeBusy(arrNodes[0]);
   }
}
function endDecay()
{
   bitty_mc.setGuided(true);
   zone_mc.henchmanContinueHunting();
   bAllowDecay = false;
   nCurAction = 1;
   this.zone_mc.popupMng_mc.closeBlock();
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var bAllowDecay = false;
var nCurAction = 1;
var arrNodes = new Array({x: 173, y: 152}, {x: 169, y: 152}, {x: 145, y: 112}, {x: 135, y: 113}, {x: 118, y: 101}, {x: 112, y: 95}, {x: 116, y: 95});
this._btn.addHint(this.zone_mc.message_cl.getMsgById("key_rollout"));
this.attachMovie("soundfx_mc", "enter_sfx", this.getNextHighestDepth());
this.enter_sfx.init("cave_enter");
zone_mc.addSFXSound(enter_sfx);
this.attachMovie("soundfx_mc", "moving_sfx", this.getNextHighestDepth());
this.moving_sfx.init("cave_moving");
zone_mc.addSFXSound(moving_sfx);
var blnUpDir = true;
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == this.getBytesTotal())
   {
      if(zone_mc.user_cls.getActivityBridge(zone_mc.sId, "bridge_187a"))
      {
         this.activeBridge();
      }
      delete this.onEnterFrame;
   }
};
