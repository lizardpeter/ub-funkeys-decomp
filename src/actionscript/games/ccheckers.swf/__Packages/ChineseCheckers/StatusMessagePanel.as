class ChineseCheckers.StatusMessagePanel extends arkadium.GUIPanel
{
   static var _pInstance = null;
   function StatusMessagePanel()
   {
      ChineseCheckers.StatusMessagePanel._pInstance = this;
      super.registerPanel(this, "STATUS_MESSAGE_PANEL");
      this._smcIcon.stop();
      this.setMessage("");
      this._sbtOkay.onRelease = mx.utils.Delegate.create(this, this.onOkay);
      this._sbtCancel.onRelease = mx.utils.Delegate.create(this, this.onCancel);
   }
   static function getInstance()
   {
      return ChineseCheckers.StatusMessagePanel._pInstance;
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
