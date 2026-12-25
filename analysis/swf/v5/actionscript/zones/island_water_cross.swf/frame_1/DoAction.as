function activeBridge(__bln)
{
   this.active_bln = true;
   this._btn._visible = false;
   if(__bln)
   {
      this.fish_mc.gotoAndStop(1);
   }
   else
   {
      this.pir_mc.gotoAndStop(1);
      this.pir_mc._bln = true;
      gem_mc._visible = false;
   }
}
function playAnimation()
{
   this.bitty_mc.rotate(position_str);
   this.start_mc.play();
}
function setKeyVisible()
{
   this.cleaBusy();
   this.zone_mc.popupMng_mc.closeBlock();
   this.gem_mc._visible = false;
   this.zone_mc.takeKey(this._parent);
   this.bitty_mc.setGuided(true);
   this.bitty_mc.setActive(true);
}
function startBridge(__label)
{
   if(__label == "start")
   {
      this.cross_sfx.playSound(1);
      this.pir_mc._bln = true;
      this.fish_mc.gotoAndPlay(__label);
   }
   else
   {
      this.fish_mc.gotoAndStop(__label);
   }
}
function setBusy()
{
   CLogger.trace("set busy = " + this.active_bln);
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
   CLogger.trace("clear busy");
   var _loc2_ = 0;
   while(_loc2_ < busy_arr.length)
   {
      this.grid_mc.setNodeFree(busy_arr[_loc2_],null,true);
      _loc2_ = _loc2_ + 1;
   }
}
function playIt()
{
   if(this.active_bln)
   {
      this.fish_mc.gotoAndStop("bridge");
      this.fish_sfx.playSound(10000);
      this.stream_sfx.playSound(10000);
   }
   else
   {
      this.pir_mc.play();
   }
   this.stream_sfx.playSound(10000);
}
function stopIt()
{
   this.fish_mc.gotoAndStop(1);
   this.pir_mc.stop();
   this.fish_sfx.stopSound();
   this.stream_sfx.stopSound();
}
function initIt()
{
   _global.setTimeout(this,"setBusy",1000);
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var grid_mc = this._parent._parent.grid_mc;
var busy_arr = new Array({x:144,y:168},{x:143,y:157});
var event_arr = new Array({x:159,y:130},{x:158,y:131},{x:157,y:130},{x:158,y:129});
var fish_sfx = this.attachMovie("soundfx_mc","fish_sfx",this.getNextHighestDepth());
var cross_sfx = this.attachMovie("soundfx_mc","cross_sfx",this.getNextHighestDepth());
var stream_sfx = this.attachMovie("soundfx_mc","stream_sfx",this.getNextHighestDepth());
var scattering_sfx = this.attachMovie("soundfx_mc","scattering_sfx",this.getNextHighestDepth());
this.fish_sfx.init("fish",false);
this.stream_sfx.init("fish_stream");
this.cross_sfx.init("fish_crossing");
this.scattering_sfx.init("fish_scattering");
this.zone_mc.addSFXSound(this.fish_sfx);
this.zone_mc.addSFXSound(this.cross_sfx);
this.zone_mc.addSFXSound(this.stream_sfx);
this.zone_mc.addSFXSound(this.scattering_sfx);
this._btn.addHint(this.zone_mc.message_cl.getMsgById("key_rollout"));
var active_bln = false;
if(this.zone_mc.user_cls.getActivityBridge(this.zone_mc.sId,this._parent.kind))
{
   this.activeBridge(false);
}
