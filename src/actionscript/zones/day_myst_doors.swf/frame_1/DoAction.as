function init()
{
   var _loc2_ = this.zone_mc.message_cl.getMsgById("myst_doors");
   this.door1_btn.addHint(_loc2_);
   this.door2_btn.addHint(_loc2_);
}
function clickOnDoor(__door) /*: 10 3 */
{
   CLogger.trace("Myst_Door:clickOnDoor: " + __door);
   var _loc2_ = __door == "leftDoor" ? this.zone_mc.grid_mc.getNodeAt({x: 86, y: 69}) : this.zone_mc.grid_mc.getNodeAt({x: 88, y: 69});
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.startDistraction(__door);
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "startDistraction", arg: [__door]});
   }
}
function startDistraction(__door)
{
   CLogger.trace("Myst_Door:startDistraction: " + __door);
   if(__door == null || __door == "")
   {
      return;
   }
   CLogger.trace("+++ Myst_Door: " + this.bitty_mc.node.x + ":" + this.bitty_mc.node.y + "  " + this.bitty_mc.getDepth());
   this.door1_btn.enabled = this.door2_btn.enabled = false;
   this.zone_mc.popupMng_mc.openBlock();
   loadFunkey();
   this[__door]();
}
function leftDoor() /*: 8 */
{
   CLogger.trace("Myst_Door:leftDoor: ");
   this.door1_mc.gotoAndPlay("open");
   this.zone_mc.grid_mc.setNodeFree(this.bitty_mc.node);
   this.bitty_mc.walkToNodeAsGhost({x: 81, y: 64});
   this.zone_mc.addEventForNode({node: {x: 81, y: 64}, owner: this, method: "jumpToNode", arg: ["left"]});
   this.zone_mc.addEventForNode({node: {x: 88, y: 69}, owner: this, method: "stopDistraction", arg: null});
}
function rightDoor() /*: 8 */
{
   CLogger.trace("Myst_Door:rightDoor: ");
   this.door2_mc.gotoAndPlay("open");
   this.zone_mc.grid_mc.setNodeFree(this.bitty_mc.node);
   this.bitty_mc.walkToNodeAsGhost({x: 88, y: 65});
   this.zone_mc.addEventForNode({node: {x: 88, y: 65}, owner: this, method: "jumpToNode", arg: ["right"]});
   this.zone_mc.addEventForNode({node: {x: 86, y: 69}, owner: this, method: "stopDistraction", arg: null});
}
function openDoor(__door)
{
   CLogger.trace("Myst_Door:openDoor: " + __door);
   if(__door != null)
   {
      __door.gotoAndPlay("open");
   }
}
function closeDoor(__door)
{
   CLogger.trace("Myst_Door:closeDoor: " + __door);
   if(__door != null)
   {
      __door.gotoAndPlay("close");
   }
}
function jumpToNode(__door) /*: 7 4 */
{
   CLogger.trace("Myst_Door:jumpToNode: " + __door);
   if(__door == "left")
   {
      _loc2_ = {x: 88, y: 65};
      _loc3_ = {x: 88, y: 69};
      this.closeDoor(this.door1_mc);
      this.openDoor(this.door2_mc);
   }
   else if(__door == "right")
   {
      _loc2_ = {x: 81, y: 64};
      _loc3_ = {x: 86, y: 69};
      this.closeDoor(this.door2_mc);
      this.openDoor(this.door1_mc);
   }
   else
   {
      return;
   }
   this.zone_mc.jumpToNode(_loc2_);
   this.zone_mc.grid_mc.moveToNode(this.bitty_mc, _loc2_);
   this.bitty_mc.walkToNodeAsGhost(_loc3_);
}
function stopDistraction()
{
   CLogger.trace("Myst_Door:stopDistraction: ");
   if(this.door1_mc._currentframe != 1)
   {
      this.door1_mc.gotoAndPlay("close");
   }
   if(this.door2_mc._currentframe != 1)
   {
      this.door2_mc.gotoAndPlay("close");
   }
   this.funkey_mc.onEnterFrame = null;
   this.funkey_mc.container_mc.removeMovieClip();
   this.funkey_mc.dirt_mc.removeMovieClip();
   this.funkey_mc._visible = false;
   this.bitty_mc._visible = true;
   this.bitty_mc.setGuided(true);
   this.bitty_mc.isRunner = true;
   this.door1_btn.enabled = true;
   this.door2_btn.enabled = true;
   this.zone_mc.popupMng_mc.closeBlock();
   CLogger.trace("*** Myst_Door: " + this.bitty_mc.node.x + ":" + this.bitty_mc.node.y + "  " + this.bitty_mc.getDepth());
}
function setTmpFocus()
{
   this.root_mc.cteateTempFocus();
}
function loadFunkey()
{
   var _loc2_ = this.path_str + (this.zone_mc.user_cls.getDirtLevel() == 5 ? bitty_mc.sDirt5_url : bitty_mc.data.url);
   CLogger.trace("Myst_Door:loadFunkey: " + _loc2_);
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
   CLogger.trace("Myst_Door:onFunkeyLoad: ");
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
function setDirtLevel(__level, __mc)
{
   CLogger.trace("Myst_Door:setDirtLevel: " + __level);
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
setTimeout(this, "init", 10000);
