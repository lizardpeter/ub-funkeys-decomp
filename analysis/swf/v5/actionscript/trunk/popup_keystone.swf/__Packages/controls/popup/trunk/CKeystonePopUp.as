class controls.popup.trunk.CKeystonePopUp extends CSmartPopup
{
   var _MsgMng;
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CKeystonePopUp()
   {
      super();
      this._mcPopup.type = "trunk_keystone";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this._mcSmartPopup._txt);
      this._mcSmartPopup._txt.text = this._MsgMng.getMsgById("keystone_in");
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
}
