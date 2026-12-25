class controls.popup.profile.CGalaxyProfilePopUp extends CSmartPopup
{
   function CGalaxyProfilePopUp()
   {
      super();
      this.init();
   }
   function init(Void)
   {
      this.init_obj = this._mcPopup.oParams;
      this.message_cls = this._mcPopupMng.MsgMng;
      this._mcPopup.type = "profile";
      this.ArkOne = this._mcRoot.ArkOne;
      this.startTxtY_num = this._mcSmartPopup.msg_txt._y;
      this.createProfilePlugin();
      this.initEvent();
      this.setMessage(this.message_cls.getMsgById("popup_prof_check"));
      this.setBtnVisible(false);
      this.maxLength_num = 1000;
      this.part_arr = new Array();
      this.partCnt_num = 0;
      this._mcPopup._visible = this.init_obj != null ? this.init_obj.visible : true;
      utils.storages.CStaticStorage.setData("IS_PROFILE_INVALID", 0);
      if(this.init_obj.type == "stat")
      {
         this.saveStatistics();
      }
      else
      {
         utils.storages.CStaticStorage.setData("NOT_CLOSE", 1);
         this.GalaxyPlugin.sendProfileVersionRequest();
      }
      var _loc3_ = utils.storages.CStaticStorage.getData("GETPROFILE_TIMEOUT") == null ? 15 : Number(utils.storages.CStaticStorage.getData("GETPROFILE_TIMEOUT"));
      this.failureTimeout_num = _global.setTimeout(this, "onFailedProfileVersion", _loc3_ * 1000);
   }
   function initEvent(Void)
   {
      this._mcSmartPopup.ok_btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnOk);
      this._mcSmartPopup.close_btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnClose);
      this.GalaxyPlugin.onConnectService = utils.delegate.DelegateX.create(this, this.onConnectProfilePlugin);
      this.GalaxyPlugin.onReceiveResults = utils.delegate.DelegateX.create(this, this.onReceiveResults);
      this.GalaxyPlugin.onReceiveSaveProfile = utils.delegate.DelegateX.create(this, this.onReceiveSaveProfile);
      this.GalaxyPlugin.onReceiveLoadProfile = utils.delegate.DelegateX.create(this, this.onReceiveLoadProfile);
      this.GalaxyPlugin.onReceiveGalaxyError = utils.delegate.DelegateX.create(this, this.onReceiveGalaxyError);
      this.GalaxyPlugin.onReceiveProfileVersion = utils.delegate.DelegateX.create(this, this.onReceiveProfileVersion);
      this.GalaxyPlugin.onReceiveStatisticVersion = utils.delegate.DelegateX.create(this, this.onReceiveStatisticVersion);
   }
   function saveStatistics(Void) /*: 3 0 */
   {
      this.ArkOne.onUserLogin = utils.delegate.DelegateX.create(this, this.savingStart);
      this._mcRoot.connectArkone(new Object({guest: 1}));
   }
   function createProfilePlugin(Void)
   {
      this.GalaxyPlugin = new Arkone.Plugins.CGalaxyPlugin(this.ArkOne, "h", String(utils.storages.CStaticStorage.getData("ARKONE_GALAXYPLUGINID")), "0", true);
      this.ArkOne.addPlugin(this.GalaxyPlugin);
      this.GalaxyPlugin.setPingTimeout(0);
   }
   function destroyProfilePlugin(Void)
   {
      if(this.GalaxyPlugin != null)
      {
         this.ArkOne.removePlugin(this.GalaxyPlugin);
         delete this.GalaxyPlugin;
         this.GalaxyPlugin = null;
      }
   }
   function savingStart(Void)
   {
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      var _loc3_ = this._User.getUserId().toString();
      this.GalaxyPlugin.sendStatisticVersionRequest(_loc3_ == null || _loc3_ == "" ? "0" : _loc3_);
   }
   function savingSend(Void)
   {
      var _loc7_ = this.init_obj.type != "stat" ? this._User.getData() : this._User.getProfileStats();
      var _loc5_ = this._User.updateItemByStats(_loc7_);
      var _loc6_ = Math.ceil(_loc5_.length / this.maxLength_num);
      for(var _loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
      {
         this.part_arr.push({id: _loc2_ + 1, str: _loc5_.substr(this.maxLength_num * _loc2_, this.maxLength_num)});
      }
      this.partCnt_num = this.part_arr.length + 1;
      this._mcSmartPopup.gotoAndStop("progress");
      this.updateLoader(0);
      this.setBtnVisible(false);
      this.setMessage(this.message_cls.getMsgById("popup_prof_save_pr"));
      this.GalaxyPlugin.sendSaveProfileRequest(this.part_arr.length);
   }
   function savingProgress(Void)
   {
      var _loc2_ = this.part_arr.pop();
      this.GalaxyPlugin.sendSaveProfilePartRequest(_loc2_.id, _loc2_.str);
   }
   function loadingStart(Void)
   {
      this._mcSmartPopup.gotoAndStop("progress");
      this.updateLoader(10);
      this.setMessage(this.message_cls.getMsgById("popup_prof_load_pr"));
      this.setBtnVisible(false);
      this.GalaxyPlugin.sendLoadProfileRequest();
   }
   function processComplete(__type, __autoClose, __time)
   {
      CLogger.trace("CGalaxyProfilePopUp:: processComplete: " + __type + "  " + __autoClose);
      if(this.init_obj.type == "stat")
      {
         this.GalaxyPlugin.onConnectService = null;
         this.ArkOne.disconnect();
      }
      if(!this._mcPopup._visible)
      {
         this.closePopup();
      }
      this._mcSmartPopup.gotoAndStop("complite");
      this.setMessage(this.message_cls.getMsgById("popup_prof_" + __type));
      if(__autoClose != null && __autoClose)
      {
         _global.setTimeout(this, "closePopup", __time == null ? 3000 : __time);
         return;
      }
      this.actionType_str = "complite";
      this.setBtnVisible(true);
   }
   function onReceiveStatisticVersion(doc)
   {
      this._User.setUserId(doc.attributes.id);
      this.savingSend();
   }
   function onReceiveProfileVersion(doc)
   {
      CLogger.trace("CGalaxyProfilePopUp::onReceiveProfileVersion: type=" + this.init_obj.type + " xml=" + doc + "  t=" + getTimer());
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      var _loc3_ = Number(doc.attributes.v);
      var _loc4_ = this.init_obj.sid == null ? Number(this._mcRoot.User.getProfileId()) : this.init_obj.sid;
      CLogger.trace("CGalaxyProfilePopUp::onReceiveProfileVersion: curV_num=" + _loc4_ + " newV_num" + _loc3_);
      if(this.init_obj.type == "get_v")
      {
         this._mcRoot.popupMng_mc.getPopupByType("web_registration").content_mc.code_mc.bOldAccount = false;
         if(_loc3_ == 0 || _loc3_ == null)
         {
            if(this.init_obj.data)
            {
               this._mcRoot.popupMng_mc.openPopup("small", this._mcRoot.MsgMng.getMsgById("popup_prof_e_np"));
            }
            else
            {
               this.init_obj.fun = null;
               this._mcRoot.popupMng_mc.openPopup("small", this._mcRoot.MsgMng.getMsgById("popup_prof_e_np"), 15, this._mcRoot, "openMainMenu");
            }
            this.init_obj.type = "exit";
            this._mcRoot.popupMng_mc.getPopupByType("web_registration").content_mc.code_mc.closePopup();
            this._mcRoot.forceUserLogout();
         }
         else
         {
            CLogger.trace("CGalaxyProfilePopUp:: fun=" + this.init_obj.fun);
            this.init_obj.owner[this.init_obj.fun]();
         }
         this.closePopup();
         return;
      }
      if(_loc3_ > _loc4_)
      {
         utils.storages.CStaticStorage.setData("IS_PROFILE_INVALID", 1);
         if(this.init_obj.type == "auto")
         {
            if(_loc4_ > 0)
            {
               this.setMessage(this.message_cls.getMsgById("popup_prof_save_old_load"));
               this.actionType_str = "start_load";
               this.setBtnVisible(true);
            }
            else
            {
               this.loadingStart();
            }
            if(!this._mcPopup._visible)
            {
               this._mcPopup._visible = true;
            }
         }
         else if(this.init_obj.type == "web_reg")
         {
            this.init_obj.type = "exit";
            this._mcPopup._visible = true;
            this.processComplete("relogin", true);
         }
         else
         {
            this.processComplete("save_old", true);
         }
      }
      else
      {
         if(this.init_obj.type == "web_reg")
         {
            this.init_obj.type = "save";
         }
         if(this.init_obj.type == "auto")
         {
            _global.setTimeout(this.init_obj.owner, this.init_obj.fun, 500, this.init_obj.xml, "save");
            this.closePopup();
         }
         else if(this.init_obj.type == "save" || this.init_obj.type == "exit")
         {
            this.savingStart();
         }
         else
         {
            this.setMessage(this.message_cls.getMsgById("popup_prof_save_cur"));
            this.actionType_str = "start_save";
            this.setBtnVisible(true);
         }
      }
   }
   function onReceiveLoadProfile(doc)
   {
      CLogger.trace("CGalaxyProfilePopUp::onReceiveLoadProfile: " + doc + "  t=" + getTimer());
      this.updateLoader(90);
      this.init_obj.new_xml = doc;
      this.init_obj.new_xml.attributes.name = this.init_obj.xml.attributes.name;
      this.GalaxyPlugin.onReceiveProfileVersion = utils.delegate.DelegateX.create(this, this.onReceiveProfileVersionForLoad, doc);
      this.GalaxyPlugin.sendProfileVersionRequest();
   }
   function onReceiveProfileVersionForLoad(doc)
   {
      CLogger.trace("CGalaxyProfilePopUp::onReceiveProfileVersionForLoad: " + doc + "  t=" + getTimer());
      this.init_obj.owner[this.init_obj.fun](this.init_obj.new_xml);
      this._mcRoot.User.setProfileId(doc.attributes.v);
      this.updateLoader(100);
      utils.storages.CStaticStorage.setData("IS_PROFILE_INVALID", 0);
      _global.setTimeout(this, "processComplete", 500, "load_cm", this.init_obj.type == "auto");
   }
   function onReceiveSaveProfile(doc)
   {
      CLogger.trace("CGalaxyProfilePopUp::onReceiveSaveProfile: " + doc + "  t=" + getTimer());
      this._mcRoot.User.setProfileId(doc.attributes.v);
      this.updateLoader(100);
      _global.setTimeout(this, "processComplete", 500, "save_cm", this.init_obj.type == "exit" || this.init_obj.type == "save");
   }
   function onReceiveResults(doc)
   {
      var _loc2_ = 100 - this.part_arr.length * 100 / this.partCnt_num;
      this.updateLoader(Math.round(_loc2_));
      this.savingProgress();
   }
   function onReceiveGalaxyError(doc)
   {
      CLogger.trace("CGalaxyProfilePopUp::onReceiveGalaxyError: " + doc + "  t=" + getTimer());
      this.setDefaultData();
      var _loc2_ = doc.attributes.r;
      switch(_loc2_)
      {
         case "-0":
            break;
         default:
            this.processComplete("e_dc", this.init_obj.type == "exit");
            break;
      }
   }
   function onConnectProfilePlugin(__bln)
   {
      if(!__bln)
      {
         this.setDefaultData();
         this.processComplete("e_dc", this.init_obj.type == "exit");
      }
   }
   function onFailedProfileVersion(Void)
   {
      _global.clearTimeout(this.failureTimeout_num);
      this.failureTimeout_num = null;
      if(this.init_obj.type != "stat")
      {
         this._mcPopup._visible = true;
         this.setDefaultData();
      }
      this.processComplete("e_sd", true, 1000);
   }
   function setDefaultData(Void)
   {
      if((this.init_obj.type == "auto" || this.init_obj.type == "save") && this.init_obj.xml != null)
      {
         this.init_obj.owner[this.init_obj.fun](this.init_obj.xml, "save");
         if(this._mcPopup._visible)
         {
            this._mcPopup._visible = true;
         }
      }
   }
   function clickOnOk(Void)
   {
      if(this.actionType_str == "start_save")
      {
         this.savingStart();
      }
      else if(this.actionType_str == "start_load")
      {
         this.loadingStart();
      }
      else
      {
         this.closePopup();
      }
   }
   function clickOnClose(Void)
   {
      if(this.actionType_str == "start_load")
      {
         this.setDefaultData();
      }
      this.closePopup();
   }
   function closePopup(Void)
   {
      CLogger.trace("CGalaxyProfilePopUp::closePopup: " + this.init_obj.type);
      this.destroyProfilePlugin();
      utils.storages.CStaticStorage.setData("NOT_CLOSE", 0);
      if(this.init_obj.type == "exit")
      {
         this.init_obj.owner[this.init_obj.fun](this.init_obj.xml, "save");
      }
      super.closePopup();
   }
   function setMessage(__str)
   {
      var _loc2_ = this._mcSmartPopup.msg_txt;
      _loc2_._y = this.startTxtY_num > _loc2_._y ? _loc2_._y : this.startTxtY_num;
      this.setDefaultFont(_loc2_);
      _loc2_.text = __str.toUpperCase();
      var _loc4_ = _loc2_._y;
      var _loc5_ = _loc2_._height;
      var _loc3_ = _loc2_.textHeight;
      _loc2_._y = _loc4_ + (_loc5_ - _loc3_) / 2;
   }
   function setBtnVisible(__bln)
   {
      this._mcSmartPopup.ok_btn._visible = __bln;
      this._mcSmartPopup.close_btn._visible = __bln;
   }
   function updateLoader(__percent)
   {
      this._mcSmartPopup.progressBar_mc.line._xscale = __percent;
      this._mcSmartPopup.progressBar_mc.percent_txt.text = __percent.toString() + "%";
   }
}
