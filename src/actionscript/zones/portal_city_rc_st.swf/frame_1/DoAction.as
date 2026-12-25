function getPortalCrd(Void) /*: 4 0 */
{
   var _loc1_ = {x: _btn._x, y: _btn._y};
   localToGlobal(_loc1_);
   return _loc1_;
}
function initIt()
{
   var _loc2_ = zone_mc._DataMng.getZoneData(this._parent.kind)._xAccess;
   if(_loc2_ != null)
   {
      this._parent.setAccess(_loc2_);
   }
   sObjectName = zone_mc.message_cl.getMsgById("zn_" + this._parent.kind + "_en");
   _btn.addHint(sObjectName);
   _btn.onRelease = function()
   {
      clickOnObject();
   };
}
function clickOnObject(Void) /*: 8 0 */
{
   if(!bitty_mc.isGuided)
   {
      return;
   }
   var _loc2_ = grid_mc.getNodeAtCrd(getPortalCrd());
   if(grid_mc.isNodeFree(_loc2_))
   {
      bitty_mc.walkToNode(_loc2_);
      bitty_mc.addEvent({node: _loc2_, owner: this, method: "openingPortal", arg: [{funkey: bitty_mc}]});
   }
   else if(_loc2_.x == bitty_mc.node.x && _loc2_.y == bitty_mc.node.y)
   {
      openingPortal({funkey: bitty_mc});
   }
}
function openingPortal(oParams) /*: 9 2 */
{
   oParams.funkey.stopWalking();
   oParams.funkey.addAction({name: "rotateTo", arg: "up"});
   oParams.funkey.addAction({name: "setActive", arg: false});
   if(oParams.funkey.isBot)
   {
      _global.setTimeout(zone_mc, "removeBot", 300, oParams.funkey);
   }
   else
   {
      zone_mc.user_cls.enterGrandstands(zone_mc.user_cls.getBittyByte().id);
      if(zone_mc.user_cls.findMilestone("21") == null)
      {
         zone_mc.popupMng_mc.openMilestonePopup("21", null, zone_mc, "openZone", {id: "racer", to: "stand", from: zone_mc.sId, path: "stand"});
      }
      else
      {
         zone_mc.openZone({id: "racer", to: "stand", from: zone_mc.sId, path: "stand"});
      }
   }
}
function enterZone(Void)
{
   var _loc1_ = grid_mc.getNodeAtCrd(getPortalCrd());
   zone_mc.bittyStartNode = _loc1_;
   zone_mc.jumpToNode(_loc1_);
   grid_mc.moveToNode(bitty_mc, _loc1_);
   zone_mc.enterZone();
   playIt();
}
function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 3; i++)
   {
      eval("clip" + i).play();
   }
   if(zone_mc.user_cls.findMilestone("20") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("20");
   }
}
function stopIt()
{
   bStop = true;
}
function playIt()
{
   bStop = false;
   for(var i = 1; i < 3; i++)
   {
      eval("clip" + i).play();
   }
   if(zone_mc.user_cls.findMilestone("20") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("20");
   }
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = zone_mc.grid_mc;
var sObjectName;
var bStop = true;
stopIt();
var bStop = true;
stopIt();
