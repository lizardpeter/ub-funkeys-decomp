class controls.popup.fight.CFightPopUp extends CPopup
{
   var _parent;
   var bar_mc;
   var fight_btn;
   var go_txt;
   var message_cl;
   var msg_txt;
   var nStartT;
   var nStartX;
   var nStepX;
   var onEnterFrame;
   var owner;
   var root;
   var sGo;
   var title_txt;
   var zone_mc;
   var nClickCnt = 0;
   var nTotalT = 7000;
   function CFightPopUp()
   {
      super();
      this.message_cl = this.root.MsgMng;
      this.initCtrls();
      this.nStepX = this.nTotalT / 366;
      this.nStartX = this.bar_mc._x;
      _global.setTimeout(this,"fightStart",500);
   }
   function initCtrls(Void)
   {
      CLogger.trace("CFightPopUp::initCtrls: ");
      this.fight_btn.enabled = false;
      this.go_txt.text = "";
      this.title_txt.text = this.message_cl.getMsgById("fight_title",[]);
      this.msg_txt.htmlText = this.message_cl.getMsgById("fight_msg",[]);
      this.sGo = this.message_cl.getMsgById("fight_go",[]);
   }
   function fightStart(Void)
   {
      CLogger.trace("CFightPopUp::fightStart: " + getTimer());
      this.nStartT = getTimer();
      this.onEnterFrame = function()
      {
         var _loc2_ = getTimer() - this.nStartT;
         if(_loc2_ > this.nTotalT)
         {
            this.fightOver();
            this.onEnterFrame = null;
         }
         else
         {
            this.bar_mc._x = this.nStartX - _loc2_ / this.nStepX;
         }
      };
      this.fight_btn.onPress = function()
      {
         this._parent.onClick();
      };
      this.fight_btn.enabled = true;
      this.go_txt.text = this.sGo;
   }
   function onClick(Void)
   {
      this.root.cursor_mc.setCursor("passive");
      this.owner.playClickSFX();
      this.nClickCnt = this.nClickCnt + 1;
   }
   function fightOver(Void)
   {
      CLogger.trace("CFightPopUp::endOfFight: " + getTimer() + " result=" + this.nClickCnt);
      this.fight_btn.enabled = false;
      this.fight_btn.onPress = null;
      this.bar_mc._x = this.nStartX - this.bar_mc._width - 1;
      this.go_txt.text = "";
      if(this.zone_mc != null)
      {
         this.zone_mc.fightIsOver(this.nClickCnt);
      }
      _global.setTimeout(this.owner,"closePopup",1000,this);
   }
}
