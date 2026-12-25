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
   sObjectName = zone_mc.message_cl.getMsgById("portal", [zone_mc.message_cl.getMsgById("zn_" + this._parent.kind)]);
   _btn.addHint(sObjectName);
   _btn.onRelease = function()
   {
      clickOnObject();
   };
}
function stopIt()
{
}
function playIt()
{
   if(root_mc.User.findMilestone("45") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("45");
   }
   CLogger.trace("Portal.as::playIt: " + this);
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
function openPortal(__funkey) /*: 13 2 */
{
   bitty_mc.stopWalking();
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
         _loc9_ = {owner: this, method: "activateJammer", args: []};
         _loc6_ = {owner: this, method: "portalClosed", args: [{funkey: __funkey}]};
         zone_mc.popupMng_mc.openSmartPopup("jammer", {msg: sObjectName, okEvent: _loc9_, closeEvent: _loc6_});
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
      oParams.funkey.addAction({name: "setActive", arg: false});
      _loc2_ = this._parent.getRandomID();
      _loc4_ = zone_mc._DataMng.getFunkeyData(_loc2_);
      bitty_mc.addJammer(PATH_TRUNK + _loc3_.data.url, {funkeyURL: PATH_BITTY + _loc4_.url, owner: this, method: "openingPortal", args: [{funkey: bitty_mc, jammer: _loc2_, familiar: null}]});
   }
}
function openingPortal(oParams) /*: 12 3 */
{
   oParams.funkey.addAction({name: "rotateTo", arg: "left_down"});
   oParams.funkey.addAction({name: "setActive", arg: false});
   if(oParams.funkey.isBot)
   {
      _global.setTimeout(oParams.funkey.container_mc, "gotoAndStop", 1500, "disappear");
      _global.setTimeout(zone_mc, "removeBot", 1500, oParams.funkey);
   }
   else
   {
      oParams.funkey.halo_mc._visible = false;
      if(oParams.jammer != null)
      {
         oParams.funkey.jammer_mc.container_mc.gotoAndStop(oParams.funkey.ani_lables_array.left_down);
         _global.setTimeout(oParams.funkey.jammer_mc.container_mc, "gotoAndStop", 1500, "disappear");
         _global.setTimeout(oParams.funkey.jammer_mc, "gotoAndStop", 1550, "disappear");
      }
      else
      {
         _global.setTimeout(oParams.funkey.container_mc, "gotoAndStop", 1500, "disappear");
      }
      _global.setTimeout(zone_mc, "openZone", 2500, {id: this._parent.kind, to: this._parent.kind, from: zone_mc.sId, path: "", jammer: oParams.jammer, familiar: oParams.familiar});
   }
   enPortal_sfx = this.attachMovie("soundfx_mc", "enPortal_sfx", 10);
   enPortal_sfx.bStartAfterLoading = true;
   enPortal_sfx.init("portal_en");
   this.gotoAndPlay("working");
}
function enterZone(Void)
{
   CLogger.trace(this + " :: enterZone");
   var _loc3_ = grid_mc.getNodeAtCrd(getPortalCrd());
   zone_mc.bittyStartNode = _loc3_;
   zone_mc.jumpToNode(_loc3_);
   grid_mc.moveToNode(bitty_mc, _loc3_);
   bitty_mc.setActive(false);
   bitty_mc.hide();
   _global.setTimeout(bitty_mc, "show", 200);
   _global.setTimeout(bitty_mc.container_mc, "gotoAndStop", 200, "appear");
   _global.setTimeout(this, "playEnterSound", 200);
   _global.setTimeout(bitty_mc, "setActive", 2700, true);
   _global.setTimeout(zone_mc, "enterZone", 2750, true);
   this.gotoAndPlay("working");
}
function playEnterSound(Void)
{
   enPortal_sfx = this.attachMovie("soundfx_mc", "enPortal_sfx", 10);
   enPortal_sfx.bStartAfterLoading = true;
   enPortal_sfx.init("portal_ex");
}
function portalClosed(oParams)
{
   this.gotoAndPlay("denied");
   denPortal_sfx = this.attachMovie("soundfx_mc", "denPortal_sfx", 12);
   denPortal_sfx.bStartAfterLoading = true;
   denPortal_sfx.init("portal_den");
   var _loc3_ = 1500;
   if(zone_mc.user_cls.findMilestone("2") == null)
   {
      _global.setTimeout(zone_mc.popupMng_mc, "openMilestonePopup", _loc3_, "2");
   }
   else
   {
      _global.setTimeout(zone_mc.root.toolBar_mc, "showMessage", _loc3_, zone_mc.message_cl.getMsgById("zn_access", [sObjectName, oParams.funkey.data.name]));
      zone_mc.henchmanContinueHunting();
   }
}
function playItGreen()
{
   if(root_mc.User.findMilestone("58") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("58");
   }
}
var PATH_BITTY = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var PATH_TRUNK = String(utils.storages.CStaticStorage.getData("PATH_TRUNK", ""));
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = zone_mc.grid_mc;
var sObjectName;
var enPortal_sfx;
var denPortal_sfx;
this.door1_btn.useHandCursor = false;
this.playIt = utils.delegate.DelegateX.create(this, playItGreen);
