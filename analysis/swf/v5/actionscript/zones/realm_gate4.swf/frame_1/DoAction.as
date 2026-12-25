function initIt()
{
   var _loc4_ = this.zone_mc.user_cls.findGame("42");
   if(_loc4_.attributes.is_free != null && _loc4_.attributes.is_free.toString() == "true")
   {
      this.gotoAndStop(2);
      return undefined;
   }
   this.setNodeBusy(true);
   var _loc3_ = this.zone_mc.message_cl.getMsgById("dis_gates_funkey_over");
   this.hint_btn.addHint(this.zone_mc.message_cl.getMsgById("dis_gates_over"));
   var _loc2_ = 0;
   while(_loc2_ < this.funkeyCnt_num)
   {
      this["f_" + _loc2_ + "_btn"].addHint(_loc3_);
      this.ghosts_mc["ghost_" + _loc2_.toString() + "_mc"].gotoAndStop(1);
      _loc2_ = _loc2_ + 1;
   }
}
function clickOnObject(__node, __num)
{
   var _loc2_ = this.zone_mc.grid_mc.getNodeAt(__node);
   if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
   {
      this.standFunkey(__num);
   }
   else if(this.zone_mc.grid_mc.isNodeFree(_loc2_))
   {
      this.bitty_mc.walkToNode(_loc2_);
      this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"standFunkey",arg:[__num]});
   }
}
function standFunkey(__num)
{
   if(this.zone_mc.user_cls.findMilestone("48") == null)
   {
      this.zone_mc.popupMng_mc.openMilestonePopup("48");
   }
   this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
   var _loc2_ = 0;
   while(_loc2_ < this.bitty_arr.length)
   {
      if(this.bitty_arr[_loc2_] == this.bitty_mc.data.id)
      {
         this.rejected_sfx.playSound(1);
         this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gates_funkey_used"));
         return undefined;
      }
      _loc2_ = _loc2_ + 1;
   }
   this.accepted_sfx.playSound(1);
   this.bitty_arr.push(this.bitty_mc.data.id);
   var _loc4_ = this.ghosts_mc["ghost_" + __num.toString() + "_mc"].funkey_mc;
   this.loadFunkey(_loc4_);
   this["f_" + __num + "_btn"].enabled = false;
   this["f_" + __num + "_btn"]._visible = false;
   this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gates_funkey_place"));
}
function startDistraction()
{
   CLogger.trace("Start time = " + new Date().getTime());
   this.bitty_mc.addAction({name:"rotateTo",arg:this.rotate_str});
   _global.setTimeout(this.ghosts_mc.flash_mc,"play",500);
   this.hint_btn.enabled = false;
   this.hint_btn._visible = false;
   this.zone_mc.root.toolBar_mc.showMessage(this.zone_mc.message_cl.getMsgById("dis_gates_funkey_open"));
   this.zone_mc.henchmanStopHunting();
}
function stopDistraction()
{
   this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
   this.setNodeBusy(false);
   this.zone_mc.henchmanContinueHunting();
   CLogger.trace(this.funkeyCnt_num);
   if(this.funkeyCnt_num == 10)
   {
      CLogger.trace(this.zone_mc.getActiveObject("distraction","king_sidd").container_mc);
      CLogger.trace(this.zone_mc.getActiveObject("distraction","king_sidd").container_mc.clickOnObject);
      this.zone_mc.getActiveObject("distraction","king_sidd").container_mc.clickOnObject({x:21,y:21});
   }
   this.gotoAndStop(2);
}
function setNodeBusy(__bln)
{
   if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) != false)
   {
      return undefined;
   }
   var _loc2_ = 0;
   while(_loc2_ < this.node_arr.length)
   {
      if(__bln)
      {
         this.zone_mc.grid_mc.setNodeBusy(this.node_arr[_loc2_],null,null,true);
      }
      else
      {
         this.zone_mc.grid_mc.setNodeFree(this.node_arr[_loc2_],null,true);
      }
      _loc2_ = _loc2_ + 1;
   }
}
function loadFunkey(__mc)
{
   var _loc3_ = String(utils.storages.CStaticStorage.getData("PATH_BITTY","")) + this.bitty_mc.data.url;
   if(__mc.container_mc == null)
   {
      __mc.createEmptyMovieClip("container_mc",1).loadMovie(_loc3_);
   }
   __mc._visible = false;
   __mc.owner = this;
   __mc.onEnterFrame = function()
   {
      if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
      {
         this.owner.onFunkeyLoad(this);
         delete this.onEnterFrame;
      }
   };
}
function onFunkeyLoad(__mc)
{
   __mc.container_mc.gotoAndStop("stop");
   __mc._visible = true;
   __mc._parent.gotoAndPlay(2);
   if(this.bitty_arr.length == this.funkeyCnt_num)
   {
      this.zone_mc.henchmanStopHunting();
      this.bitty_mc.walkToNode(this.start_node);
      _global.setTimeout(this,"startDistraction",1000);
      _global.setTimeout(this.open_1_sfx,"playSound",500,1);
      this.open_1_sfx.getSound().onSoundComplete = utils.delegate.DelegateX.create(this,openGate);
   }
}
function openGate()
{
   this.open_2_sfx.playSound(1);
   this.play_bln = "1";
   this.gate_mc.play();
   CLogger.trace("this.gate_mc = " + this.gate_mc);
}
function playIt()
{
   this.ghosts_mc._visible = true;
   var _loc2_ = 0;
   var _loc3_;
   while(_loc2_ < this.funkeyCnt_num)
   {
      _loc3_ = this.ghosts_mc["ghost_" + _loc2_.toString() + "_mc"];
      if(_loc3_.funkey_mc._width > 0)
      {
         _loc3_.gotoAndPlay(2);
      }
      _loc2_ = _loc2_ + 1;
   }
}
function stopIt()
{
   var _loc2_ = 0;
   while(_loc2_ < this.funkeyCnt_num)
   {
      this.ghosts_mc["ghost_" + _loc2_.toString() + "_mc"].gotoAndStop(1);
      _loc2_ = _loc2_ + 1;
   }
   this.ghosts_mc._visible = false;
}
stop();
this.node_arr = new Array({x:33,y:20},{x:33,y:19},{x:33,y:18},{x:33,y:17},{x:30,y:19},{x:30,y:18},{x:30,y:17},{x:30,y:16},{x:30,y:15},{x:30,y:14});
this.start_node = {x:38,y:19};
this.funkeyCnt_num = 10;
this.rotate_str = "left_up";
var bitty_arr = new Array();
var zone_mc = this._parent._parent;
var bitty_mc = this.zone_mc.bitty_mc;
this.accepted_sfx = this.attachMovie("soundfx_mc","accepted_sfx",this.getNextHighestDepth());
this.accepted_sfx.init("accepted_snd",false);
this.zone_mc.addSFXSound(this.accepted_sfx);
this.rejected_sfx = this.attachMovie("soundfx_mc","rejected_sfx",this.getNextHighestDepth());
this.rejected_sfx.init("rejected_snd",false);
this.zone_mc.addSFXSound(this.rejected_sfx);
this.open_1_sfx = this.attachMovie("soundfx_mc","open_1_sfx",this.getNextHighestDepth());
this.open_1_sfx.init("open_1_snd",false);
this.zone_mc.addSFXSound(this.open_1_sfx);
this.open_2_sfx = this.attachMovie("soundfx_mc","open_2_sfx",this.getNextHighestDepth());
this.open_2_sfx.init("open_2_snd",false);
this.zone_mc.addSFXSound(this.open_2_sfx);
