function onReleaseBtn()
{
   var _loc2_ = {x:85,y:260};
   localToGlobal(_loc2_);
   this.zone_mc.clickOnObject(this._parent,_loc2_);
}
function addNewElectrod(__num)
{
   var _loc3_ = this.user_cls.getRemovedObjectCount(zone_mc.sId,this._parent.type,"fteller_item");
   var _loc2_;
   if(_loc3_ == 4)
   {
      _loc2_ = this.zone_mc.message_cl.getMsgById("dis_fteller_over");
      this.hintMes = _loc2_;
      this._btn.addHint(_loc2_);
   }
   if(!this.active_bln)
   {
      return undefined;
   }
   this.electro_mc.electrodCnt_num = __num;
   this.electro_mc.play();
}
function startTeller(__cnt)
{
   var _loc2_;
   var _loc7_;
   var _loc3_;
   var _loc4_;
   var _loc5_;
   var _loc6_;
   if(__cnt == 4)
   {
      _loc2_ = this.user_cls.getDistraction("fteller").attributes.time;
      _loc7_ = _loc2_ != null ? Number(_loc2_) : 0;
      _loc3_ = Number(this.zone_mc.objDataSet.getSettings("fteller_timeout"));
      _loc4_ = this.user_cls.getTimeAsMinutes(new Date());
      if(_loc2_ != null && _loc7_ + _loc3_ > _loc4_)
      {
         _loc5_ = this.zone_mc.message_cl.getMsgById("dis_fteller_ad_time");
         this.zone_mc.root.toolBar_mc.showMessage(_loc5_);
         return undefined;
      }
      _loc5_ = this.zone_mc.message_cl.getMsgById("dis_fteller_over");
      this.zone_mc.root.toolBar_mc.showMessage(_loc5_);
      this.user_cls.setDistraction("fteller");
      this.zone_mc.popupMng_mc.openCleverDistractionPopup("fteller");
      this.zone_mc.bitty_mc.setActive(false);
      if(this.zone_mc.henchmen_array.length > 0)
      {
         this.zone_mc.henchmanStopHunting();
      }
      this.electro_mc.gotoAndStop("eyes");
   }
   else
   {
      _loc6_ = this.zone_mc.message_cl.getMsgById("dis_fteller_ad");
      this.zone_mc.root.toolBar_mc.showMessage(_loc6_);
   }
}
function endTeller()
{
   this.electro_mc.gotoAndStop("f4");
   this.zone_mc.henchmanContinueHunting();
}
function init()
{
   var _loc2_ = this.user_cls.getRemovedObjectCount(zone_mc.sId,this._parent.type,"fteller_item");
   this.addNewElectrod(_loc2_);
}
function playIt()
{
   this.active_bln = true;
   this.electro_mc.electrodCnt_num = this.user_cls.getRemovedObjectCount(zone_mc.sId,this._parent.type,"fteller_item");
   this.electro_mc.gotoAndStop("f" + this.electro_mc.electrodCnt_num.toString());
   this.loop_sfx.playSound(10000);
}
function stopIt()
{
   CLogger.trace("stopIt ()");
   this.active_bln = false;
   this.electro_mc.gotoAndStop(1);
   this.loop_sfx.stopSound();
}
function playSound(__mc, __time)
{
   CLogger.trace("playSound = " + this.active_bln);
   if(!this.active_bln)
   {
      return undefined;
   }
   this[__mc].playSound(__time);
}
var zone_mc = this._parent._parent;
var user_cls = this.zone_mc.user_cls;
var popupMng_mc = this.zone_mc.popupMng_mc;
var active_bln = false;
this.electro_mc.electrodCnt_num = 0;
this.electro_mc.stop();
this.attachMovie("soundfx_mc","add_sfx",this.getNextHighestDepth()).init("fteller_add_item");
this.attachMovie("soundfx_mc","single_sfx",this.getNextHighestDepth()).init("fteller_electricity_single");
this.attachMovie("soundfx_mc","open_sfx",this.getNextHighestDepth()).init("fteller_open");
this.attachMovie("soundfx_mc","close_sfx",this.getNextHighestDepth()).init("fteller_close");
this.attachMovie("soundfx_mc","read_sfx",this.getNextHighestDepth()).init("fteller_read");
var loop_sfx = this.attachMovie("soundfx_mc","fteller_electricity_loop_sfx",this.getNextHighestDepth());
this.loop_sfx.init("fteller_electricity_loop");
this._parent._parent.addSFXSound(this.loop_sfx);
_global.setTimeout(this,"init",2000);
