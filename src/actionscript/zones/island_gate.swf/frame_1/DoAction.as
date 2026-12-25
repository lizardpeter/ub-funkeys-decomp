function initIt()
{
   _global.setTimeout(this, "init", 10000);
}
function init()
{
   this.attachMovie("soundfx_mc", "open_sfx", this.getNextHighestDepth());
   this.open_sfx.init("gate_open");
   zone_mc.addSFXSound(open_sfx);
   this.attachMovie("soundfx_mc", "key_sfx", this.getNextHighestDepth());
   this.key_sfx.init("place_key");
   zone_mc.addSFXSound(key_sfx);
   if(bridgesNode_xml.attributes.is_open == "1")
   {
      this.mcGate.gotoAndStop("open");
      for(_loc3_ = 1; _loc3_ <= 4; _loc3_++)
      {
         this["btn" + _loc3_]._visible = false;
      }
   }
   else
   {
      _loc4_ = bridgesNode_xml.childNodes.length;
      for(_loc3_ = 0; _loc3_ < _loc4_; _loc3_++)
      {
         _loc2_ = bridgesNode_xml.childNodes[_loc3_].attributes;
         if(_loc2_.used == "1" && _loc2_.value == "1")
         {
            this.mcGate.mcDoor["stone" + _loc2_.order].gotoAndStop(_loc2_.id);
            this["btn" + _loc2_.order].enabled = false;
            stoneAll_cnt++;
         }
      }
      for(_loc3_ = 0; _loc3_ < busy_arr.length; _loc3_++)
      {
         this.grid_mc.setNodeBusy(busy_arr[_loc3_], null, null, true);
      }
      mcGate.mcDoor.addHint(zone_mc.message_cl.getMsgById("dis_gate_over"));
   }
}
function startDistraction() /*: 9 */
{
   var _loc3_ = {x: 123, y: 43};
   for(var _loc2_ = 0; _loc2_ < busy_arr.length; _loc2_++)
   {
      this.grid_mc.setNodeFree(busy_arr[_loc2_], null, true);
   }
   bitty_mc.walkToNode(_loc3_);
   zone_mc.addEventForNode({node: _loc3_, owner: this, method: "stopDistraction", arg: []});
}
function stopDistraction(__n)
{
   this.zone_mc.popupMng_mc.closeBlock();
   this.bitty_mc.setGuided(true);
   this.zone_mc.popupMng_mc.openMilestonePopup("15", null, this.bitty_mc, "setActive", true);
}
function clickOnHole(obj, ordr)
{
   for(var _loc2_ = 0; _loc2_ < 4; _loc2_++)
   {
      _loc3_ = user.findBridge("island", arrStonesMC[_loc2_]);
      if(_loc3_.attributes.value == "1" && _loc3_.attributes.used == "0")
      {
         key_sfx.playSound(1);
         user.setStoneUsage("island", arrStonesMC[_loc2_], true, ordr);
         this.mcGate.mcDoor["stone" + ordr].gotoAndStop(arrStonesMC[_loc2_]);
         obj._visible = false;
         zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_gate_key"));
         stoneAll_cnt++;
         break;
      }
   }
   CLogger.trace("stoneAll_cnt = " + stoneAll_cnt);
   if(stoneAll_cnt < 4)
   {
      return;
   }
   open_sfx.playSound(1);
   this.zone_mc.popupMng_mc.openBlock();
   this.zone_mc.user_cls.setOpenGate(this.zone_mc.sId, true);
   this.zone_mc.henchmanStopHunting();
   this.mcGate.gotoAndPlay(2);
   for(_loc2_ = 1; _loc2_ <= 4; _loc2_++)
   {
      this["btn" + _loc2_]._visible = false;
   }
   zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_gate_nkey"));
}
function stopIt()
{
   for(var _loc3_ = 0; _loc3_ < 4; _loc3_++)
   {
      for(_loc2_ = 1; _loc2_ <= 4; _loc2_++)
      {
         this.mcGate.mcDoor["stone" + _loc2_ + "." + arrStonesMC[_loc3_]].gotoAndStop(1);
      }
   }
}
function playIt()
{
   for(var _loc3_ = 0; _loc3_ < 4; _loc3_++)
   {
      for(_loc2_ = 1; _loc2_ <= 4; _loc2_++)
      {
         this.mcGate.mcDoor["stone" + _loc2_ + "." + arrStonesMC[_loc3_]].gotoAndPlay(1);
      }
   }
}
var root_mc = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT", ""));
var zone_mc = this._parent._parent;
var grid_mc = zone_mc.grid_mc;
var bitty_mc = zone_mc.bitty_mc;
var user = zone_mc.user_cls;
var stoneAll_cnt = 0;
var busy_arr = new Array({x: 125, y: 70}, {x: 124, y: 70}, {x: 123, y: 70});
var arrStonesMC = new Array("bridge_184a", "bridge_185a", "bridge_186a", "bridge_187a");
this.bridgesNode_xml = user.getXMLBridge(zone_mc.sId);
