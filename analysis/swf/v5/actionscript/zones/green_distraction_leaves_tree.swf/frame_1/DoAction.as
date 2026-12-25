function initIt()
{
   this.tree_mc._btn.addHint(this.zone_mc.message_cl.getMsgById("dis_ftree_over"));
   this.zoneLeavels_mc = this.zone_mc.getActiveObjectByParams("distraction","leaves_" + kind.substr(kind.length - 1,1))[0].container_mc;
   var _loc2_ = {x:93,y:239};
   this.localToGlobal(_loc2_);
   this.node = this.grid_mc.getNodeAtCrd(_loc2_);
}
function clickOnObject()
{
   this.click_sfx.playSound(1);
   var _loc3_;
   var _loc2_;
   if(Math.abs(this.bitty_mc.node.x - this.node.x) <= 1 && Math.abs(this.bitty_mc.node.y - this.node.y) <= 1)
   {
      this.startDistraction();
   }
   else
   {
      this.bitty_mc.walkToNode(this.node);
      _loc3_ = this.grid_mc.getNeighbors(this.node);
      _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(_loc3_[_loc2_].path)
         {
            this.bitty_mc.addEvent({node:_loc3_[_loc2_],owner:this,method:"clickOnObject",arg:[]});
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
function startDistraction()
{
   this.user_cls.addDistractionStats("tree");
   this.bitty_mc.rotate("stop");
   this.bitty_mc.setGuided(false);
   this.bitty_mc.dispatchNextNode = utils.delegate.DelegateX.create(this,dispatchNextNode);
   this.pile_mc = this.bitty_mc.setDistraction("zones/green_distraction_leaves_pile.swf",this).container_mc;
   this.zone_mc.henchmanStopHunting();
   this.tree_mc.play();
   this.leavels_mc.play();
   this.falling_leaves_sfx.playSound(1);
}
function showMessage()
{
   this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_ftree_click"));
}
function startFalling()
{
   this.zoneLeavels_mc.startDistraction();
}
function startPile()
{
   this.pile_mc.stopSFX = utils.delegate.DelegateX.create(this,stopSFX);
   this.pile_mc.play();
   _global.setTimeout(bitty_mc,"setGuided",100,true);
}
function stopDistraction()
{
   this.pile_mc.removeMovieClip();
   this.bitty_mc.dispatchNextNode = null;
   this.zone_mc.henchmanContinueHunting();
}
function dispatchNextNode(__node)
{
   this.pile_mc.pile_mc.play();
   this.bitty_move_sfx.playSound(1);
   this.zoneLeavels_mc.addLeavesPath(this.grid_mc.getCrdForNode(this.bitty_mc.node));
}
function stopSFX()
{
   this.bitty_move_sfx.stopSound();
}
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.grid_mc = this.zone_mc.grid_mc;
this.user_cls = this.zone_mc.user_cls;
this.pile_mc;
this.node = new Object();
var kind = this._parent.kind;
this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth()).init("click_snd",false);
this.attachMovie("soundfx_mc","bitty_move_sfx",this.getNextHighestDepth()).init("bitty_move_snd",false);
this.attachMovie("soundfx_mc","falling_leaves_sfx",this.getNextHighestDepth()).init("falling_leaves_snd",false);
this.zone_mc.addSFXSound(this.click_sfx);
this.zone_mc.addSFXSound(this.bitty_move_sfx);
this.zone_mc.addSFXSound(this.falling_leaves_sfx);
