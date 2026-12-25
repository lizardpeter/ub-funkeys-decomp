function initIt()
{
   var _loc2_ = zone_mc._DataMng.getZoneData(this._parent.kind)._xAccess;
   if(_loc2_ != null)
   {
      this._parent.setAccess(_loc2_);
   }
   this.sFromZone = zone_mc.sFromZone;
   this.mes_str = this.zone_mc.message_cl.getMsgById("portal_city_to_realm");
   this.lift_mc._btn.addHint(this.mes_str);
   this.init();
}
function init()
{
   this.attachMovie("soundfx_mc", "boarding_sfx", this.getNextHighestDepth()).init("boarding_snd", false);
   this.zone_mc.addSFXSound(this.boarding_sfx);
   this.attachMovie("soundfx_mc", "lands_sfx", this.getNextHighestDepth()).init("lands_snd", false);
   this.zone_mc.addSFXSound(this.lands_sfx);
   this.attachMovie("soundfx_mc", "transport_sfx", this.getNextHighestDepth()).init("transport_snd", false);
   this.zone_mc.addSFXSound(this.transport_sfx);
   this.lift_mc.gotoAndStop(this.sFromZone == null ? 1 : this.sFromZone);
   this.ship_mc.gotoAndStop(this.sFromZone == null ? 1 : this.sFromZone);
   this.ship_mc.door_mc.gotoAndStop(this.sFromZone == null ? 1 : this.sFromZone);
}
function getPortalCrd() /*: 4 */
{
   return this.zone_mc.grid_mc.getCrdForNode({x: 92, y: 176});
}
function enterZone(Void) /*: 5 0 */
{
   CLogger.trace("portal_city_to_realm.as::enterZone: " + ship_mc + " " + this.ship_mc._currentframe);
   var _loc2_ = {x: 92, y: 176};
   zone_mc.bittyStartNode = _loc2_;
   zone_mc.jumpToNode(_loc2_);
   zone_mc.grid_mc.moveToNode(bitty_mc, _loc2_);
   this.bitty_mc.setGuided(false);
   this.bitty_mc._visible = false;
   this.playIt();
   this.zone_mc.popupMng_mc.openBlock();
   this.ship_mc.gotoAndPlay(this.sFromZone);
   this.transport_sfx.playSound(1);
}
function clickOnPortal() /*: 9 */
{
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 111, y: 182});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startPortal();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startPortal", arg: null});
      this.bitty_mc.showWaypoint({x: 109, y: 183});
   }
}
function startPortal(__from) /*: 10 3 */
{
   if(__from != null)
   {
      this.lift_mc.nextFrame();
   }
   else
   {
      this.zone_mc.popupMng_mc.openBlock();
      this.bitty_mc.stopWalking();
   }
   this.loadFunkey();
   var _loc4_ = __from == null ? {x: 109, y: 183} : {x: 102, y: 176};
   this.bitty_mc.walkToNodeAsGhost(_loc4_);
   this.zone_mc.addEventForNode({node: _loc4_, owner: this, method: "startLift", arg: [__from]});
   if(__from == null)
   {
      this.bitty_mc.showWaypoint({x: 109, y: 183});
      _global.setTimeout(this.bitty_mc, "hideWaypoint", 500);
   }
}
function startLift(__from) /*: 6 5 */
{
   this.bitty_mc.rotate("stop");
   this.noFrame_bln = true;
   this.funkey_mc.oy = this.lift_mc.podium_mc._y - this.funkey_mc._y + 26;
   this.lift_mc.play();
   var _loc2_ = __from == null ? {x: 102, y: 176} : {x: 109, y: 183};
   this.bitty_mc.walkToNodeAsGhost(_loc2_);
}
function stopLift(__from) /*: 9 2 */
{
   var _loc3_ = __from == null ? {x: 92, y: 176} : {x: 111, y: 182};
   this.bitty_mc.walkToNodeAsGhost(_loc3_);
   this.zone_mc.addEventForNode({node: _loc3_, owner: this, method: "stopPortal", arg: [__from]});
   this.noFrame_bln = false;
   this.funkey_mc.oy = "";
   CLogger.trace(this.funkey_mc);
}
function stopPortal(__from) /*: 5 4 */
{
   CLogger.trace("portal_city_to_realm.as::stopPortal: ");
   if(__from == null)
   {
      this.ship_mc.door_mc.play();
      this.lands_sfx.playSound(1);
      this.lift_mc.gotoAndStop("empty");
   }
   else
   {
      this.stopSyncronization();
      this.bitty_mc._visible = true;
      this.bitty_mc.setGuided(true);
      this.bitty_mc.isRunner = true;
      this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
      this.lift_mc.gotoAndStop(1);
      this.zone_mc.popupMng_mc.closeBlock();
      this.zone_mc.enterZone();
   }
}
function openZone() /*: 6 */
{
   this.stopSyncronization();
   this.zone_mc.popupMng_mc.closeBlock();
   CLogger.trace("portal_city_to_realm.as::openZone: " + zone_mc.sId);
   this.zone_mc.openZone({id: this._parent.kind, to: this._parent.kind, from: zone_mc.sId, path: ""});
}
function loadFunkey()
{
   var _loc2_ = this.path_str + (this.zone_mc.user_cls.getDirtLevel() == 5 ? bitty_mc.sDirt5_url : bitty_mc.data.url);
   if(this.funkey_mc.container_mc == null)
   {
      this.funkey_mc.createEmptyMovieClip("container_mc", 1).loadMovie(_loc2_);
   }
   this.funkey_mc._visible = false;
   if(this.funkey_mc.dirt_mc == null)
   {
      this.funkey_mc.createEmptyMovieClip("dirt_mc", 2).loadMovie(this.path_str + "dirt.swf");
   }
   this.funkey_mc.dirt_mc._visible = false;
   this.funkey_mc.owner = this;
   this.funkey_mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0 && this.dirt_mc.getBytesLoaded() >= this.dirt_mc.getBytesTotal() && this.dirt_mc._width > 0)
      {
         this.owner.onFunkeyLoad();
      }
   };
}
function onFunkeyLoad()
{
   this.funkey_mc.container_mc._x = -29;
   this.funkey_mc.container_mc._y = -52;
   this.funkey_mc.dirt_mc._visible = true;
   if(bitty_mc.data.special == "0")
   {
      this.setDirtLevel(this.zone_mc.user_cls.getDirtLevel(), this.funkey_mc.dirt_mc);
   }
   this.funkey_mc.container_mc.gotoAndStop("stop");
   this.syncronization();
   this.bitty_mc._visible = false;
   this.funkey_mc._visible = true;
   this.funkey_mc.onEnterFrame = function()
   {
      this._parent._parent.syncronization();
   };
}
function syncronization() /*: 5 */
{
   if(noFrame_bln)
   {
      this.funkey_mc._y = this.lift_mc.podium_mc._y + this.funkey_mc.oy;
      return;
   }
   this.funkey_mc.container_mc.gotoAndStop(this.bitty_mc.container_mc._currentframe);
   var _loc2_ = {x: this.bitty_mc._x, y: this.bitty_mc._y};
   this.zone_mc.localToGlobal(_loc2_);
   this.lift_mc.globalToLocal(_loc2_);
   this.funkey_mc._x = _loc2_.x;
   this.funkey_mc._y = _loc2_.y;
}
function stopSyncronization()
{
   this.funkey_mc.onEnterFrame = null;
   this.funkey_mc.container_mc.removeMovieClip();
   this.funkey_mc.dirt_mc.removeMovieClip();
   this.funkey_mc._visible = false;
}
function setDirtLevel(__level, __mc)
{
   for(var _loc1_ = 1; _loc1_ < 6; _loc1_++)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         if(__mc.container_mc["level" + _loc1_ + "_mc"] == null)
         {
            __mc.addDirt("dirt" + _loc1_ + "_id", "level" + _loc1_ + "_mc", _loc1_);
         }
         __mc.container_mc["level" + _loc1_ + "_mc"].gotoAndStop(10);
      }
   }
}
function playIt()
{
   CLogger.trace("portal_city_to_realm.as::playIt: ");
   for(var _loc2_ = 0; _loc2_ < 3; _loc2_++)
   {
      this["l_" + _loc2_.toString() + "_mc"].play();
      this.ship_mc.door_mc["flag" + _loc2_.toString() + "_mc"].play();
   }
   if(root_mc.User.findMilestone("45") == null)
   {
      zone_mc.popupMng_mc.openMilestonePopup("45");
   }
}
function stopIt()
{
   CLogger.trace("portal_city_to_realm.as::stopIt: ");
   for(var _loc2_ = 0; _loc2_ < 3; _loc2_++)
   {
      this["l_" + _loc2_.toString() + "_mc"].stop();
      this.ship_mc.door_mc["flag" + _loc2_.toString() + "_mc"].stop();
   }
}
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var funkey_mc = this.lift_mc.funkey_mc;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var mes_str = "";
var noFrame_bln = false;
var _sfx;
stopIt();
