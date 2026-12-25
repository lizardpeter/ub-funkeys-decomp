function activeBridge(__bln)
{
   this.active_bln = true;
   this._btn._visible = false;
   if(!__bln)
   {
      this.lava_mc._visible = true;
      this.snowman_mc.gem_mc._visible = false;
      this.snowmanB_mc.gem_mc._visible = false;
   }
}
function startSnowman()
{
   this.bitty_mc.rotate(position_str);
   this.loadFunkey(this,"onFunkeyLoad");
}
function stopBridge()
{
   this.zone_mc.grid_mc.moveToNode(this.bitty_mc,this.endPos_node);
   this.bitty_mc.rotate(position_str);
   this.bitty_mc._visible = true;
   this.zone_mc.popupMng_mc.closeBlock();
   this.bitty_mc.setGuided(true);
   this.cleaBusy();
   this.activeBridge(false);
}
function setBusy()
{
   if(this.active_bln)
   {
      return undefined;
   }
   var _loc2_ = 0;
   while(_loc2_ < busy_arr.length)
   {
      this.grid_mc.setNodeBusy(busy_arr[_loc2_],null,null,true);
      _loc2_ = _loc2_ + 1;
   }
}
function cleaBusy()
{
   var _loc2_ = 0;
   while(_loc2_ < busy_arr.length)
   {
      this.grid_mc.setNodeFree(busy_arr[_loc2_],null,true);
      _loc2_ = _loc2_ + 1;
   }
}
function loadFunkey(__owner, __fun)
{
   var _loc3_;
   if(bitty_mc.nDirtLevel == 5)
   {
      _loc3_ = this.path_str + bitty_mc.sDirt5_url;
   }
   else
   {
      _loc3_ = this.path_str + bitty_mc.data.url;
   }
   var _loc2_ = this.start_mc.funkey_mc;
   if(_loc2_.container_mc == null)
   {
      _loc2_.createEmptyMovieClip("container_mc",1).loadMovie(_loc3_);
   }
   _loc2_.owner = __owner;
   _loc2_.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
      {
         this.container_mc.gotoAndStop(this.owner.position_str);
         this.owner[__fun](this);
         delete this.onEnterFrame;
      }
   };
}
function onFunkeyLoad()
{
   this.bitty_mc._visible = false;
   this.start_mc.play();
}
function initIt()
{
   _global.setTimeout(this,"setBusy",1000);
}
function playIt()
{
   this.loop_sfx.playSound(10000);
}
function stopIt()
{
   this.loop_sfx.stopSound();
}
var start_mc = this.snowman_mc;
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var url_str;
var path_str = String(utils.storages.CStaticStorage.getData("PATH_BITTY",""));
var grid_mc = this._parent._parent.grid_mc;
var busy_arr = new Array({x:157,y:126},{x:158,y:126},{x:159,y:126},{x:158,y:136},{x:159,y:136});
var loop_sfx = this.attachMovie("soundfx_mc","loop_sfx",this.getNextHighestDepth());
var crossing_sfx = this.attachMovie("soundfx_mc","crossing_sfx",this.getNextHighestDepth());
var conversion_sfx = this.attachMovie("soundfx_mc","conversion_sfx",this.getNextHighestDepth());
this.loop_sfx.init("lava_loop");
this.crossing_sfx.init("lava_crossing");
this.conversion_sfx.init("lava_conversion");
this.zone_mc.addSFXSound(this.loop_sfx);
this.zone_mc.addSFXSound(this.crossing_sfx);
this.zone_mc.addSFXSound(this.conversion_sfx);
this._btn.addHint(this.zone_mc.message_cl.getMsgById("key_rollout"));
var active_bln = false;
this.lava_mc._visible = false;
if(this.zone_mc.user_cls.getActivityBridge(this.zone_mc.sId,this._parent.kind))
{
   this.activeBridge(false);
}
