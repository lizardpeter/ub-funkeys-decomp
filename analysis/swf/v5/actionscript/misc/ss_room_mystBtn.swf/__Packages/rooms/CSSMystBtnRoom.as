class rooms.CSSMystBtnRoom extends rooms.CSSRoom
{
   var bg_mc;
   var message_cl;
   var root;
   var user_cls;
   var pressCnt = 0;
   function CSSMystBtnRoom()
   {
      super();
   }
   function loadLayout(Void)
   {
      super.loadLayout();
      this.keyControl();
   }
   function keyControl(Void)
   {
      var _loc3_ = new Object();
      var _loc2_ = 0;
      while(_loc2_ < 24)
      {
         _loc3_[_loc2_] = this.bg_mc["btn" + _loc2_ + "_mc"].anim;
         _loc3_[_loc2_].pressFlag = 0;
         _loc3_[_loc2_]._btn.onPress = utils.delegate.DelegateX.create(this,this.pressBtn,_loc3_[_loc2_]);
         _loc3_[_loc2_]._btn.onRelease = utils.delegate.DelegateX.create(this,this.releaseBtn,_loc3_[_loc2_]);
         _loc3_[_loc2_]._btn.onReleaseOutside = utils.delegate.DelegateX.create(this,this.releaseBtn,_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function pressBtn(__mc)
   {
      var _loc1_ = Math.round(Math.random() * 5);
      __mc["soundfx" + _loc1_ + "_mc"].playSound(1);
      __mc.gotoAndPlay("press");
   }
   function releaseBtn(__mc)
   {
      this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("ss_room_mb_click_" + random(2).toString()));
      if(!__mc.pressFlag)
      {
         if(this.pressCnt < 9)
         {
            this.pressCnt = this.pressCnt + 1;
         }
         else if(this.pressCnt == 9)
         {
            this.user_cls.changeBalance(50,"coins");
            this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("ss_room_mb_bonus"));
            this.pressCnt = this.pressCnt + 1;
         }
         __mc.pressFlag = 1;
      }
      __mc.gotoAndPlay("release");
   }
}
