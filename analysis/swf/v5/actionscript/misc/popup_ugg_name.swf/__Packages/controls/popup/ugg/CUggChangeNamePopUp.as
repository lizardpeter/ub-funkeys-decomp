class controls.popup.ugg.CUggChangeNamePopUp extends controls.popup.ugg.CUggQuestionPopUp
{
   var _MsgMng;
   var _mcPopup;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   var closePopup;
   function CUggChangeNamePopUp()
   {
      super();
      this._mcPopup.type = "ugg_name_change";
   }
   function init(Void)
   {
      super.init();
      this._mcSmartPopup.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.name_txt.restrict = "A-Za-z0-9Г‡ГјГ©ГўГ¤Г ГҐГ§ГЄГ«ГЁГЇГ®Г¬Г„Г…Г‰Г¦Г†ГґГ¶ГІГ»Г№ГїГ–ГњГёГГЎГ­ГіГєГ±Г‘ГЃГ‚ГЂГЈГѓГ°ГђГЉГ‹Г€Д±ГЌГЋГЏГЊГ“ГџГ”Г’ГµГ•ГѕГћГљГ›Г™ГЅГќ";
      this._mcSmartPopup.name_txt.maxChars = 30;
      CLogger.trace("NAME TXT = " + this._mcSmartPopup.name_txt);
      Selection.setFocus(this._mcSmartPopup.name_txt);
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      var _loc3_ = this._mcSmartPopup.name_txt.text;
      var _loc2_ = this._oParams.obj.checkLocalName(_loc3_);
      if(_loc2_ == null)
      {
         this._oParams.obj[this._oParams.funYes](_loc3_);
         this.closePopup();
      }
      else
      {
         Selection.setFocus(this._mcSmartPopup.name_txt);
         this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById(_loc2_);
      }
   }
}
