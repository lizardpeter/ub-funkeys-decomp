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
function clickOnObject(Void) /*: 7 0 */
{
   if(!bitty_mc.isGuided)
   {
      return;
   }
   var _loc2_ = grid_mc.getNodeAtCrd(getPortalCrd());
   if(grid_mc.isNodeFree(_loc2_))
   {
      bitty_mc.walkToNode(_loc2_);
      bitty_mc.addEvent({node: _loc2_, owner: this, method: "openPortal", arg: [bitty_mc]});
   }
   else if(_loc2_.x == bitty_mc.node.x && _loc2_.y == bitty_mc.node.y)
   {
      openPortal(bitty_mc);
   }
}
function openPortal(__funkey) /*: 15 2 */
{
   __funkey.stopWalking();
   __funkey.addAction({name: "rotateTo", arg: "up"});
   if(__funkey.isBot)
   {
      openingPortal({funkey: __funkey, portal: this._parent, jammer: null, familiar: null});
   }
   else
   {
      zone_mc.henchmanStopHunting();
      if(this._parent.checkAccess(__funkey.data.id))
      {
         openingPortal({funkey: __funkey, jammer: null, familiar: null});
      }
      else if(zone_mc.user_cls._Trunk._oFamiliar != null && this._parent.checkAccess(zone_mc.user_cls._Trunk._oFamiliar.funkID))
      {
         openingPortal({funkey: __funkey, jammer: null, familiar: zone_mc.user_cls._Trunk._oFamiliar.funkID});
      }
      else if(zone_mc.user_cls._Trunk.hasJammer())
      {
         _loc10_ = {owner: this, method: "activateJammer", args: []};
         _loc7_ = {owner: this, method: "portalClosed", args: [{funkey: __funkey}]};
         zone_mc.popupMng_mc.openSmartPopup("jammer", {msg: sObjectName, okEvent: _loc10_, closeEvent: _loc7_});
      }
      else
      {
         portalClosed({funkey: __funkey});
      }
   }
}
function activateJammer(Void) /*: 14 0 */
{
   var _loc3_ = zone_mc.user_cls._Trunk.activateJammer();
   if(_loc3_ != null)
   {
      bitty_mc.addAction({name: "rotateTo", arg: "stop"});
      bitty_mc.addAction({name: "setActive", arg: false});
      _loc2_ = this._parent.getRandomID();
      _loc4_ = zone_mc._DataMng.getFunkeyData(_loc2_);
      bitty_mc.addJammer(PATH_TRUNK + _loc3_.data.url, {funkeyURL: PATH_BITTY + _loc4_.url, owner: this, method: "openingPortal", args: [{funkey: bitty_mc, jammer: _loc2_, familiar: null}]});
   }
}
function openingPortal(oParams) /*: 9 2 */
{
   oParams.funkey.addAction({name: "setActive", arg: false});
   if(oParams.funkey.isBot)
   {
      _global.setTimeout(zone_mc, "removeBot", 300, oParams.funkey);
   }
   else if(zone_mc.user_cls.findMilestone("21") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("21", null, zone_mc, "openZone", {id: "racer", to: "racer", from: zone_mc.sId, path: ""});
   }
   else
   {
      zone_mc.openZone({id: "racer", to: "racer", from: zone_mc.sId, path: ""});
   }
}
function portalClosed(oParams)
{
   var _loc2_ = 500;
   if(zone_mc.user_cls.findMilestone("2") == null)
   {
      _global.setTimeout(zone_mc.popupMng_mc, "openMilestonePopup", _loc2_, "2");
   }
   else
   {
      _global.setTimeout(zone_mc.root.toolBar_mc, "showMessage", _loc2_, zone_mc.message_cl.getMsgById("zn_access", [sObjectName, oParams.funkey.data.name]));
      zone_mc.henchmanContinueHunting();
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
   for(var i = 1; i < 4; i++)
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
   for(var i = 1; i < 4; i++)
   {
      eval("clip" + i).play();
   }
   if(zone_mc.user_cls.findMilestone("20") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("20");
   }
}
var PATH_BITTY = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK", ""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = zone_mc.grid_mc;
var sObjectName;
var bStop = true;
stopIt();
var bStop = true;
stopIt();
