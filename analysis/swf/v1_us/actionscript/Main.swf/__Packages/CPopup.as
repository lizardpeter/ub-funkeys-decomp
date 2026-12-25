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
      this.root = this._parent._parent;
      this.init();
   }
   function init(Void)
   {
      this.close_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnClose);
      this.ok_btn.onRelease = mx.utils.Delegate.create(this,this.clickOnOK);
      this.ok_btn._visible = false;
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
   }
   function setMessage(__msg, __not_align)
   {
      this.msg_txt.text = __msg;
      if(__not_align)
      {
         return undefined;
      }
      var _loc3_ = this.msg_txt._y;
      var _loc4_ = this.msg_txt._height;
      var _loc2_ = this.msg_txt.textHeight;
      this.msg_txt._y = _loc3_ + (_loc4_ - _loc2_) / 2;
   }
   function setTimeoutToClose(__time)
   {
      if(__time != undefined && __time > 0)
      {
         this.timeout = _global.setTimeout(this.owner,"closePopup",__time * 1000,this,"time");
      }
   }
   function clickOnOK(__type)
   {
      if(this.okObj != null && this.okFun != null)
      {
         this.okObj[this.okFun](this.okArg);
      }
      this.owner.closePopup(this,__type);
   }
   function setOkEvent(__okObject, __okEvent, __okArg, __noFun)
   {
      this.okObj = __okObject;
      if(__okObject != undefined && __okEvent != undefined)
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
}
