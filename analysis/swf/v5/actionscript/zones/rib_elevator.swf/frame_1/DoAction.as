function setTmpFocus()
{
   this.root_mc.cteateTempFocus();
}
function playElevator()
{
   this.doorTop_btn.enabled = false;
   this.doorBot_btn.enabled = false;
   this.bitty_mc.setGuided(false);
   this.zone_mc.popupMng_mc.openBlock();
   this[this.target_str]();
}
function playBottom()
{
   this.pos_str = "right_up";
   this.bitty_mc.rotate("right_up");
   this.doorBot_mc.play();
}
function playTop()
{
   this.pos_str = "right_up";
   this.bitty_mc.rotate("right_up");
   this.doorTop_mc.play();
}
function stopElevator(__type)
{
   if(__type == "bot")
   {
      this.doorBot_mc.gotoAndStop(1);
      this.doorBotS_mc.gotoAndStop(1);
      this.doorTop_mc.gotoAndStop(25);
      this.doorTopS_mc.gotoAndStop(25);
      this.doorTop_mc.funkey_mc.container_mc.removeMovieClip();
   }
   else
   {
      this.doorTop_mc.gotoAndStop(1);
      this.doorTopS_mc.gotoAndStop(1);
      this.doorBot_mc.gotoAndStop(25);
      this.doorBotS_mc.gotoAndStop(25);
      this.doorBot_mc.funkey_mc.container_mc.removeMovieClip();
   }
   this.bitty_mc.setGuided(true);
   this.bitty_mc.isRunner = true;
   this.doorTop_btn.enabled = true;
   this.doorBot_btn.enabled = true;
   this.zone_mc.popupMng_mc.closeBlock();
}
function playBitty()
{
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
   __mc._visible = false;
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
   __mc.container_mc.gotoAndStop("stop");
}
function setDirtLevel(__level, __mc)
{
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
}
function stopIt()
{
}
var root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var url_str;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
var grid_mc = this._parent._parent.grid_mc;
var target_str = "";
var active_bln = false;
this.doorBot_mc.gotoAndStop(25);
this.doorBotS_mc.gotoAndStop(25);
var liftOpen_sfx = this.attachMovie("soundfx_mc","liftOpen_sfx",this.getNextHighestDepth());
var liftMove_sfx = this.attachMovie("soundfx_mc","liftMove_sfx",this.getNextHighestDepth());
var liftClose_sfx = this.attachMovie("soundfx_mc","liftClose_sfx",this.getNextHighestDepth());
this.liftOpen_sfx.init("rib_el_open");
this.liftMove_sfx.init("rib_el_move");
this.liftClose_sfx.init("rib_el_close");
this.zone_mc.addSFXSound(this.liftOpen_sfx);
this.zone_mc.addSFXSound(this.liftMove_sfx);
this.zone_mc.addSFXSound(this.liftClose_sfx);
