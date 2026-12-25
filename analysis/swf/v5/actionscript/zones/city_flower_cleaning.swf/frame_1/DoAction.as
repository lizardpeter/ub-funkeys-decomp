function startCleaning(__url, __path, __level, __rotation, __dirt5_url)
{
   this.url_str = __url;
   this.path_str = __path;
   this.dLevel_num = __level;
   this.urlDirt5_str = __dirt5_url;
   this.bitty_mc.setActive(false);
   this.loadFunkey(this.funkey_mc,this,"onFunkeyLoad");
}
function endCleaning()
{
   this.funkey_mc.container_mc.removeMovieClip();
   this.funkey_mc.dirt_mc._visible = false;
   this.bitty_mc.rotate("right_up");
   this.bitty_mc.setActive(true);
   this.bitty_mc._visible = true;
   this.zone_mc.endCleaning(this._parent);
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
   __mc.container_mc.gotoAndStop("right_up");
   this.setDirtLevel(this.dLevel_num);
   this.flower_mc.play();
   zone_mc.bitty_mc._visible = false;
}
function setDirtLevel(__level)
{
   var _loc2_ = 1;
   var _loc3_;
   while(_loc2_ < 6)
   {
      _loc3_ = this.funkey_mc.dirt_mc["level" + _loc2_ + "_mc"];
      if(__level >= _loc2_)
      {
         if(_loc2_ != 5)
         {
            _loc3_._visible = true;
            _loc3_.play();
         }
      }
      else if(_loc2_ == 5 && this.dLevel_num == 5)
      {
         this.funkey_mc.container_mc.removeMovieClip();
         this.funkey_mc.createEmptyMovieClip("container_mc",1).loadMovie(path_str + url_str);
         this.funkey_mc.onEnterFrame = function()
         {
            if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
            {
               this.container_mc.gotoAndStop("right_up");
               delete this.onEnterFrame;
            }
         };
      }
      else
      {
         _loc3_._visible = false;
         _loc3_.gotoAndStop(1);
      }
      _loc2_ = _loc2_ + 1;
   }
   this.dLevel_num = __level;
}
var url_str;
var path_str;
var dLevel_num;
var urlDirt5_str;
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var flower_sfx = this.attachMovie("soundfx_mc","flower_sfx",this.getNextHighestDepth());
this.flower_sfx.init("cln4");
