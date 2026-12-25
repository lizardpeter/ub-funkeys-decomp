class controls.popup.CLoginPopUp extends CSmartPopup
{
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   var connectTimeout;
   var objUserData;
   function CLoginPopUp()
   {
      super();
      this._mcPopup.type = "login";
      this.init();
   }
   function init(Void)
   {
      this._mcSmartPopup.back_btn.useHandCursor = false;
      this._oParams = this._mcPopup.oParams;
   }
   function initLoginScreen(Void)
   {
      this._mcSmartPopup.login_cb.setStyle("color",26265);
      this._mcSmartPopup.login_cb.dataProvider = this._mcRoot.UserList._aUsers;
      this._mcSmartPopup.login_cb.text_mc.border_mc._alpha = 0;
      this._mcSmartPopup.login_cb.border_mc._alpha = 0;
      this._mcSmartPopup.savepassword_cbx._visible = false;
      this._mcSmartPopup.savepassword_cbx.setStyle("color",16777215);
      this._mcSmartPopup.savepassword_cbx.setStyle("fontSize",12);
      this._mcSmartPopup.savepassword_cbx.label = this._MsgMng.getMsgById("mm_l_save");
      this.setDefaultFont(this._mcSmartPopup.password_txt);
      this.setDefaultFont(this._mcSmartPopup.pass_txt);
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this._mcSmartPopup.name_txt.text = this._MsgMng.getMsgById("mm_c_name");
      this._mcSmartPopup.pass_txt.text = this._MsgMng.getMsgById("mm_c_pass1");
      this._aBtnLabels.change_btn = this._MsgMng.getMsgById("mm_c_change");
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.change_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnChangePassword);
      this._mcPopup._visible = true;
   }
   function reLogin(Void)
   {
      this._mcSmartPopup.gotoAndStop("login");
   }
   function onUserSelect(Void)
   {
      var _loc3_ = this._mcSmartPopup.login_cb.selectedItem;
      var _loc2_ = _loc3_.data.savepassword;
      this._mcSmartPopup.savepassword_cbx.selected = _loc2_;
      this._mcSmartPopup.password_txt.text = _loc2_ != 1 ? "" : _loc3_.data.password;
   }
   function clickOnChangePassword(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_ = this._mcSmartPopup.login_cb.selectedItem.data;
      if(_loc2_.name == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_l_name"),5);
      }
      else if(_loc2_.gname != "" && Boolean(utils.storages.CStaticStorage.getData("server_enabled")) == false)
      {
         this._mcPopupMng.openPopup("small","SORRY, YOU CAN NOT CHANGE YOUR PASSWORD BECAUSE THE SERVER IS INACCESSIBLE... PLEASE TRY AGAIN LATER.",5);
      }
      else
      {
         this._mcPopupMng.openSmartPopup("change_password",_loc2_);
         this.closePopup();
      }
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
      this.objUserData = this._mcSmartPopup.login_cb.selectedItem.data;
      if(this.objUserData.name == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_l_name"),5);
         return undefined;
      }
      this.objUserData.savepassword = Number(this._mcSmartPopup.savepassword_cbx.selected);
      var _loc3_;
      if(this.objUserData.gname == "")
      {
         if(this.objUserData.password.toLowerCase() != this._mcSmartPopup.password_txt.text.toLowerCase())
         {
            this._mcPopupMng.openSmartPopup("restore_password",this.objUserData);
            this.reLogin();
            return undefined;
         }
         if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
         {
            this._mcPopupMng.openSmartPopup("web_registration",{playerData:this.objUserData,okEvent:{},closeEvent:{owner:this._User,method:"localLogin",args:[this.objUserData]}});
         }
         else
         {
            this._User.localLogin(this.objUserData);
         }
      }
      else if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")))
      {
         this._mcRoot.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onWebUserLogin);
         _loc3_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
         _global.clearTimeout(this.connectTimeout);
         this.connectTimeout = _global.setTimeout(this,"connectFiled",_loc3_ * 1000);
         this._mcRoot.connectArkone(new Object({login:this.objUserData.gname,password:this.objUserData.password,guest:0}));
      }
      else
      {
         this._User.localLogin(this.objUserData);
      }
      this._mcSmartPopup.gotoAndStop("progress");
   }
   function connectFiled(doc)
   {
      _global.clearTimeout(this.connectTimeout);
      this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("a1_disconnect"),5);
      this._User.localLogin(this.objUserData);
   }
   function onWebUserLogin(doc)
   {
      utils.storages.CStaticStorage.setData("server_enabled",true);
      _global.clearTimeout(this.connectTimeout);
      var _loc3_ = doc.attributes.r;
      if(_loc3_ == "0")
      {
         this._mcRoot.ArkOne.onAnotherLogin = utils.delegate.DelegateX.create(this._mcRoot,this._mcRoot.onAnotherLogin);
         this._mcRoot.createUserPlugin();
         this._mcRoot.UserPlugin.sendBuddyListRequest();
         this._User.localLogin(this.objUserData);
         this._mcRoot.toolBar_mc.chatMng_mc.setStatus(this._mcRoot.toolBar_mc.chatMng_mc.getStatus());
         this._mcRoot.toolBar_mc.online_mc._visible = true;
         this._mcRoot.toolBar_mc.initChatBtn();
      }
      else
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("web_login_r" + _loc3_),5);
         this.reLogin();
      }
   }
   function initProgressScreen(Void)
   {
      CLogger.trace("CLoginPopUp::initProgressScreen: ");
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = "CHECKING LOGIN...";
      this._mcPopup._visible = true;
   }
}
