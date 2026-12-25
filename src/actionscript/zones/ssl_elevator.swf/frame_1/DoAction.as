function initIt()
{
   _sfx = this.attachMovie("soundfx_mc", "cave_enter", this.getNextHighestDepth());
   this.mes_str = this.zone_mc.message_cl.getMsgById("ssl_elevator");
   this.userTrunk_cls.updateActiveObjects = utils.delegate.DelegateX.create(this, checkOpenDoor);
   this.initBtn();
   this.checkOpenDoor();
}
function initBtn()
{
   if(this.mes_str == null || this.mes_str == "")
   {
      return;
   }
   this.door_mc._btn.addHint(this.mes_str);
   this.door_mc._btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnObject);
}
function checkOpenDoor()
{
   var _loc2_ = this.user_cls.getArtefact("keystone");
   if(_loc2_.length > 0 && this.door_mc._currentframe == 1)
   {
      this.door_mc.play();
   }
}
function clickOnObject() /*: 9 */
{
   CLogger.trace("clickOnObject");
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 40, y: 31});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startEnter();
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startEnter", arg: null});
   }
}
function startEnter(__from) /*: 5 0 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "right_up"});
   this.zone_mc.popupMng_mc.openBlock();
   this.zone_mc.henchmanStopHunting();
   _global.setTimeout(this, "loadFunkey", 300);
}
function openDoor() /*: 8 */
{
   var _loc2_ = {x: 39, y: 29};
   this.bitty_mc.walkToNodeAsGhost(_loc2_);
   this.zone_mc.addEventForNode({node: _loc2_, owner: this, method: "stopEnter", arg: [__from]});
}
function stopEnter(__from) /*: 8 0 */
{
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.funkey_mc.onEnterFrame = null;
   this.zone_mc.popupMng_mc.closeBlock();
   this.root_mc.screenMng_mc.openNewScreen("ssl_elevator", {liftDis_mc: this, fun: "exitLift", id: "ssl_elevator", data_xml: this.zone_mc.objDataSet.getSSRoomData()});
}
function exitLift()
{
   this.zone_mc.popupMng_mc.openBlock();
   this.bitty_mc.rotate("stop");
   this.funkey_mc.onEnterFrame = function()
   {
      this._parent._parent.syncronization();
   };
   _global.setTimeout(this, "startExit", 500);
}
function startExit() /*: 8 */
{
   var _loc2_ = {x: 40, y: 31};
   this.bitty_mc.walkToNodeAsGhost(_loc2_);
   this.zone_mc.addEventForNode({node: _loc2_, owner: this, method: "stopExit", arg: [__from]});
}
function stopExit() /*: 4 */
{
   this.stopSyncronization();
   this.bitty_mc._visible = true;
   this.bitty_mc.setGuided(true);
   this.bitty_mc.isRunner = true;
   this.bitty_mc.addAction({name: "rotateTo", arg: "stop"});
   this.zone_mc.popupMng_mc.closeBlock();
   this.zone_mc.henchmanContinueHunting();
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
   this.openDoor();
}
function syncronization() /*: 5 */
{
   this.funkey_mc.container_mc.gotoAndStop(this.bitty_mc.container_mc._currentframe);
   var _loc2_ = {x: this.bitty_mc._x, y: this.bitty_mc._y};
   this.zone_mc.localToGlobal(_loc2_);
   this.door_mc.globalToLocal(_loc2_);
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
}
function stopIt()
{
}
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var user_cls = this.root_mc.User;
var userTrunk_cls = this.user_cls._Trunk;
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var funkey_mc = this.door_mc.funkey_mc;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var mes_str = "";
var _sfx;
stopIt();
