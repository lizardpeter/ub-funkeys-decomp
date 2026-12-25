function playEnter()
{
   this.bitty_mc._visible = false;
   this.pos_str = "right_up";
   this.bitty_mc.rotate("right_up");
   this.bitty_mc.setGuided(false);
   this.start_mc = this.moveToUp_mc;
   this.loadFunkey(this.start_mc.funkey_mc,this,"onFunkeyLoad");
}
function stopEnter()
{
   this.bitty_mc.rotate("right_up");
   this.bitty_mc._visible = true;
   this.bitty_mc.setGuided(true);
   this.moveToUp_mc.funkey_mc._visible = false;
}
function playExit()
{
   this.pos_str = "left_down";
   this.bitty_mc.rotate("left_down");
   this.bitty_mc.setGuided(false);
   this.start_mc = this.moveToDown_mc;
   this.loadFunkey(this.start_mc.funkey_mc,this,"onFunkeyLoad");
}
function stopExit()
{
   this.zone_mc.leaveRoom();
}
function loadFunkey(__mc, __owner, __fun)
{
   var _loc3_ = this.path_str + (this.zone_mc.user_cls.getDirtLevel() != 5 ? bitty_mc.data.url : "dirt5.swf");
   if(__mc.container_mc == null)
   {
      __mc.createEmptyMovieClip("container_mc",1).loadMovie(_loc3_);
   }
   __mc.owner = __owner;
   __mc.fun = __fun;
   if(__mc.dirt_mc == null)
   {
      __mc.createEmptyMovieClip("dirt_mc",2).loadMovie(this.path_str + "dirt.swf");
   }
   __mc.dirt_mc._visible = false;
   __mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0 && this.dirt_mc.getBytesLoaded() >= this.dirt_mc.getBytesTotal() && this.dirt_mc._width > 0)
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
   if(bitty_mc.data.special == "0")
   {
      this.setDirtLevel(this.zone_mc.user_cls.getDirtLevel(),__mc.dirt_mc);
   }
   this.bitty_mc._visible = false;
   this.start_mc.play();
   __mc.container_mc.gotoAndStop(this.pos_str);
}
function setDirtLevel(__level, __mc)
{
   var _loc1_ = 1;
   while(_loc1_ < 6)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         CLogger.trace("con = " + __mc.dirt_mc.container_mc);
         if(__mc.container_mc["level" + _loc1_ + "_mc"] == null)
         {
            __mc.addDirt("dirt" + _loc1_ + "_id","level" + _loc1_ + "_mc",_loc1_);
         }
         CLogger.trace("con 1 = " + __mc.container_mc["level" + _loc1_ + "_mc"]);
         __mc.container_mc["level" + _loc1_ + "_mc"].gotoAndStop(10);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function playIt()
{
   var _loc2_ = 0;
   while(_loc2_ < 11)
   {
      this["mc_" + _loc2_.toString()].play();
      _loc2_ = _loc2_ + 1;
   }
   this.wateranime_1.playSound(10000);
}
function stopIt()
{
   var _loc2_ = 0;
   while(_loc2_ < 11)
   {
      this["mc_" + _loc2_.toString()].stop();
      _loc2_ = _loc2_ + 1;
   }
   this.wateranime_1.stopSound();
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var url_str;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
var grid_mc = this._parent._parent.grid_mc;
var wateranime_1 = this.attachMovie("soundfx_mc","wateranime_1",this.getNextHighestDepth());
this.wateranime_1.init("running_water",false);
this._parent._parent.addSFXSound(this.wateranime_1);
var active_bln = false;
_global.setTimeout(this,"playEnter",7000);
