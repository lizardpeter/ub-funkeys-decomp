class controls.popup.trunk.CJammerPopUp extends CSmartPopup
{
   var _MsgMng;
   var _aBtnLabels;
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CJammerPopUp()
   {
      super();
      this._mcPopup.type = "jammer";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this._mcSmartPopup._txt);
      this._mcSmartPopup._txt.autoSize = true;
      this._mcSmartPopup._txt.text = this._MsgMng.getMsgById("jam_access",[this._oParams.msg]);
      this._aBtnLabels.yes_btn = this._MsgMng.getMsgById("jam_btn_yes");
      this._aBtnLabels.no_btn = this._MsgMng.getMsgById("jam_btn_no");
      this._mcSmartPopup.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnYes);
      this._mcSmartPopup.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNo);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_;
      if(this._oParams.closeEvent != null)
      {
         _loc2_ = this._oParams.closeEvent.owner[this._oParams.closeEvent.method];
         _loc2_.apply(this._oParams.closeEvent.owner,this._oParams.closeEvent.args);
      }
      this.closePopup();
   }
   function clickOnNo(Void)
   {
      this.clickOnClose();
   }
   function clickOnYes(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_;
      if(this._oParams.okEvent != null)
      {
         _loc2_ = this._oParams.okEvent.owner[this._oParams.okEvent.method];
         _loc2_.apply(this._oParams.okEvent.owner,this._oParams.okEvent.args);
         false;
      }
      this.closePopup();
   }
}
