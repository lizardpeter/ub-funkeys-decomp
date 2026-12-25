function initIt()
{
   var _loc2_ = zone_mc._DataMng.getZoneData(this._parent.kind)._xAccess;
   if(_loc2_ != null)
   {
      this._parent.setAccess(_loc2_);
   }
   this.sFromZone = zone_mc.sFromZone;
   this.mes_str = this.mes_str = this.zone_mc.message_cl.getMsgById("portal_realm_to_city");
   this.init();
}
function init()
{
   this.attachMovie("soundfx_mc", "lands_sfx", this.getNextHighestDepth()).init("lands_snd", false);
   this.zone_mc.addSFXSound(this.lands_sfx);
   this.attachMovie("soundfx_mc", "transport_sfx", this.getNextHighestDepth()).init("transport_snd", false);
   this.zone_mc.addSFXSound(this.transport_sfx);
}
function enterZone(Void) /*: 5 0 */
{
   var _loc2_ = {x: 69, y: 95};
   zone_mc.bittyStartNode = _loc2_;
   zone_mc.jumpToNode(_loc2_);
   zone_mc.grid_mc.moveToNode(bitty_mc, _loc2_);
   this.bitty_mc.setGuided(false);
   this.bitty_mc._visible = false;
   this.zone_mc.popupMng_mc.openBlock();
   this.ship_mc.play();
   this.transport_sfx.playSound(1);
}
function getPortalCrd() /*: 4 */
{
   return this.zone_mc.grid_mc.getCrdForNode({x: 69, y: 95});
}
function clickOnPortal() /*: 9 */
{
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 73, y: 95});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startPortal();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startPortal", arg: null});
   }
}
function startPortal(__from) /*: 9 2 */
{
   if(__from == null)
   {
      this.zone_mc.popupMng_mc.openBlock();
      this.bitty_mc.stopWalking();
   }
   this.loadFunkey();
   var _loc3_ = __from == null ? {x: 69, y: 95} : {x: 73, y: 95};
   this.bitty_mc.walkToNodeAsGhost(_loc3_);
   this.zone_mc.addEventForNode({node: _loc3_, owner: this, method: "stopPortal", arg: [__from]});
}
function stopPortal(__from) /*: 5 4 */
{
   this.stopSyncronization();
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
      this.zone_mc.popupMng_mc.closeBlock();
      this.zone_mc.enterZone();
   }
}
function openZone() /*: 6 */
{
   this.zone_mc.popupMng_mc.closeBlock();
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
   this.funkey_mc.container_mc.gotoAndStop(this.bitty_mc.container_mc._currentframe);
   var _loc2_ = {x: this.bitty_mc._x, y: this.bitty_mc._y};
   this.zone_mc.localToGlobal(_loc2_);
   this.ship_mc.globalToLocal(_loc2_);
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
   for(var _loc2_ = 0; _loc2_ < 3; _loc2_++)
   {
      this.ship_mc.door_mc["flag" + _loc2_.toString() + "_mc"].play();
   }
}
function stopIt()
{
   for(var _loc2_ = 0; _loc2_ < 3; _loc2_++)
   {
      this.ship_mc.door_mc["flag" + _loc2_.toString() + "_mc"].stop();
   }
}
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var funkey_mc = this.ship_mc.funkey_mc;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var mes_str = "";
var _sfx;
stopIt();
