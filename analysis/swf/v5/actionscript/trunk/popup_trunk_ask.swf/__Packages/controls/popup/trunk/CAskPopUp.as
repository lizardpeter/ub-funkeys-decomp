class controls.popup.trunk.CAskPopUp extends CSmartPopup
{
   var _MsgMng;
   var _aBtnLabels;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   function CAskPopUp()
   {
      super();
      this._mcPopup.type = "trunk_ask";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this.setDefaultFont(this._mcSmartPopup._txt);
      this._mcSmartPopup._txt.autoSize = true;
      this._mcSmartPopup._txt.text = this._MsgMng.getMsgById("trunk_angus_ask");
      this._aBtnLabels.yes_btn = this._MsgMng.getMsgById("trunk_angus_lab");
      this._aBtnLabels.learn_btn = this._MsgMng.getMsgById("trunk_learn_more");
      this._mcSmartPopup.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnYes);
      this._mcSmartPopup.learn_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnLearn);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this._oParams.wizard.setActive(true);
      this.closePopup();
   }
   function clickOnLearn(Void)
   {
      this._sfxClick.playSound(1);
      this._mcPopupMng.openSmartPopup("wizard_help",this._oParams);
      this.closePopup();
   }
   function clickOnYes(Void)
   {
      this._sfxClick.playSound(1);
      if(Boolean(utils.storages.CStaticStorage.getData("CHECK_TRUNK_UPDATE")))
      {
         this._mcRoot.popupMng_mc.openPopup("small",this._MsgMng.getMsgById("trunk_update_inprogress"),5);
         return undefined;
      }
      if(this._mcRoot.ArkOne != null && this._mcRoot.ArkOne.getUser().guest == "0" && this._mcRoot.ArkOne.getUser().logged)
      {
         this._mcPopupMng.openSmartPopup("wizard_lab",this._oParams);
         this.closePopup();
      }
      else if(this._mcRoot.User.hasWebRegistration())
      {
         this._mcRoot.popupMng_mc.openPopup("small",this._MsgMng.getMsgById("web_reg_needs2"),5);
      }
      else if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
      {
         this._mcRoot.openWebRegPopup(true,this,"clickOnYes",null);
      }
      else
      {
         this._mcRoot.popupMng_mc.openPopup("small",this._MsgMng.getMsgById("web_reg_needs2"),5);
      }
   }
}
