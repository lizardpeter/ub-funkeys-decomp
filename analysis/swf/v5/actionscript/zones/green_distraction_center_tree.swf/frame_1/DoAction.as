function initIt()
{
   this.checkAllRoot();
}
function checkItem(__obj)
{
   this.playSound_bln = true;
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < this.item_arr.length)
   {
      _loc3_ = this.user_cls.findItemByUniqueId(this.item_arr[_loc2_]);
      if(_loc3_ != null)
      {
         if(this.user_cls.getArtefact("green_tree",this.item_arr[_loc2_])[0] == null)
         {
            this.user_cls.setArtefact("green_tree",this.item_arr[_loc2_],__obj);
            this.user_cls.addMilestone("57",this.item_arr[_loc2_]);
            this.zone_mc.popupMng_mc.showMilestonePopup("57",this.item_arr[_loc2_],this,"startDistraction",__obj,null,0.05);
            return true;
         }
      }
      _loc2_ = _loc2_ + 1;
   }
   return false;
}
function startDistraction(__obj)
{
   var _loc2_ = this["root_" + __obj.pos + "_mc"];
   if(_loc2_._currentframe != 1)
   {
      return undefined;
   }
   _loc2_.play();
   this.zone_mc.getBotsByParam(__obj.fid).removeMovieClip();
   if(this.playSound_bln)
   {
      this.roots_sfx.playSound(1);
   }
}
function checkAllRoot()
{
   var _loc6_ = 0;
   var _loc3_ = 0;
   var _loc2_;
   while(_loc3_ < this.item_arr.length)
   {
      _loc2_ = this.user_cls.getArtefact("green_tree",this.item_arr[_loc3_])[0];
      if(_loc2_ != null)
      {
         this.startDistraction({pos:_loc2_.attributes.pos,fid:_loc2_.attributes.fid});
         _loc6_ = _loc6_ + 1;
      }
      _loc3_ = _loc3_ + 1;
   }
   if(_loc6_ == 4)
   {
      this.stopDistraction();
   }
}
function stopDistraction()
{
   this.restore_mc.play();
   if(this.playSound_bln)
   {
      this.whole_sfx.playSound(1);
   }
}
function initBtn(_btn)
{
   _btn.addHint(this.zone_mc.message_cl.getMsgById("dis_ctree_over"));
}
function showMilestone()
{
   this.zone_mc.popupMng_mc.openMilestonePopup("61",null,this,"addGem",null,null,0.05);
}
function addGem()
{
   if(this.user_cls.getArtefact("gem","gem_green")[0] != null)
   {
      return undefined;
   }
   this.zone_mc.popupMng_mc.openPopup("gem_green",this.zone_mc.message_cl.getMsgById("get_green_gem"));
   this.user_cls.setArtefact("gem","gem_green");
   this.user_cls.completeGame("5");
}
stop();
this.zone_mc = this._parent._parent;
this.bitty_mc = this.zone_mc.bitty_mc;
this.user_cls = this.zone_mc.user_cls;
this.item_arr = new Array("477","478","479","480");
this.playSound_bln = false;
this.attachMovie("soundfx_mc","roots_sfx",this.getNextHighestDepth()).init("roots_snd",false);
this.attachMovie("soundfx_mc","whole_sfx",this.getNextHighestDepth()).init("whole_snd",false);
this.zone_mc.addSFXSound(this.roots_sfx);
this.zone_mc.addSFXSound(this.whole_sfx);
