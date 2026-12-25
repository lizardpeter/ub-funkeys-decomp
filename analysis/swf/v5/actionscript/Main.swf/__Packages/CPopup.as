class CPopup extends MovieClip
{
   var close_btn;
   var isActive;
   var msg_txt;
   var noFun;
   var okArg;
   var okFun;
   var okObj;
   var ok_btn;
   var owner;
   var root;
   var timeout;
   function CPopup()
   {
      super();
      this.owner = CPopupMng(this._parent);
      this.root = this.owner.stage;
      this.init();
   }
   function init(Void)
   {
      this.close_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnClose);
      this.ok_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnOK);
      this.ok_btn._visible = false;
      var _loc2_ = this.msg_txt.getTextFormat();
      _loc2_.font = "DefFont_b";
      this.msg_txt.setTextFormat(_loc2_);
      this.msg_txt.setNewTextFormat(_loc2_);
      this.msg_txt.embedFonts = true;
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
   }
   function setMessage(__msg, __not_align)
   {
      CLogger.trace("cPopup:setMessage: " + __msg);
      this.msg_txt.text = __msg.toUpperCase();
      if(__not_align)
      {
         return undefined;
      }
      var _loc3_;
      var _loc2_;
      if(this.msg_txt.textHeight > this.msg_txt._height)
      {
         _loc3_ = this.msg_txt.getTextFormat();
         _loc2_ = _loc3_.size;
         while(_loc2_ >= 8)
         {
            if(this.msg_txt.textHeight <= this.msg_txt._height - 5)
            {
               break;
            }
            _loc3_.size = _loc3_.size - 1;
            this.msg_txt.setTextFormat(_loc3_);
            _loc2_ = _loc2_ - 1;
         }
      }
      var _loc5_ = this.msg_txt._y;
      var _loc6_ = this.msg_txt._height;
      var _loc4_ = this.msg_txt.textHeight;
      this.msg_txt._y = _loc5_ + (_loc6_ - _loc4_) / 2;
   }
   function setTimeoutToClose(__time)
   {
      CLogger.trace("cPopup:setMessage: " + __time);
      if(__time != null && __time > 0)
      {
         this.timeout = _global.setTimeout(this,"clickOnClose",__time * 1000);
      }
   }
   function clickOnOK(__type)
   {
      CLogger.trace("cPopup:clickOnOK: " + __type + "  " + this);
      if(this.okObj != null && this.okFun != null)
      {
         this.okObj[this.okFun](this.okArg);
      }
      this.owner.closePopup(this,__type);
   }
   function setOkEvent(__okObject, __okEvent, __okArg, __noFun)
   {
      CLogger.trace("cPopup:setOkEvent: " + __okObject + "  " + String(__okEvent));
      this.okObj = __okObject;
      if(__okObject != null && __okEvent != null)
      {
         this.okFun = __okEvent;
         this.okArg = __okArg;
         this.noFun = __noFun;
         this.ok_btn._visible = true;
      }
   }
   function clickOnClose(Void)
   {
      if(this.okObj != null && this.noFun != null)
      {
         this.okObj[this.noFun](this.okArg);
      }
      this.owner.closePopup(this);
   }
   function getMsgMng(Void)
   {
      return this.owner.stage.MsgMng;
   }
}
