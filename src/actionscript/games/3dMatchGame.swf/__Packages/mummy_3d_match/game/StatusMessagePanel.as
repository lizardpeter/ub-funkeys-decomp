class mummy_3d_match.game.StatusMessagePanel extends mummy_3d_match.common.GUIPanel
{
   static var _pInstance = null;
   function StatusMessagePanel()
   {
      mummy_3d_match.game.StatusMessagePanel._pInstance = this;
      super.registerPanel(this, "STATUS_ESSAGE_PANEL");
      this._smcIcon.stop();
      this.setMessage("");
      this._sbtOkay.onPress = mx.utils.Delegate.create(this, this.onOkay);
      this._sbtCancel.onPress = mx.utils.Delegate.create(this, this.onCancel);
   }
   static function getInstance()
   {
      return mummy_3d_match.game.StatusMessagePanel._pInstance;
   }
   function onInitialize()
   {
   }
   function onOkay()
   {
      super.showMe(false);
   }
   function onCancel()
   {
      super.showMe(false);
   }
   function onShow(oParams)
   {
      this.setMessage(oParams.sMessage);
      this._sbtCancel._visible = true;
      this._sbtOkay._visible = false;
      this._smcIcon.gotoAndStop("Load");
   }
   function showLoadingMessage(sMessage)
   {
      this.showMessage(sMessage, "Load");
   }
   function showSuccessMessage(sMessage)
   {
      this.showMessage(sMessage, "Pass");
   }
   function showWarningMessage(sMessage)
   {
      this.showMessage(sMessage, "Alert");
   }
   function showErrorMessage(sMessage)
   {
      this.showMessage(sMessage, "Fail");
   }
   function hideMessage()
   {
      super.showMe(false);
   }
   function showMessage(sMessage, sIcon) /*: 5 4 3 */
   {
      this.setMessage(sMessage);
      this._smcIcon.gotoAndStop(sIcon);
      super.showMe(true);
   }
   function setMessage(sMessage)
   {
      this._stxMessage.text = sMessage ? sMessage : "?";
   }
}
