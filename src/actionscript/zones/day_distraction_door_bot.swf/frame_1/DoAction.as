function init()
{
   _sfx = this.attachMovie("soundfx_mc", "cave_enter", this.getNextHighestDepth());
   _sfx.init("cave_enter");
   this.zone_mc.addSFXSound(_sfx);
   var _loc2_ = this.zone_mc.message_cl.getMsgById("myst_doors");
   this._btn.addHint(_loc2_);
}
function clickOnDoor() /*: 9 */
{
   CLogger.trace("Myst_Door:Top:clickOnDoor: ");
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt({x: 139, y: 95});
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
function startDistraction() /*: 8 */
{
   this._btn.enabled = false;
   this.zone_mc.popupMng_mc.openBlock();
   this.secondDoor = this.zone_mc.getActiveObjectByParams("distraction", this._parent.kind, "top")[0];
   this.bitty_mc.rotate("left_up");
   loadFunkey();
   this.zone_mc.grid_mc.setNodeFree(this.bitty_mc.node);
   this.bitty_mc.walkToNodeAsGhost({x: 139, y: 92});
   this.playLight();
   this.zone_mc.addEventForNode({node: {x: 139, y: 92}, owner: this, method: "jumpToNode", arg: [{x: 80, y: 72}]});
}
function continueDistraction() /*: 8 */
{
   this._btn.enabled = false;
   setTimeout(this, "showZone", 1000);
   loadFunkey();
   this.bitty_mc.walkToNodeAsGhost({x: 139, y: 95});
   this.zone_mc.addEventForNode({node: {x: 139, y: 95}, owner: this, method: "stopDistraction", arg: null});
}
function showZone()
{
   this.playLight();
   this.zone_mc._visible = true;
}
function playLight()
{
   this.light_mc.play();
   _sfx.playSound(1);
}
function jumpToNode(node)
{
   stopSyncronization();
   this.zone_mc._visible = false;
   this.zone_mc.jumpToNode(node);
   this.zone_mc.grid_mc.moveToNode(this.bitty_mc, node);
   this.secondDoor.container_mc.continueDistraction();
}
function stopDistraction()
{
   this._btn.enabled = true;
   stopSyncronization();
   this.bitty_mc._visible = true;
   this.bitty_mc.setGuided(true);
   this.bitty_mc.isRunner = true;
   this.zone_mc.popupMng_mc.closeBlock();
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
   syncronization();
   this.bitty_mc._visible = false;
   this.funkey_mc._visible = true;
   this.funkey_mc.onEnterFrame = function()
   {
      this._parent.syncronization();
   };
}
function syncronization() /*: 5 */
{
   this.funkey_mc.container_mc.gotoAndStop(this.bitty_mc.container_mc._currentframe);
   var _loc2_ = {x: this.bitty_mc._x, y: this.bitty_mc._y};
   this.zone_mc.localToGlobal(_loc2_);
   this.globalToLocal(_loc2_);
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
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY", ""));
var secondDoor;
var _sfx;
setTimeout(this, "init", 10000);
