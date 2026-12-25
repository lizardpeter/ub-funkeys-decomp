function startCleaning(__url, __path, __level, __rotation, __dirt5_url)
{
   this.url_str = __url;
   this.path_str = __path;
   this.dLevel_num = __level;
   this.urlDirt5_str = __dirt5_url;
   this.bitty_mc.setActive(false);
   this.loadFunkey(this.funkey_mc,this);
}
function endCleaning()
{
   this.funkey_mc.container_mc.removeMovieClip();
   this.funkey_mc.dirt_mc.removeMovieClip();
   this.bitty_mc.setActive(true);
   this.bitty_mc._visible = true;
   zone_mc.endCleaning(this._parent);
}
function loadFunkey(__mc, __owner)
{
   var _loc3_ = this.path_str + (this.dLevel_num != 5 ? url_str : this.urlDirt5_str);
   if(__mc.container_mc == null)
   {
      __mc.createEmptyMovieClip("container_mc",1).loadMovie(_loc3_);
   }
   if(__mc.dirt_mc == null)
   {
      __mc.createEmptyMovieClip("dirt_mc",2).loadMovie(this.path_str + "dirt.swf");
   }
   __mc.dirt_mc._visible = false;
   __mc.owner = __owner;
   __mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0 && this.dirt_mc.getBytesLoaded() >= this.dirt_mc.getBytesTotal() && this.dirt_mc._width > 0)
      {
         this.dirt_mc._x = 29;
         this.dirt_mc._y = 52;
         this.dirt_mc._visible = true;
         this.owner.onFunkeyLoad();
         delete this.onEnterFrame;
      }
   };
}
function onFunkeyLoad()
{
   funkey_mc.container_mc.gotoAndStop(zone_mc.bitty_mc.sAniLable);
   zone_mc.bitty_mc._visible = false;
   this.mcAboveActions.play();
   this.mcUnderActions.play();
   steam_sfx.playSound(1);
   this.setDirtLevel(this.dLevel_num,false);
}
function setDirtLevel(__level, blnCleaned)
{
   var _loc2_ = 2;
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
      else if(_loc2_ != 5)
      {
         _loc3_._visible = false;
         _loc3_.stop();
      }
      _loc2_ = _loc2_ + 1;
   }
   if(this.dLevel_num == 4 && blnCleaned)
   {
      this.funkey_mc.container_mc.removeMovieClip();
      this.funkey_mc.createEmptyMovieClip("container_mc",1).loadMovie(path_str + url_str);
      this.funkey_mc.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this.container_mc.gotoAndStop(bitty_mc.sAniLable);
            delete this.onEnterFrame;
         }
      };
   }
}
var url_str;
var path_str;
var dLevel_num;
var urlDirt5_str;
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
this.attachMovie("soundfx_mc","steam_sfx",this.getNextHighestDepth());
this.steam_sfx.init("cln6");
zone_mc.addSFXSound(steam_sfx);
