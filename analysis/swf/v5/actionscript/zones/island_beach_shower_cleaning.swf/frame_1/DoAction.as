function startCleaning(__url, __path, __level, __rotation, __dirt5_url)
{
   this.url_str = __url;
   this.path_str = __path;
   this.dLevel_num = __level;
   this.urlDirt5_str = __dirt5_url;
   this.bitty_mc.setActive(false);
   this.loadFunkey(this.building_mc.funkey_mc,this,"onFunkeyLoad");
}
function endCleaning()
{
   this.bitty_mc.setActive(true);
   this.bitty_mc._visible = true;
   zone_mc.endCleaning(this._parent);
}
function loadFunkey(__mc, __owner, __fun)
{
   var _loc3_ = this.path_str + (this.dLevel_num != 5 ? url_str : this.urlDirt5_str);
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
   this.setDirtLevel(this.dLevel_num,__mc.dirt_mc);
   this.building_mc.play();
   setTimeout(shower_sfx,"playSound",800,1);
   this.funkeyWalking(__mc.container_mc,"right_up");
   zone_mc.bitty_mc._visible = false;
   this.bitty_mc.setActive(true);
   this.bitty_mc.rotate("left_down");
   this.bitty_mc.setActive(false);
}
function clnFunkeyLoad(__mc)
{
   this.setDirtLevel(this.dLevel_num,__mc.dirt_mc);
   __mc.container_mc.gotoAndStop("left_down");
}
function setDirtLevel(__level, __mc)
{
   var _loc1_ = 2;
   var _loc2_;
   while(_loc1_ < 6)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         _loc2_ = __mc["level" + _loc1_ + "_mc"];
         _loc2_._visible = true;
         _loc2_.play();
      }
      _loc1_ = _loc1_ + 1;
   }
}
function funkeyWalking(__mc, __rotation)
{
   __mc.gotoAndPlay(__rotation);
   __mc.cnt = 0;
   __mc.rot = __rotation;
   this.walk_mc = __mc;
   this.onEnterFrame = function()
   {
      if(this.walk_mc.cnt == 9)
      {
         this.walk_mc.cnt = 0;
         this.walk_mc.stop();
         delete this.onEnterFrame;
      }
      else
      {
         this.walk_mc.cnt++;
      }
   };
}
var url_str;
var path_str;
var dLevel_num;
var urlDirt5_str;
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
this.attachMovie("soundfx_mc","shower_sfx",this.getNextHighestDepth());
this.shower_sfx.init("cln8");
zone_mc.addSFXSound(shower_sfx);
