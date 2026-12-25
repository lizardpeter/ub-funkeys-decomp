class com.arkadium.pch.objects.messages.CSpinAgainMessage extends com.arkadium.pch.core.CBase
{
   var _MsgMng;
   var _mcRoot;
   var appear_mc;
   var close_btn;
   var congrat_txt;
   var getDepth;
   var removeMovieClip;
   var score_num;
   var swapDepths;
   var youWin_txt;
   static var CONST_ON_SPIN_AGAIN = "onSpinAgain";
   static var CONST_ON_REDEEM = "onRedeem";
   function CSpinAgainMessage()
   {
      super();
      _global.setTimeout(this,"init",100);
   }
   function init()
   {
      this.close_btn = this.appear_mc.inner_mc.close_btn;
      this.close_btn.onRelease = mx.utils.Delegate.create(this,this.onCloseRelease);
      this.congrat_txt = this.appear_mc.inner_mc.congrat_txt;
      this.youWin_txt = this.appear_mc.inner_mc.youWin_txt;
      this.appear_mc.play();
      CLogger.trace("SPIN :: appear_mc " + this.appear_mc);
      CLogger.trace("SPIN :: inner_mc " + this.appear_mc.inner_mc);
      CLogger.trace("SPIN :: congrat_txt " + this.appear_mc.inner_mc.congrat_txt);
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._MsgMng = this._mcRoot.MsgMng;
      this.setMessage(this._MsgMng.getMsgById("mg_congrat"),this.congrat_txt);
      var _loc2_;
      if(this.score_num != null)
      {
         _loc2_ = this._MsgMng.getMsgById("mg_spin_won",[this.score_num.toString()]);
         this.setMessage(_loc2_,this.youWin_txt);
      }
   }
   function setScore(value)
   {
      CLogger.trace("SPIN :: setScore value = " + value);
      var _loc2_ = this._MsgMng.getMsgById("mg_spin_won",[value.toString()]);
      if(_loc2_ == "" || _loc2_ == null)
      {
         this.score_num = value;
         return undefined;
      }
      this.setMessage(_loc2_,this.youWin_txt);
   }
   function onCloseRelease()
   {
      CLogger.trace("SPIN :: CLOSE RELEASE");
      CLogger.trace("SPIN :: CLOSE RELEASE" + this);
      this.swapDepths(1150);
      CLogger.trace("SPIN :: CLOSE RELEASE" + this.getDepth());
      this.removeMovieClip();
   }
   function setMessage(__str, __txt)
   {
      CLogger.trace("SPIN :: __txt " + __txt);
      CLogger.trace("SPIN :: __str " + __str);
      this.setDefTextFormat(__txt);
      __txt.text = __str.toUpperCase();
   }
   function setDefTextFormat(__txt)
   {
      var _loc1_ = __txt.getTextFormat();
      _loc1_.font = "DefFont_b";
      __txt.setTextFormat(_loc1_);
      __txt.setNewTextFormat(_loc1_);
      __txt.embedFonts = true;
      false;
   }
}
