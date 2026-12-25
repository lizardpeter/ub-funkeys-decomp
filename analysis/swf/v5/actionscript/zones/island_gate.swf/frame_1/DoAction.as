function initIt()
{
   _global.setTimeout(this,"init",10000);
}
function init()
{
   this.attachMovie("soundfx_mc","open_sfx",this.getNextHighestDepth());
   this.open_sfx.init("gate_open");
   zone_mc.addSFXSound(open_sfx);
   this.attachMovie("soundfx_mc","key_sfx",this.getNextHighestDepth());
   this.key_sfx.init("place_key");
   zone_mc.addSFXSound(key_sfx);
   var _loc3_;
   var _loc4_;
   var _loc2_;
   if(bridgesNode_xml.attributes.is_open == "1")
   {
      this.mcGate.gotoAndStop("open");
      _loc3_ = 1;
      while(_loc3_ <= 4)
      {
         this["btn" + _loc3_]._visible = false;
         _loc3_ = _loc3_ + 1;
      }
   }
   else
   {
      _loc4_ = bridgesNode_xml.childNodes.length;
      _loc3_ = 0;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = bridgesNode_xml.childNodes[_loc3_].attributes;
         if(_loc2_.used == "1" && _loc2_.value == "1")
         {
            this.mcGate.mcDoor["stone" + _loc2_.order].gotoAndStop(_loc2_.id);
            this["btn" + _loc2_.order].enabled = false;
            stoneAll_cnt++;
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc3_ = 0;
      while(_loc3_ < busy_arr.length)
      {
         this.grid_mc.setNodeBusy(busy_arr[_loc3_],null,null,true);
         _loc3_ = _loc3_ + 1;
      }
      mcGate.mcDoor.addHint(zone_mc.message_cl.getMsgById("dis_gate_over"));
   }
}
function startDistraction()
{
   var _loc3_ = {x:123,y:43};
   var _loc2_ = 0;
   while(_loc2_ < busy_arr.length)
   {
      this.grid_mc.setNodeFree(busy_arr[_loc2_],null,true);
      _loc2_ = _loc2_ + 1;
   }
   bitty_mc.walkToNode(_loc3_);
   zone_mc.addEventForNode({node:_loc3_,owner:this,method:"stopDistraction",arg:[]});
}
function stopDistraction(__n)
{
   this.zone_mc.popupMng_mc.closeBlock();
   this.bitty_mc.setGuided(true);
   this.zone_mc.popupMng_mc.openMilestonePopup("15",null,this.bitty_mc,"setActive",true);
}
function clickOnHole(obj, ordr)
{
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < 4)
   {
      _loc3_ = user.findBridge("island",arrStonesMC[_loc2_]);
      if(_loc3_.attributes.value == "1" && _loc3_.attributes.used == "0")
      {
         key_sfx.playSound(1);
         user.setStoneUsage("island",arrStonesMC[_loc2_],true,ordr);
         this.mcGate.mcDoor["stone" + ordr].gotoAndStop(arrStonesMC[_loc2_]);
         obj._visible = false;
         zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_gate_key"));
         stoneAll_cnt++;
         break;
      }
      _loc2_ = _loc2_ + 1;
   }
   CLogger.trace("stoneAll_cnt = " + stoneAll_cnt);
   if(stoneAll_cnt < 4)
   {
      return undefined;
   }
   open_sfx.playSound(1);
   this.zone_mc.popupMng_mc.openBlock();
   this.zone_mc.user_cls.setOpenGate(this.zone_mc.sId,true);
   this.zone_mc.henchmanStopHunting();
   this.mcGate.gotoAndPlay(2);
   _loc2_ = 1;
   while(_loc2_ <= 4)
   {
      this["btn" + _loc2_]._visible = false;
      _loc2_ = _loc2_ + 1;
   }
   zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_gate_nkey"));
}
function stopIt()
{
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < 4)
   {
      _loc2_ = 1;
      while(_loc2_ <= 4)
      {
         this.mcGate.mcDoor["stone" + _loc2_ + "." + arrStonesMC[_loc3_]].gotoAndStop(1);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function playIt()
{
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < 4)
   {
      _loc2_ = 1;
      while(_loc2_ <= 4)
      {
         this.mcGate.mcDoor["stone" + _loc2_ + "." + arrStonesMC[_loc3_]].gotoAndPlay(1);
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
}
var root_mc = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
var zone_mc = this._parent._parent;
var grid_mc = zone_mc.grid_mc;
var bitty_mc = zone_mc.bitty_mc;
var user = zone_mc.user_cls;
var stoneAll_cnt = 0;
var busy_arr = new Array({x:125,y:70},{x:124,y:70},{x:123,y:70});
var arrStonesMC = new Array("bridge_184a","bridge_185a","bridge_186a","bridge_187a");
this.bridgesNode_xml = user.getXMLBridge(zone_mc.sId);
