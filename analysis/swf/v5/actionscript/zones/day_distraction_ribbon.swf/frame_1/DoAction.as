function initIt()
{
   if(Math.random() * 5 <= 3)
   {
      this._btn.enabled = true;
      this._btn.addHint(zone_mc.message_cl.getMsgById("dis_ribbon_over"));
      sound_sfx = this.attachMovie("soundfx_mc","sound_sfx",this.getNextHighestDepth());
      sound_sfx.init("giant_ribbon");
      zone_mc.addSFXSound(sound_sfx);
      setBusy();
   }
   else
   {
      _btn.enabled = false;
      zone_mc.removeObjectByName("Coin Pile");
      this._visible = false;
   }
}
function clickOnIt()
{
   zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_ribbon_click"));
   var _loc3_ = {x:140,y:130};
   this.localToGlobal(_loc3_);
   var _loc2_ = zone_mc.grid_mc.getNodeAtCrd(_loc3_);
   if(_loc2_.x == bitty_mc.node.x && _loc2_.y == bitty_mc.node.y)
   {
      startDistraction();
   }
   else if(zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      bitty_mc.walkToNode(_loc2_);
      bitty_mc.addEvent({node:_loc2_,owner:this,method:"startDistraction",arg:null});
   }
}
function startDistraction()
{
   bitty_mc.addAction({name:"rotateTo",arg:"left_up"});
   bitty_mc.addAction({name:"setActive",arg:false});
   ribbon_mc.play();
   sound_sfx.playSound();
}
function stopDistraction()
{
   var _loc3_ = 134;
   var _loc2_;
   while(_loc3_ < 138)
   {
      _loc2_ = 81;
      while(_loc2_ < 85)
      {
         zone_mc.grid_mc.setNodeFree({x:_loc3_,y:_loc2_});
         _loc2_ = _loc2_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
   bitty_mc.setActive(true);
   this._visible = false;
   zone_mc.root.toolBar_mc.showMessage(zone_mc.message_cl.getMsgById("dis_ribbon_end"));
}
function setBusy()
{
   var _loc2_ = 134;
   var _loc1_;
   while(_loc2_ < 138)
   {
      _loc1_ = 81;
      while(_loc1_ < 85)
      {
         zone_mc.grid_mc.setNodeBusy({x:_loc2_,y:_loc1_});
         _loc1_ = _loc1_ + 1;
      }
      _loc2_ = _loc2_ + 1;
   }
}
var zone_mc = this._parent._parent;
var bitty_mc = zone_mc.bitty_mc;
var sound_sfx;
