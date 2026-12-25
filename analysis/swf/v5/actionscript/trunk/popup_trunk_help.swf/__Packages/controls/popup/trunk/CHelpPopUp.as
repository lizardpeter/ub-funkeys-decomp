class controls.popup.trunk.CHelpPopUp extends CSmartPopup
{
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CHelpPopUp()
   {
      super();
      this._mcPopup.type = "trunk_help";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this._oParams.wizard.setActive(true);
      this.closePopup();
   }
}
