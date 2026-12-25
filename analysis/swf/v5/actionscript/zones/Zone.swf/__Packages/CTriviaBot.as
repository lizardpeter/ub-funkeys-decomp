class CTriviaBot extends CBot
{
   var addHint;
   var data;
   var delHint;
   var flag_btn;
   var function_str;
   var guestName;
   var node;
   var owner;
   var popUp_mc;
   var role_str;
   var setActive;
   var stopWalking;
   var timeOut_num;
   function CTriviaBot()
   {
      super();
   }
   function init()
   {
      super.init();
      if(this.role_str != "gb")
      {
         return undefined;
      }
      var _loc3_ = this.checkTriviaTime();
      if(_loc3_ == 0)
      {
         this.initHippyBot();
      }
      else
      {
         this.setTime(_loc3_);
      }
   }
   function initHippyBot(Void)
   {
      _global.clearInterval(this.timeOut_num);
      this.timeOut_num = null;
      this.flag_btn = true;
      this.addQuestIcon();
      this.addHint(this.owner.root.MsgMng.getMsgById("dis_trivia_hippy"));
   }
   function clickOnBot(Void)
   {
      if(this.role_str == "gb")
      {
         if(this.checkTriviaTime() != 0 || !this.flag_btn)
         {
            super.clickOnBot();
            return undefined;
         }
      }
      var _loc4_;
      var _loc3_;
      if(Math.abs(this.owner.bitty_mc.node.x - this.node.x) <= 1 && Math.abs(this.owner.bitty_mc.node.y - this.node.y) <= 1)
      {
         this.stopWalking();
         this[this.function_str]();
      }
      else
      {
         this.owner.bitty_mc.walkToNode(this.node);
         _loc4_ = this.owner.grid_mc.getNeighbors(this.node);
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_].path)
            {
               this.owner.bitty_mc.addEvent({node:_loc4_[_loc3_],owner:this,method:"clickOnBot",arg:[]});
            }
            _loc3_ = _loc3_ + 1;
         }
      }
   }
   function clickOnTriviaBot(Void)
   {
      var _loc2_;
      if(this.owner.user_cls.getBalance() < 1)
      {
         _loc2_ = this.owner.root.MsgMng.getMsgById("no_coins_hippy");
         this.owner.root.toolBar_mc.showMessage(_loc2_);
         return undefined;
      }
      this.owner.henchmanStopHunting();
      this.setActive(false);
      this.owner.bitty_mc.setActive(false);
      this.popUp_mc = this.owner.popupMng_mc.openSmartPopup("green_hippy",{type_str:"hippy",dis_mc:this,zone_mc:this.owner});
   }
   function clickOnHenchman(Void)
   {
      var _loc2_ = this.owner.getActiveObjectByParams("distraction","green_tree")[0].container_mc;
      var _loc3_ = _loc2_.checkItem({pos:this.role_str.split("_")[1],fid:this.data.id});
      if(!_loc3_)
      {
         this.owner.henchmanCatchBitty(this);
      }
   }
   function checkTriviaTime(Void)
   {
      var _loc2_ = this.owner.user_cls.getDistraction("hippy").attributes.time;
      var _loc3_ = !(_loc2_ == null || _loc2_ == "") ? Number(_loc2_) : 0;
      var _loc4_ = Number(this.owner.objDataSet.getSettings("hippy_timeout"));
      var _loc5_ = this.owner.user_cls.getTimeAsMinutes(new Date());
      if(_loc2_ != null && _loc3_ + _loc4_ > _loc5_)
      {
         return _loc3_ + _loc4_ - _loc5_;
      }
      return 0;
   }
   function startDistraction(Void)
   {
      this.removeQuestIcon();
      this.flag_btn = false;
   }
   function stopDistraction(__num, __time)
   {
      if(__num > 0)
      {
         this.setTime(__time);
      }
      this.walking();
      this.setActive(true);
   }
   function setTime(__time)
   {
      if(this.guestName != null)
      {
         this.addHint(this.guestName);
      }
      else
      {
         this.delHint();
      }
      var _loc3_ = __time != null ? __time : Number(this.owner.objDataSet.getSettings("hippy_timeout"));
      this.timeOut_num = _global.setTimeout(this,"initHippyBot",_loc3_ * 1000 * 60);
   }
}
