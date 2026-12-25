class controls.popup.CChangePasswordPopUp extends CSmartPopup
{
   var _MsgMng;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sNewPassword;
   var _sfxClick;
   var connectTimeout;
   function CChangePasswordPopUp()
   {
      super();
      this._mcPopup.type = "change_password";
   }
   function initChangingScreen(Void)
   {
      CLogger.trace("CChangePasswordPopUp::initChangingScreen:");
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
      this._mcSmartPopup.msg_txt.setStyle("color",10079487);
      this._mcSmartPopup.msg_txt.text = "CHANGE PASSWORD";
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.old_txt.setStyle("color",16777215);
      this._mcSmartPopup.old_txt.text = "OLD PASSWORD:";
      this.setDefaultFont(this._mcSmartPopup.old_txt);
      this._mcSmartPopup.new1_txt.setStyle("color",16777215);
      this._mcSmartPopup.new1_txt.text = "NEW PASSWORD:";
      this.setDefaultFont(this._mcSmartPopup.new1_txt);
      this._mcSmartPopup.new2_txt.setStyle("color",16777215);
      this._mcSmartPopup.new2_txt.text = "RETYPE NEW PASSWORD:";
      this.setDefaultFont(this._mcSmartPopup.new2_txt);
      this.setDefaultFont(this._mcSmartPopup.old_intxt);
      this.setDefaultFont(this._mcSmartPopup.new1_intxt);
      this.setDefaultFont(this._mcSmartPopup.new2_intxt);
      this._mcSmartPopup.new1_intxt.restrict = "^ ";
      this._mcSmartPopup.new2_intxt.restrict = "^ ";
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.old_intxt.tabEnabled = true;
      this._mcSmartPopup.new1_intxt.tabEnabled = true;
      this._mcSmartPopup.new2_intxt.tabEnabled = true;
      this._mcSmartPopup.old_intxt.tabIndex = 0;
      this._mcSmartPopup.new1_intxt.tabIndex = 1;
      this._mcSmartPopup.new2_intxt.tabIndex = 2;
      this._mcSmartPopup.ok_btn.tabEnabled = false;
      this._mcSmartPopup.close_btn.tabEnabled = false;
      Selection.setFocus(this._mcSmartPopup.old_intxt);
      this._mcPopup._visible = true;
   }
   function clickOnClose(Void)
   {
      this._sfxClick.playSound(1);
      this.closePopup();
   }
   function clickOnOk(Void)
   {
      this._sfxClick.playSound(1);
      this._sNewPassword = this._mcSmartPopup.new1_intxt.text;
      if(this._mcSmartPopup.old_intxt.text == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         Selection.setFocus(this._mcSmartPopup.old_intxt);
         return undefined;
      }
      if(this._sNewPassword == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         Selection.setFocus(this._mcSmartPopup.new1_intxt);
         return undefined;
      }
      if(this._mcSmartPopup.new2_intxt.text == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         Selection.setFocus(this._mcSmartPopup.new2_intxt);
         return undefined;
      }
      if(this._mcSmartPopup.old_intxt.text.toLowerCase() != this._oParams.password.toLowerCase())
      {
         this._mcPopupMng.openPopup("small","OLD PASSWORD IS INCORRECT!",5);
         Selection.setFocus(this._mcSmartPopup.old_intxt);
         return undefined;
      }
      if(this._sNewPassword.toLowerCase() == this._oParams.password.toLowerCase())
      {
         this._mcPopupMng.openPopup("small","YOU ARE TRYING TO USE THE SAME PASSWORD AS NEW! PLEASE TYPE ANOTHER PASSWORD.",5);
         Selection.setFocus(this._mcSmartPopup.new1_intxt);
         return undefined;
      }
      if(this._sNewPassword.toLowerCase() != this._mcSmartPopup.new2_intxt.text.toLowerCase())
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass2_err"),5);
         Selection.setFocus(this._mcSmartPopup.new1_intxt);
         return undefined;
      }
      var _loc3_;
      if(this._oParams.gname == "")
      {
         this._oParams.password = this._sNewPassword;
         this._mcRoot.UserList.saveUser(this._oParams);
         this._mcPopupMng.openPopup("small","PASSWORD WAS SUCCESSFULLY CHANGED FOR " + String(this._oParams.name).toUpperCase(),5);
         this.closePopup();
      }
      else if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")) == false)
      {
         this._mcPopupMng.openPopup("small","SORRY, YOU CAN NOT CHANGE YOUR PASSWORD BECAUSE THE SERVER IS INACCESSIBLE... PLEASE TRY AGAIN LATER.",5);
      }
      else
      {
         this._mcRoot.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onGuestLogin);
         _loc3_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
         _global.clearTimeout(this.connectTimeout);
         this.connectTimeout = _global.setTimeout(this,"connectFiled",_loc3_ * 1000);
         this._mcRoot.connectArkone(new Object({guest:1}));
         this._mcSmartPopup.gotoAndStop("progress");
      }
   }
   function onGuestLogin(doc)
   {
      utils.storages.CStaticStorage.setData("server_enabled",true);
      _global.clearTimeout(this.connectTimeout);
      var _loc3_ = doc.attributes.r;
      var _loc0_;
      if((_loc0_ = _loc3_) !== "0")
      {
         this._mcRoot.ArkOne.disconnect();
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("a1_disconnect"),5);
         this.closePopup();
      }
      else
      {
         this._mcRoot.createUserPlugin();
         this._mcRoot.UserPlugin.onReceiveChangingPassword = utils.delegate.DelegateX.create(this,this.onReceiveChangingPassword);
         this._mcRoot.UserPlugin.sendChangingPasswordRquest({name:this._oParams.gname,oldpassword:this._oParams.password,newpassword:this._sNewPassword});
      }
   }
   function connectFiled(Void)
   {
      _global.clearTimeout(this.connectTimeout);
   }
   function initProgressScreen(Void)
   {
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = "PROCESSING...";
      this._mcPopup._visible = true;
   }
   function onReceiveChangingPassword(doc)
   {
      var _loc2_ = doc.attributes.r;
      var _loc0_;
      if((_loc0_ = _loc2_) !== "0")
      {
         this._mcPopupMng.openPopup("small","PASSWORD WAS NOT CHANGED... PLEASE TRY AGAIN",5);
         this._mcSmartPopup.gotoAndStop("changing");
      }
      else
      {
         this._oParams.password = this._sNewPassword;
         this._mcRoot.UserList.saveUser(this._oParams);
         this._mcPopupMng.openPopup("small","PASSWORD WAS SUCCESSFULLY CHANGED FOR " + String(this._oParams.name).toUpperCase(),5);
         this.closePopup();
      }
   }
}
