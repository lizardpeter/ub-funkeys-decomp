class controls.popup.CSmallYesNoPopUp extends CSmartPopup
{
   var _MsgMng;
   var _aBtnLabels;
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CSmallYesNoPopUp()
   {
      super();
      this._mcPopup.type = "small_yn";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._oParams = this._mcPopup.oParams;
      this._aBtnLabels.yes_btn = this._MsgMng.getMsgById("label_yes");
      this._aBtnLabels.no_btn = this._MsgMng.getMsgById("label_no");
      this._mcSmartPopup.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnYes);
      this._mcSmartPopup.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNo);
      this.setMessage(this._oParams.mes_str != null ? this._oParams.mes_str : "");
      this._mcPopup._visible = true;
   }
   function setMessage(__msg, __not_align)
   {
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = __msg.toUpperCase();
      if(__not_align)
      {
         return undefined;
      }
      var _loc3_ = this._mcSmartPopup.msg_txt._y;
      var _loc4_ = this._mcSmartPopup.msg_txt._height;
      var _loc2_ = this._mcSmartPopup.msg_txt.textHeight;
      this._mcSmartPopup.msg_txt._y = _loc3_ + (_loc4_ - _loc2_) / 2;
   }
   function clickOnYes(Void)
   {
      this._sfxClick.playSound(1);
      this._oParams.obj[this._oParams.funYes](this._oParams.argYes);
      this.closePopup();
   }
   function clickOnNo(Void)
   {
      this._sfxClick.playSound(1);
      this._oParams.obj[this._oParams.funNo](this._oParams.arg);
      this.closePopup();
   }
}
