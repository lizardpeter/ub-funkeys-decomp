class controls.popup.CLoadScreenPopUp extends controls.popup.CSmallYesNoPopUp
{
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var time_num;
   function CLoadScreenPopUp()
   {
      super();
      this._mcPopup.type = "load_screen";
   }
   function init(Void)
   {
      super.init();
      this._mcSmartPopup.no_btn._visible = this._oParams.funNo != null;
   }
   function setCloseTimer(Void)
   {
      this.time_num = _global.setTimeout(this,"clickOnNo",1000);
   }
   function delCloseTimer(Void)
   {
      _global.clearTimeout(this.time_num);
      this.time_num = null;
   }
}
