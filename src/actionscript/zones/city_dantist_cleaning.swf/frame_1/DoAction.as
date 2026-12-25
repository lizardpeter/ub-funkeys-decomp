function startCleaning(__url, __path, __level, __rotation, __dirt5_url) /*: 6 4 3 2 0 5 */
{
   this.url_str = __url;
   this.path_str = __path;
   this.dLevel_num = __level;
   this.urlDirt5_str = __dirt5_url;
   this.bitty_mc.setActive(false);
   this.loadFunkey(this.building_mc.funkeyD_mc, this, "onFunkeyLoad");
}
function endCleaning() /*: 6 */
{
   var _loc2_ = {x: 247, y: 321};
   this.localToGlobal(_loc2_);
   var _loc3_ = this.zone_mc.grid_mc.getNodeAtCrd(_loc2_);
   this.zone_mc.grid_mc.moveToNode(this.bitty_mc, _loc3_);
   this.bitty_mc.rotate("right_down");
   this.bitty_mc.setActive(true);
   this.bitty_mc._visible = true;
   this.zone_mc.endCleaning(this._parent);
}
function loadFunkey(__mc, __owner, __fun)
{
   var _loc3_ = this.path_str + (this.dLevel_num == 5 ? this.urlDirt5_str : url_str);
   if(__mc.container_mc == null)
   {
      __mc.createEmptyMovieClip("container_mc", 1).loadMovie(_loc3_);
   }
   __mc.owner = __owner;
   __mc.fun = __fun;
   if(__mc.dirt_mc == null)
   {
      __mc.createEmptyMovieClip("dirt_mc", 2).loadMovie(this.path_str + "dirt.swf");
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
   this.setDirtLevel(this.dLevel_num, __mc.dirt_mc);
   this.building_mc.play();
   this.funkeyWalking(__mc.container_mc, "left_up");
   zone_mc.bitty_mc._visible = false;
}
function clnFunkeyLoad(__mc)
{
   this.setDirtLevel(this.dLevel_num, __mc.dirt_mc);
   this.funkeyWalking(__mc.container_mc, "right_down");
}
function setDirtLevel(__level, __mc)
{
   for(var _loc1_ = 1; _loc1_ < 6; _loc1_++)
   {
      if(__level >= _loc1_ && _loc1_ != 5)
      {
         _loc2_ = __mc["level" + _loc1_ + "_mc"];
         _loc2_._visible = true;
         _loc2_.play();
      }
   }
}
function funkeyWalking(__mc, __rotation)
{
   __mc.gotoAndPlay(__rotation);
   __mc.cnt = 0;
   __mc.rot = __rotation;
   this.walk_mc = __mc;
   this.cnt = 0;
   this.onEnterFrame = function()
   {
      if(this.cnt == 5)
      {
         delete this.onEnterFrame;
      }
      if(this.walk_mc.cnt == 9)
      {
         this.walk_mc.cnt = 0;
         this.walk_mc.gotoAndPlay(this.walk_mc.rot);
         this.cnt++;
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
var dentist_sfx = this.attachMovie("soundfx_mc", "dentist_sfx", this.getNextHighestDepth());
this.dentist_sfx.init("cln3");
