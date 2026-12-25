class controls.popup.menu.CMainMenuPopUp extends CPopup
{
   var credits_btn;
   var credits_str;
   var fs_str;
   var loadProf_btn;
   var loadProf_str;
   var mess_cl;
   var owner;
   var quit_btn;
   var quit_str;
   var reg_btn;
   var reg_str;
   var returnMm_str;
   var return_btn;
   var root;
   var saveProf_btn;
   var saveProf_str;
   var st_mc;
   var wv_str;
   function CMainMenuPopUp(Void)
   {
      super();
   }
   function init(Void)
   {
      this.mess_cl = this.getMsgMng();
      this.wv_str = this.mess_cl.getMsgById("label_m_wind");
      this.fs_str = this.mess_cl.getMsgById("label_m_full");
      this.reg_str = this.mess_cl.getMsgById("label_m_reg");
      this.returnMm_str = this.mess_cl.getMsgById("label_m_mm");
      this.credits_str = this.mess_cl.getMsgById("label_m_cred");
      this.loadProf_str = this.mess_cl.getMsgById("label_m_lprof");
      this.saveProf_str = this.mess_cl.getMsgById("label_m_sprof");
      this.quit_str = this.mess_cl.getMsgById("label_m_quit");
      var _loc4_ = Number(utils.storages.CStaticStorage.getData("OPTIONS_FULLSCREEN"));
      if(_loc4_)
      {
         this.st_mc.gotoAndStop("wv");
      }
      else
      {
         this.st_mc.gotoAndStop("fs");
      }
      if(this.root.User.hasWebRegistration())
      {
         this.reg_btn.enabled = false;
      }
      var _loc3_ = Boolean(utils.storages.CStaticStorage.getData("server_enabled")) && this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged;
      this.loadProf_btn.enabled = _loc3_;
      this.saveProf_btn.enabled = _loc3_;
      super.init();
   }
   function onScreenTypeClick(__type)
   {
      utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",__type);
      this.root.popupMng_mc.playClickSFX();
      this.root.Comm.sendFullScreen(__type);
      fscommand("fullscreen",__type);
      if(__type)
      {
         this.st_mc.gotoAndStop("wv");
      }
      else
      {
         this.st_mc.gotoAndStop("fs");
      }
      this.saveOptions(__type);
   }
   function onCreateClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.root.User.bHasProfile = true;
      this.root.popupMng_mc.openSmartPopup("web_registration",{});
      super.clickOnClose();
   }
   function onMainMenuClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.root.userLogout({type:"exit",visible:true,owner:this.root,fun:"openMainMenu"});
      super.clickOnClose();
   }
   function onCreditsClick()
   {
      this.root.popupMng_mc.playClickSFX();
      this.owner.openPopup("credits","");
      this.clickOnClose();
   }
   function onSaveProfileClick()
   {
      if(Number(utils.storages.CStaticStorage.getData("IS_PROFILE_INVALID")) == 0)
      {
         this.root.popupMng_mc.openSmartPopup("profile",null);
      }
      else
      {
         this.root.popupMng_mc.openPopup("small",this.mess_cl.getMsgById("popup_prof_save_old"));
      }
      this.clickOnClose();
   }
   function onQuitGameClick()
   {
      this.root.onQuitGameClick();
      this.clickOnClose();
   }
   function saveOptions(__type)
   {
      var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"fullscreen",true);
      if(_loc3_ == null)
      {
         _loc3_ = this.root.User.addNewNode(_loc2_,"fullscreen");
      }
      _loc3_.attributes.value = __type;
      this.root.Comm.saveData("system","options",_loc2_);
   }
   function setLabelForMe(__btn, __txt, __state)
   {
      if(!__btn.enabled)
      {
         __txt.textColor = 6710886;
      }
      var _loc3_ = __txt.getTextFormat();
      _loc3_.font = "DefFont_bi";
      __txt.setTextFormat(_loc3_);
      __txt.setNewTextFormat(_loc3_);
      __txt.embedFonts = true;
      switch(__btn)
      {
         case this.st_mc.fs_btn:
            __txt.text = this.fs_str;
            break;
         case this.st_mc.wv_btn:
            __txt.text = this.wv_str;
            break;
         case this.return_btn:
            __txt.text = this.returnMm_str;
            break;
         case this.reg_btn:
            __txt.text = this.reg_str;
            break;
         case this.credits_btn:
            __txt.text = this.credits_str;
            break;
         case this.loadProf_btn:
            __txt.text = this.loadProf_str;
            break;
         case this.saveProf_btn:
            __txt.text = this.saveProf_str;
            break;
         case this.quit_btn:
            __txt.text = this.quit_str;
         default:
            return;
      }
   }
}
