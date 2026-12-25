function getPortalCrd(Void)
{
   var _loc1_ = {x:0,y:44};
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
   sObjectName = zone_mc.message_cl.getMsgById("portal",[zone_mc.message_cl.getMsgById("zn_" + this._parent.kind)]);
   _btn.addHint(sObjectName);
   _btn.onRelease = function()
   {
      clickOnObject();
   };
}
function clickOnObject(Void)
{
   if(!bitty_mc.isGuided)
   {
      return undefined;
   }
   var _loc2_ = grid_mc.getNodeAtCrd(getPortalCrd());
   if(grid_mc.isNodeFree(_loc2_))
   {
      bitty_mc.walkToNode(_loc2_);
      bitty_mc.addEvent({node:_loc2_,owner:this,method:"openingPortal",arg:[{funkey:bitty_mc}]});
   }
   else if(_loc2_.x == bitty_mc.node.x && _loc2_.y == bitty_mc.node.y)
   {
      openingPortal({funkey:bitty_mc});
   }
}
function openingPortal(oParams)
{
   playExit();
}
function enterZone(Void)
{
   CLogger.trace("RCEntrance::enterZone");
   var _loc2_ = grid_mc.getNodeAtCrd(getPortalCrd());
   zone_mc.bittyStartNode = _loc2_;
   zone_mc.jumpToNode(_loc2_);
   grid_mc.moveToNode(bitty_mc,_loc2_);
   this.bitty_mc._visible = false;
   this.pos_str = "left_up";
   this.bitty_mc.rotate("left_up");
   this.bitty_mc.setGuided(false);
   this.start_mc = this.moveToUp_mc;
   this.loadFunkey(this.start_mc.funkey_mc,this,"onFunkeyLoad");
   this.zone_mc.popupMng_mc.openBlock();
   playIt();
}
function stopEnter()
{
   CLogger.trace("RCEntrance::stopEnter");
   this.bitty_mc.rotate("left_up");
   this.bitty_mc._visible = true;
   this.bitty_mc.setGuided(true);
   this.moveToUp_mc.funkey_mc._visible = false;
   this.zone_mc.popupMng_mc.closeBlock();
   this.zone_mc.enterZone();
}
function playExit()
{
   CLogger.trace("RCEntrance::playExit: " + this.bitty_mc.data.id);
   this.bitty_id = this.bitty_mc.data.id;
   this.zone_mc.popupMng_mc.openBlock();
   this.pos_str = "right_down";
   this.bitty_mc.rotate("right_down");
   this.bitty_mc.setGuided(false);
   this.start_mc = this.moveToDown_mc;
   this.loadFunkey(this.start_mc.funkey_mc,this,"onFunkeyLoad");
}
function stopExit()
{
   CLogger.trace("RCEntrance::stopExit");
   this.zone_mc.popupMng_mc.closeBlock();
   zone_mc.openZone({id:this._parent.kind,to:this._parent.kind,from:zone_mc.sId,path:""});
}
function loadFunkey(__mc, __owner, __fun)
{
   CLogger.trace("RCEntrance::loadFunkey");
   var _loc3_ = this.path_str + (this.zone_mc.user_cls.getDirtLevel() != 5 ? this.bitty_mc.data.url : "dirt5.swf");
   if(bitty_mc.data.special == "0")
   {
      if(__mc.dirt_mc == null)
      {
         __mc.createEmptyMovieClip("dirt_mc",2).loadMovie(this.path_str + "dirt.swf");
      }
      __mc.dirt_mc._visible = false;
   }
   if(__mc.container_mc == null)
   {
      __mc.createEmptyMovieClip("container_mc",1).loadMovie(_loc3_);
   }
   __mc.owner = __owner;
   __mc.fun = __fun;
   __mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
      {
         this.dirt_mc._x = 29;
         this.dirt_mc._y = 52;
         this.dirt_mc._visible = true;
         this.owner[this.fun](this);
         delete this.onEnterFrame;
      }
   };
}
function onFunkeyLoad(__mc)
{
   CLogger.trace("RCEntrance::onFunkeyLoad");
   if(bitty_mc.data.special == "0")
   {
      this.setDirtLevel(this.zone_mc.user_cls.getDirtLevel(),__mc.dirt_mc);
   }
   this.bitty_mc._visible = false;
   this.start_mc.play();
   __mc.container_mc.gotoAndStop(this.pos_str);
   this.funkeyWalking(__mc.container_mc,this.pos_str);
}
function setDirtLevel(__level, __mc)
{
   CLogger.trace("RCEntrance::setDirtLevel");
   var _loc1_ = 1;
   while(_loc1_ < 6)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         if(__mc.container_mc["level" + _loc1_ + "_mc"] == null)
         {
            __mc.addDirt("dirt" + _loc1_ + "_id","level" + _loc1_ + "_mc",_loc1_);
         }
         __mc.container_mc["level" + _loc1_ + "_mc"].gotoAndStop(10);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function playIt()
{
   CLogger.trace("RCEntrance::playIt: ");
   this.activ_bln = true;
   var _loc2_ = 0;
   while(_loc2_ < 4)
   {
      this["mc_" + _loc2_.toString()].play();
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt()
{
   CLogger.trace("RCEntrance::stopIt: ");
   this.activ_bln = false;
   var _loc2_ = 0;
   while(_loc2_ < 4)
   {
      this["mc_" + _loc2_.toString()].gotoAndStop(1);
      _loc2_ = _loc2_ + 1;
   }
}
function funkeyWalking(__mc, __rotation)
{
   CLogger.trace("RCEntrance::funkeyWalking: " + __mc);
   __mc.gotoAndPlay(__rotation);
   __mc.cnt = 0;
   __mc.rot = __rotation;
   this.walk_mc = __mc;
   this.onEnterFrame = function()
   {
      if(this.walk_mc == null)
      {
         delete this.onEnterFrame;
      }
      if(this.walk_mc.cnt == 9)
      {
         this.walk_mc.cnt = 0;
         this.walk_mc.gotoAndPlay(this.walk_mc.rot);
      }
      else
      {
         this.walk_mc.cnt++;
      }
   };
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = zone_mc.grid_mc;
var bitty_id = "";
var url_str;
var path_str = zone_mc.PATH_BITTY;
var activ_bln = true;
var sObjectName;
var bStop = true;
stopIt();
