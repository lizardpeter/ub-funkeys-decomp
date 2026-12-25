class controls.popup.CWebRegistrationPopUp extends CSmartPopup
{
   var _DataMng;
   var _MsgMng;
   var _User;
   var _aBtnLabels;
   var _mcMainMenu;
   var _mcPopup;
   var _mcPopupMng;
   var _mcRoot;
   var _mcScreenMng;
   var _mcSmartPopup;
   var _oParams;
   var _sfxClick;
   var bOldAccount;
   var connectTimeout;
   var lastScreen;
   var loginVariants;
   var regTimeout;
   function CWebRegistrationPopUp()
   {
      super();
      this._mcPopup.type = "web_registration";
      this.init();
   }
   function init(Void)
   {
      super.init();
      this._oParams = this._mcPopup.oParams;
      this.loginVariants = "";
      this.lastScreen = "";
      this.bOldAccount = false;
      this._aBtnLabels.yes_btn = this._MsgMng.getMsgById("web_reg_yes1");
      this._aBtnLabels.have_btn = this._MsgMng.getMsgById("web_reg_have");
      this._aBtnLabels.no_btn = this._MsgMng.getMsgById("web_reg_no1");
      this._aBtnLabels.yes2_btn = this._MsgMng.getMsgById("web_reg_yes2");
      this._aBtnLabels.no2_btn = this._MsgMng.getMsgById("web_reg_no2");
      this._mcPopup._visible = true;
   }
   function initAskScreen(Void)
   {
      this._mcMainMenu = this._mcScreenMng.getScreenByType("main_menu").container.container;
      var _loc2_ = this._MsgMng.getMsgById("web_reg_invite1");
      this._mcSmartPopup.msg_txt.text = _loc2_;
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.yes_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnReg);
      this._mcSmartPopup.have_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnHave);
      this._mcSmartPopup.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnNo);
      this.bOldAccount = false;
   }
   function clickOnNo(Void)
   {
      this._sfxClick.playSound(1);
      var _loc2_ = this._MsgMng.getMsgById("web_reg_invite2");
      this._mcSmartPopup.msg_txt.text = _loc2_.toUpperCase();
      this._mcSmartPopup.no_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.setFocus("focus_txt");
   }
   function clickOnReg(Void)
   {
      this._sfxClick.playSound(1);
      this._mcPopupMng.closePopup(this._mcPopupMng.getPopupByType("login"));
      this._mcSmartPopup.gotoAndStop("reg");
   }
   function clickOnHave(Void)
   {
      this._sfxClick.playSound(1);
      this._mcPopupMng.closePopup(this._mcPopupMng.getPopupByType("login"));
      this._mcSmartPopup.gotoAndStop("have");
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
   function clickOnRegister(Void)
   {
      this._sfxClick.playSound(1);
      this._mcSmartPopup.gotoAndStop("checking");
      this.createPlayer();
   }
   function createPlayer(Void)
   {
      var _loc3_;
      if(!this._mcRoot.ArkOne.isConnected())
      {
         this._mcRoot.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onGuestLogin);
         _loc3_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
         _global.clearTimeout(this.connectTimeout);
         this.connectTimeout = _global.setTimeout(this,"connectFiled",_loc3_ * 1000);
         this._mcRoot.connectArkone(new Object({guest:1}));
      }
      else
      {
         this.sendRegisterUser();
      }
   }
   function connectFiled(doc)
   {
      _global.clearTimeout(this.connectTimeout);
      var _loc3_;
      if(this._oParams.closeEvent != null)
      {
         _loc3_ = this._oParams.closeEvent.owner[this._oParams.closeEvent.method];
         _loc3_.apply(this._oParams.closeEvent.owner,this._oParams.closeEvent.args);
      }
      this._mcPopupMng.openPopup("big",this._MsgMng.getMsgById("web_reg_failed"),15);
      this.closePopup();
   }
   function sendRegisterUser(Void)
   {
      var _loc3_ = utils.storages.CStaticStorage.getData("REGISTRATE_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("REGISTRATE_TIMEOUT")) : 15;
      _global.clearTimeout(this.regTimeout);
      this.regTimeout = _global.setTimeout(this,"registrationFailed",_loc3_ * 1000);
      this._mcRoot.ArkOne.setUser(new Object({login:this._oParams.playerData.gname,password:this._oParams.playerData.password,guest:0,sq:this._oParams.playerData.hintQ,sa:this._oParams.playerData.hintA}));
      this._mcRoot.UserPlugin.onUserRegistrate = utils.delegate.DelegateX.create(this,this.onWebUserRegistrate);
      this._mcRoot.UserPlugin.sendRegisterUserRequest();
   }
   function registrationFailed(Void)
   {
      this._mcPopupMng.openPopup("big",this._MsgMng.getMsgById("web_reg_failed"),5);
      this.clickOnClose();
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
         this.showLastScreen();
      }
      else
      {
         this._mcRoot.createUserPlugin();
         this.sendRegisterUser();
      }
   }
   function onWebUserRegistrate(doc)
   {
      utils.storages.CStaticStorage.setData("server_enabled",true);
      _global.clearTimeout(this.connectTimeout);
      _global.clearTimeout(this.regTimeout);
      var _loc6_ = doc.attributes.r;
      var _loc7_;
      var _loc4_;
      var _loc3_;
      switch(_loc6_)
      {
         case "0":
            _loc7_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
            this.connectTimeout = _global.setTimeout(this,"connectFiled",_loc7_ * 1000);
            this._mcRoot.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onWebUserLogin);
            this._mcRoot.createUserPlugin();
            this._mcRoot.connectArkone(new Object({login:this._oParams.playerData.gname,password:this._oParams.playerData.password,guest:0,sq:this._oParams.playerData.hintQ,sa:this._oParams.playerData.hintA}));
            return;
         case "1":
            this.loginVariants = "";
            _loc4_ = 1;
            while(_loc4_ <= 10)
            {
               _loc3_ = doc.attributes["n" + _loc4_];
               if(_loc3_ == null)
               {
                  break;
               }
               this.loginVariants += this.loginVariants != "" ? ", " + _loc3_ : _loc3_;
               _loc4_ = _loc4_ + 1;
            }
            this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("web_reg_exists"),5);
            this._mcRoot.ArkOne.disconnect();
            this.showLastScreen();
            return;
         default:
            this._mcPopupMng.openPopup("big",this._MsgMng.getMsgById("web_reg_failed"),5);
            this._mcRoot.ArkOne.disconnect();
            this.showLastScreen();
            return;
      }
   }
   function onWebUserLogin(doc)
   {
      CLogger.trace("CWebRegistrationPopUp:onWebUserLogin: ");
      utils.storages.CStaticStorage.setData("server_enabled",true);
      _global.clearTimeout(this.connectTimeout);
      var _loc3_ = doc.attributes.r;
      var _loc0_;
      if((_loc0_ = _loc3_) !== "0")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("web_login_r" + _loc3_),5);
         this.showLastScreen();
      }
      else
      {
         this._mcRoot.ArkOne.onAnotherLogin = utils.delegate.DelegateX.create(this._mcRoot,this._mcRoot.onAnotherLogin);
         this._mcRoot.createUserPlugin();
         if(this.bOldAccount)
         {
            this._mcPopupMng.openSmartPopup("profile",{type:"get_v",visible:false,owner:this,fun:"onSuccessfulLogin",data:this._User.data_xml != null});
         }
         else
         {
            this.onSuccessfulLogin();
         }
      }
   }
   function onSuccessfulLogin(doc)
   {
      CLogger.trace("CWebRegistrationPopUp:onSuccessfulLogin: " + this._User.bHasProfile + "  t=" + getTimer());
      if(!this._User.bHasProfile)
      {
         this._User.createPlayerProfile(this._oParams.playerData);
         _global.setTimeout(this,"onSuccessfulLogin",1000,doc);
         return undefined;
      }
      CLogger.trace("CWebRegistrationPopUp:onSuccessfulLogin: " + (this._User.data_xml != null));
      var _loc3_;
      if(this._User.data_xml != null)
      {
         this._mcRoot.UserPlugin.sendChangePhoneStatus(String(Number(this._User.hasCPhone())));
         _loc3_ = Number(utils.storages.CStaticStorage.getData("OPTIONS_AUTOSAVE"));
         if(_loc3_ == 1 || _loc3_ == null || isNaN(_loc3_))
         {
            this._mcPopupMng.openSmartPopup("profile",{type:"web_reg",visible:false,sid:0,owner:this._mcRoot,fun:"openMainMenu",data:true});
         }
      }
      this._User.localLogin(this._oParams.playerData);
      this._mcRoot.UserPlugin.sendBuddyListRequest();
      this._User.updateUserRegInfo(this._oParams.playerData);
      this._mcRoot.toolBar_mc.chatMng_mc.setStatus(this._mcRoot.toolBar_mc.chatMng_mc.getStatus());
      this._mcRoot.toolBar_mc.online_mc._visible = true;
      this._mcRoot.toolBar_mc.initChatBtn();
      var _loc4_;
      if(this._oParams.okEvent != null)
      {
         _loc4_ = this._oParams.okEvent.owner[this._oParams.okEvent.method];
         _loc4_.apply(this._oParams.okEvent.owner,this._oParams.okEvent.args);
      }
      _global.setTimeout(this,"closePopup",100);
   }
   function clickOnConfirm(Void)
   {
      this._sfxClick.playSound(1);
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.name_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.password1_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.hintQ_txt))
      {
         return undefined;
      }
      if(!this._mcRoot.Format.checkNaughty(this._mcSmartPopup.hintA_txt))
      {
         return undefined;
      }
      var _loc3_ = this._mcSmartPopup.name_txt.text.toUpperCase();
      var _loc2_ = this._mcSmartPopup.password1_txt.text.toUpperCase();
      var _loc4_ = this._mcSmartPopup.password2_txt.text.toUpperCase();
      var _loc9_ = this._mcSmartPopup.hintQ_txt.text.toUpperCase();
      var _loc8_ = this._mcSmartPopup.hintA_txt.text.toUpperCase();
      var _loc5_ = this._oParams.playerData.savepassword != null ? this._oParams.playerData.savepassword : 1;
      if(_loc3_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_err"),5);
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(!this._User.bHasProfile && this._mcRoot.UserList.getUserBy("name",_loc3_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_dbl"),5);
         this._mcSmartPopup.name_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(this._mcRoot.UserList.getUserBy("gname",_loc3_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_dbl"),5);
         this._mcSmartPopup.name_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(this._DataMng.getNormalFunkeyByName(_loc3_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_fnk"),5);
         Selection.setFocus(this._mcSmartPopup.name_txt);
         return undefined;
      }
      if(_loc2_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         this._mcSmartPopup.password1_txt.text = "";
         this._mcSmartPopup.password2_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.password1_txt);
         return undefined;
      }
      if(_loc2_.toLowerCase() != _loc4_.toLowerCase())
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass2_err"),5);
         this._mcSmartPopup.password1_txt.text = "";
         this._mcSmartPopup.password2_txt.text = "";
         Selection.setFocus(this._mcSmartPopup.password2_txt);
         return undefined;
      }
      if(_loc9_.length < 1)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_hq_err"),5);
         Selection.setFocus(this._mcSmartPopup.hintQ_txt);
         return undefined;
      }
      if(_loc8_.length < 1)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_ha_err"),5);
         Selection.setFocus(this._mcSmartPopup.hintA_txt);
         return undefined;
      }
      this._oParams.playerData = {name:(!this._User.bHasProfile ? _loc3_ : this._oParams.playerData.name),password:_loc2_,savepassword:_loc5_,hintQ:_loc9_,hintA:_loc8_,gname:_loc3_};
      this._mcSmartPopup.gotoAndStop("confirm");
   }
   function clickOnDecline(Void)
   {
      this._sfxClick.playSound(1);
      this._mcSmartPopup.gotoAndStop("reg");
   }
   function initRegScreen(Void)
   {
      var _loc2_ = "";
      this.lastScreen = "reg";
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnConfirm);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.createHeader_mc.create_lbl.setStyle("color",10079487);
      this._mcSmartPopup.createHeader_mc.create_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.createHeader_mc.create_lbl.text = this._MsgMng.getMsgById("mm_c_create");
      this._mcSmartPopup.name_lbl.setStyle("color",16777215);
      this._mcSmartPopup.name_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.name_lbl.text = this._MsgMng.getMsgById("mm_c_gname");
      this._mcSmartPopup.pass1_lbl.setStyle("color",16777215);
      this._mcSmartPopup.pass1_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.pass1_lbl.text = this._MsgMng.getMsgById("mm_c_pass1");
      this._mcSmartPopup.pass2_lbl.setStyle("color",16777215);
      this._mcSmartPopup.pass2_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.pass2_lbl.text = this._MsgMng.getMsgById("mm_c_pass2");
      this._mcSmartPopup.hq_lbl.setStyle("color",16777215);
      this._mcSmartPopup.hq_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.hq_lbl.text = this._MsgMng.getMsgById("mm_c_hq");
      this._mcSmartPopup.ha_lbl.setStyle("color",16777215);
      this._mcSmartPopup.ha_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.ha_lbl.text = this._MsgMng.getMsgById("mm_c_ha");
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this.setDefaultFont(this._mcSmartPopup.password1_txt);
      this.setDefaultFont(this._mcSmartPopup.password2_txt);
      this.setDefaultFont(this._mcSmartPopup.hintA_txt);
      this.setDefaultFont(this._mcSmartPopup.hintQ_txt);
      this.setDefaultFont(this._mcSmartPopup.variants_txt);
      this._mcSmartPopup.name_txt.text = "";
      this._mcSmartPopup.name_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.hintA_txt.restrict = "A-Za-z0-9 ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.hintQ_txt.restrict = "A-Za-z0-9 ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.name_txt.tabEnabled = true;
      this._mcSmartPopup.password1_txt.tabEnabled = true;
      this._mcSmartPopup.password2_txt.tabEnabled = true;
      this._mcSmartPopup.hintQ_txt.tabEnabled = true;
      this._mcSmartPopup.hintA_txt.tabEnabled = true;
      this._mcSmartPopup.name_txt.tabIndex = 0;
      this._mcSmartPopup.password1_txt.tabIndex = 1;
      this._mcSmartPopup.password2_txt.tabIndex = 2;
      this._mcSmartPopup.hintQ_txt.tabIndex = 3;
      this._mcSmartPopup.hintA_txt.tabIndex = 4;
      this._mcSmartPopup.ok_btn.tabEnabled = false;
      this._mcSmartPopup.close_btn.tabEnabled = false;
      this._mcSmartPopup.name_lbl.tabEnabled = false;
      this._mcSmartPopup.pass1_lbl.tabEnabled = false;
      this._mcSmartPopup.pass2_lbl.tabEnabled = false;
      this._mcSmartPopup.hq_lbl.tabEnabled = false;
      this._mcSmartPopup.ha_lbl.tabEnabled = false;
      this._mcSmartPopup.variants_txt.tabEnabled = false;
      this._oParams.playerData.name == null ? "" : (this._mcSmartPopup.name_txt.text = this._oParams.playerData.name);
      this._oParams.playerData.password == null ? "" : (this._mcSmartPopup.password1_txt.text = this._oParams.playerData.password);
      this._oParams.playerData.password == null ? "" : (this._mcSmartPopup.password2_txt.text = this._oParams.playerData.password);
      this._oParams.playerData.hintQ == null ? "" : (this._mcSmartPopup.hintQ_txt.text = this._oParams.playerData.hintQ);
      this._oParams.playerData.hintA == null ? "" : (this._mcSmartPopup.hintA_txt.text = this._oParams.playerData.hintA);
      if(this.loginVariants != "")
      {
         this._mcSmartPopup.variants_txt.text = String(this._MsgMng.getMsgById("web_reg_variants",[this.loginVariants])).toUpperCase();
      }
      this._mcSmartPopup.setFocus("name_txt");
      Selection.setSelection(0,0);
      this.bOldAccount = false;
   }
   function initHaveScreen(Void)
   {
      var _loc2_;
      this.lastScreen = "have";
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnLogin);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnClose);
      this._mcSmartPopup.createHeader_mc.create_lbl.setStyle("color",10079487);
      this._mcSmartPopup.createHeader_mc.create_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.createHeader_mc.create_lbl.text = this._MsgMng.getMsgById("mm_c_have");
      this._mcSmartPopup.name_lbl.setStyle("color",16777215);
      this._mcSmartPopup.name_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.name_lbl.text = this._MsgMng.getMsgById("mm_c_gname");
      this._mcSmartPopup.pass1_lbl.setStyle("color",16777215);
      this._mcSmartPopup.pass1_lbl.setStyle("fontSize",16);
      this._mcSmartPopup.pass1_lbl.text = this._MsgMng.getMsgById("mm_c_pass1");
      this.setDefaultFont(this._mcSmartPopup.name_txt);
      this.setDefaultFont(this._mcSmartPopup.password1_txt);
      this._mcSmartPopup.name_txt.text = "";
      this._mcSmartPopup.name_txt.restrict = "A-Za-z0-9ÇüéâäàåçêëèïîìÄÅÉæÆôöòûùÿÖÜøØáíóúñÑÁÂÀãÃðÐÊËÈıÍÎÏÌÓßÔÒõÕþÞÚÛÙýÝ";
      this._mcSmartPopup.name_txt.tabEnabled = true;
      this._mcSmartPopup.password1_txt.tabEnabled = true;
      this._mcSmartPopup.name_txt.tabIndex = 0;
      this._mcSmartPopup.password1_txt.tabIndex = 1;
      this._mcSmartPopup.name_txt.text = this._oParams.playerData.name == null ? "" : this._oParams.playerData.name;
      this._mcSmartPopup.ok_btn.tabEnabled = false;
      this._mcSmartPopup.close_btn.tabEnabled = false;
      this._mcSmartPopup.name_lbl.tabEnabled = false;
      this._mcSmartPopup.pass1_lbl.tabEnabled = false;
      this.bOldAccount = true;
   }
   function clickOnLogin(Void)
   {
      this._sfxClick.playSound(1);
      var _loc3_ = this._mcSmartPopup.name_txt.text.toUpperCase();
      var _loc8_ = this._mcSmartPopup.password1_txt.text.toUpperCase();
      if(_loc3_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_err"),5);
         this._mcSmartPopup.setFocus("name_txt");
         return undefined;
      }
      if(!this._User.bHasProfile && this._mcRoot.UserList.getUserBy("name",_loc3_) != null)
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_name_dbl"),5);
         this._mcSmartPopup.name_txt.text = "";
         this._mcSmartPopup.setFocus("name_txt");
         return undefined;
      }
      if(_loc8_ == "")
      {
         this._mcPopupMng.openPopup("small",this._MsgMng.getMsgById("mm_c_pass1_err"),5);
         this._mcSmartPopup.password1_txt.text = "";
         this._mcSmartPopup.setFocus("password1_txt");
         return undefined;
      }
      CLogger.trace("CWebRegistrationPopUp:clickOnLogin: " + this._User.data_xml);
      if(this._User.data_xml == null)
      {
         this._oParams.playerData = {name:_loc3_,password:_loc8_,savepassword:1,hintQ:"",hintA:"",gname:_loc3_};
      }
      else
      {
         this._oParams.playerData.password = _loc8_;
         this._oParams.playerData.gname = _loc3_;
      }
      this._mcSmartPopup.gotoAndStop("checking");
      var _loc4_ = utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT") != null ? Number(utils.storages.CStaticStorage.getData("LOGIN_TIMEOUT")) : 15;
      _global.clearTimeout(this.connectTimeout);
      this.connectTimeout = _global.setTimeout(this,"connectFiled",_loc4_ * 1000);
      this._mcRoot.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,this.onWebUserLogin);
      this._mcRoot.createUserPlugin();
      this._mcRoot.connectArkone(new Object({login:_loc3_,password:_loc8_,guest:0,sq:this._oParams.playerData.hintQ,sa:this._oParams.playerData.hintA}));
   }
   function initCheckingScreen(Void)
   {
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("web_reg_checking");
   }
   function initConfirmScreen(Void)
   {
      this.setDefaultFont(this._mcSmartPopup.msg_txt);
      this._mcSmartPopup.msg_txt.text = this._MsgMng.getMsgById("web_reg_correct",[this._oParams.playerData.gname]);
      this._mcSmartPopup.yes2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnRegister);
      this._mcSmartPopup.no2_btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnDecline);
   }
   function showLastScreen(Void)
   {
      if(this.lastScreen == "reg")
      {
         this.bOldAccount = false;
         this._mcSmartPopup.gotoAndStop("reg");
      }
      else if(this.lastScreen == "have")
      {
         this.bOldAccount = true;
         this._mcSmartPopup.gotoAndStop("have");
      }
      else
      {
         this.bOldAccount = false;
         this._mcSmartPopup.gotoAndStop("ask");
      }
   }
}
