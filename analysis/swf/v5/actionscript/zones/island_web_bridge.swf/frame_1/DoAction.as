function activeBridge(__bln)
{
   this.active_bln = true;
   this._btn._visible = false;
   if(!__bln)
   {
      this.web_mc.gotoAndStop("end");
      gem_mc._visible = false;
   }
}
function startWebly()
{
   this.bitty_mc.rotate(this.position_str);
   this.start_mc.play();
}
function onSecondBridgePlay()
{
   this.bitty_mc.rotate(this.position_str);
   this.start_mc.play();
}
function endBridge()
{
   this.gem_mc._visible = false;
   this.cleaBusy();
   this.zone_mc.popupMng_mc.closeBlock();
   this.zone_mc.takeKey(this._parent);
   this.bitty_mc.rotate(this.position_str);
   this.bitty_mc.setGuided(true);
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
function initIt()
{
   _global.setTimeout(this,"setBusy",1000);
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = this._parent._parent.grid_mc;
var busy_arr = new Array({x:174,y:129},{x:175,y:129},{x:174,y:113},{x:175,y:113});
var cross1_sfx = this.attachMovie("soundfx_mc","cross1_sfx",this.getNextHighestDepth());
var cross2_sfx = this.attachMovie("soundfx_mc","cross2_sfx",this.getNextHighestDepth());
this.cross1_sfx.init("web_crossing_1");
this.cross2_sfx.init("web_crossing_2");
this.zone_mc.addSFXSound(this.cross1_sfx);
this.zone_mc.addSFXSound(this.cross2_sfx);
this._btn.addHint(this.zone_mc.message_cl.getMsgById("key_rollout"));
var active_bln = false;
if(this.zone_mc.user_cls.getActivityBridge(this.zone_mc.sId,this._parent.kind))
{
   this.activeBridge(false);
}
