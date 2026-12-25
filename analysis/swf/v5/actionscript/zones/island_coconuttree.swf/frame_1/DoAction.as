function initIt()
{
   this.attachMovie("soundfx_mc","coco_sfx",this.getNextHighestDepth());
   this.coco_sfx.init("coconut");
   zone_mc.addSFXSound(coco_sfx);
   this._btn.addHint(zone_mc.message_cl.getMsgById("dis_coco_over"));
}
function shakeTree()
{
   if(this._currentframe <= 2)
   {
      bitty_mc.setActive(false);
      this.play();
      if(blnShaken)
      {
         setTimeout(zone_mc.root.toolBar_mc,"showMessage",800,zone_mc.message_cl.getMsgById("dis_coco_dec"));
      }
      else if(!(pineappleOrd == shakeCnt && blnPineapple))
      {
         setTimeout(zone_mc.root.toolBar_mc,"showMessage",800,zone_mc.message_cl.getMsgById("dis_coco_ac"));
      }
   }
   if(!user.hasGem("island"))
   {
      if(!zone_mc.blnPineappleAsg && user.getXMLBridge("island").attributes.is_open == "1" && !user.hasPineapple())
      {
         assignPineapple();
      }
   }
}
function catchCoconut()
{
   zone_mc.changeMoney(1,"coconuts");
}
function assignPineapple()
{
   zone_mc.blnPineappleAsg = true;
   var _loc2_ = random(6);
   var _loc1_ = arrTrees[arrTrees.length - _loc2_ - 1].container_mc;
   _loc1_.blnShaken = false;
   _loc1_.coconutsCnt = _loc1_.coconutsCnt + 1;
   _loc1_.blnPineapple = true;
   _loc1_.pineappleOrd = random(coconutsCnt - shakeCnt) + shakeCnt;
   CLogger.trace("CoconutTree >> pinapple assigned to " + _loc1_._parent.treeName + " # " + _loc1_.pineappleOrd + "  treeNumb  " + _loc2_ + "   " + arrTrees);
}
function catchPineapple()
{
   user.setPineapple(true);
   zone_mc.popupMng_mc.openPopup("pinapple",zone_mc.message_cl.getMsgById("pineapple"),5);
}
function catchQuestItem()
{
   bQuestItem = false;
   if(questItemID != null)
   {
      zone_mc.awardItem(questItemID);
   }
}
function addQuestItem(id)
{
   if(bQuestItem)
   {
      return undefined;
   }
   bQuestItem = true;
   questItemID = id;
   blnShaken = false;
   coconutsCnt++;
   CLogger.trace("CoconutTree::addQuestItem: " + questItemID);
}
var zone_mc = this._parent._parent;
var user = zone_mc.user_cls;
var bitty_mc = zone_mc.bitty_mc;
var arrTrees = zone_mc.coconutTrees_arr;
var blnShaken = false;
var shakeCnt = 0;
var minCoconuts = 5;
var maxCoconuts = 7;
var coconutsCnt = random(maxCoconuts - minCoconuts + 1) + minCoconuts;
var blnPineapple = false;
var pineappleOrd = 0;
var bQuestItem = false;
var questItemID;
var bittyDirection = "right_up";
