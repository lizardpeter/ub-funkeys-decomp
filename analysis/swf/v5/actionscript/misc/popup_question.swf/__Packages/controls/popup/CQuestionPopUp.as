class controls.popup.CQuestionPopUp extends CSmartPopup
{
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CQuestionPopUp()
   {
      super();
      this._mcPopup.type = "question";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this._mcSmartPopup._txt);
      this._mcSmartPopup._txt.autoSize = true;
      this._mcSmartPopup._txt.text = this._oParams.msg;
      this._mcSmartPopup._txt._y += (106 - this._mcSmartPopup._txt.textHeight) * 0.5;
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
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
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_;
      if(this._oParams.okEvent != null)
      {
         _loc2_ = this._oParams.okEvent.owner[this._oParams.okEvent.method];
         _loc2_.apply(this._oParams.okEvent.owner,this._oParams.okEvent.args);
      }
      this.closePopup();
   }
}
