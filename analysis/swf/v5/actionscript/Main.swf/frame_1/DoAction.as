function setDataMng(obj)
{
   User._DataMng = obj;
   utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA")).setDataMng(DataMng);
   Comm.loadData("system","trunk");
   Comm.loadData("system","ss_rooms");
}
function onLoadGameData(Void)
{
   createArkone();
   MsgMng.init();
   popupMng_mc.initSFX();
   toolBar_mc.map_mc.init();
   toolBar_mc.chatMng_mc.chatBoard_mc.initSounds();
   openMainMenu();
   if(this.hardware_mc != null)
   {
      CLogger.trace("MAIN::onLoadGameData: Hardware.showCheckingHardware");
      Hardware.showCheckingHardware("",this.hardware_mc.mes_id);
   }
   if(closePopup_mc != null)
   {
      openCloseWindow();
   }
}
function mainIsLoaded(Void)
{
   if(this.isLoaded)
   {
      return undefined;
   }
   CLogger.trace("MAIN::mainIsLoaded: Hardware.showCheckingHardware");
   Hardware.showCheckingHardware("Please wait\nwhile I check your\nU.B. ...","ch_1");
   Comm.sendLoaded();
   this.createEmptyMovieClip("dataMng_mc",this.getNextHighestDepth());
   dataMng_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_MISC") + "dataMng.swf");
   this.isLoaded = true;
}
function openIntro(Void)
{
   this.attachMovie("intro_mc","intro_mc",100100);
   this.intro_mc.container_mc.loadMovie("misc/splash.swf");
}
function closeIntro(Void)
{
   this.intro_mc.removeMovieClip();
}
function openMainMenu(Void)
{
   if(screenMng_mc.getScreenByType("main_menu") != null)
   {
      return undefined;
   }
   utils.storages.CStaticStorage.setData("mainmenu_loaded",true);
   screenMng_mc.closeAll();
   toolBar_mc._visible = false;
   toolBar_mc.online_mc._visible = false;
   toolBar_mc.chatMng_mc.setStatus(0);
   toolBar_mc.setFamiliar(null);
   popupMng_mc.clearMilestones();
   User.forceSaveProfile();
   User.init();
   QuestMng.reset();
   forceUserLogout();
   toolBar_mc.chatMng_mc.chatBoard_mc.removeAllTabs();
   toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
   screenMng_mc.openNewScreen("main_menu");
}
function closeMainMenu(Void)
{
   screenMng_mc.closeScreen(screenMng_mc.getScreenByType("main_menu"));
}
function forceUserLogout()
{
   CLogger.trace("Main.as::forceUserLogout:");
   if(ArkOne != null)
   {
      if(ArkOne.getUser().guest == 0)
      {
         ArkOne.setUser(new Object({login:"",password:"",guest:1,sq:"",sa:""}));
         ArkOne.disconnect();
      }
      if(UserPlugin != null)
      {
         ArkOne.removePlugin(UserPlugin);
         UserPlugin = null;
      }
      aBuddyList.removeAll();
   }
}
function startGame(Void)
{
   closeMainMenu();
   utils.storages.CStaticStorage.setData("check_login_update",true);
   var _loc1_ = utils.storages.CStaticStorage.getData("current_bitty");
   if(_loc1_ == null)
   {
      utils.storages.CStaticStorage.setData("current_bitty",utils.storages.CStaticStorage.getData("bitty_code"));
   }
   Hardware.checkNewFunkey();
}
function openDefaultScreen(Void)
{
   var _loc1_ = String(utils.storages.CStaticStorage.getData("DEF_SCREEN"));
   if(_loc1_ == "crib")
   {
      screenMng_mc.openNewScreen("crib");
   }
   else
   {
      toolBar_mc.setChatVisible(false);
      if(User.hasWebRegistration() && ArkOne.getUser().logged == false)
      {
         popupMng_mc.openPopup("small",MsgMng.getMsgById("offline_mode"),5);
      }
      QuestMng.init();
      screenMng_mc.openNewScreen("zone",{id:_loc1_,to:_loc1_,path:""});
      Promotion.showPromoCodePrize(XMLNode(utils.storages.CStaticStorage.getData("USER_PROFILE_XML")));
   }
}
function openCloseWindow()
{
   if(utils.storages.CStaticStorage.getData("NOT_CLOSE") == 1)
   {
      return undefined;
   }
   if(utils.storages.CStaticStorage.getData("playing_game"))
   {
      if(utils.storages.CStaticStorage.getData("playing_as3_game") == 1)
      {
         Comm.transitToAS3Game(new XML("<leaveradica />"));
         return undefined;
      }
   }
   var _loc2_ = this.MsgMng.getMsgById("quit_game");
   if(_loc2_ == null || _loc2_ == "")
   {
      _loc2_ = "Are you sure you want to quit?";
   }
   if(closePopup_mc == null)
   {
      closePopup_mc = this.attachMovie("closePopup_mc","closePopup_mc",100000);
   }
   closePopup_mc.refreshBtn();
   closePopup_mc.msg_txt.text = _loc2_.toUpperCase();
}
function doNotCloseRadica()
{
   closePopup_mc.removeMovieClip();
   closePopup_mc = null;
}
function closeRadica()
{
   if(screenMng_mc.getScreenByType("main_menu") != null)
   {
      Comm.sendRadicaClose();
   }
   else
   {
      closePopup_mc.removeMovieClip();
      screenMng_mc.closeAll();
      popupMng_mc.closeAll();
      userLogout({type:"exit",visible:true,owner:this,fun:"sendRadicaClose"});
   }
}
function sendRadicaClose()
{
   User.forceSaveProfile();
   Comm.sendRadicaClose();
}
function onQuitGameClick()
{
   this.popupMng_mc.playClickSFX();
   this.closeRadica();
}
function showDefaultUB()
{
   utils.storages.CStaticStorage.setData("current_bitty",{mCode:"FFFFFFF0",bCode:"00000000"});
   utils.storages.CStaticStorage.setData("bitty_code",{mCode:"FFFFFFF0",bCode:"00000000"});
   this.endGameUpdate();
}
function userLogout(oParams)
{
   var _loc2_ = Number(utils.storages.CStaticStorage.getData("OPTIONS_AUTOSAVE"));
   QuestMng.checkEvents("logout");
   User.clearInterval(this.User.timerInterval);
   User.forceSaveProfile();
   if((_loc2_ == 1 || _loc2_ == null || isNaN(_loc2_)) && Number(utils.storages.CStaticStorage.getData("IS_PROFILE_INVALID")) == 0 && Boolean(utils.storages.CStaticStorage.getData("server_enabled")) && this.ArkOne != null && this.ArkOne.getUser().guest == "0" && this.ArkOne.getUser().logged)
   {
      popupMng_mc.openSmartPopup("profile",oParams);
   }
   else
   {
      oParams.owner[oParams.fun]();
   }
}
function getInstId(Void)
{
   return sInstId;
}
function setInstId(__id)
{
   sInstId = __id != null ? __id : "";
   var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc1_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"installationid",true);
   if(_loc1_ != null && _loc1_.attributes.value != sInstId)
   {
      _loc1_.attributes.value = sInstId;
      Comm.saveOptions(_loc2_);
   }
}
function onStartUpdate()
{
   this.popUpUnknownFunkey_mc = null;
   openMainMenu();
   this.gameUpdate = true;
   startUpdate("cu_1","full");
   if(this.screenMng_mc.getTop().type != "main_menu")
   {
      this.screenMng_mc.getTop().setActive(false);
   }
}
function startUpdate(__mesId, __type)
{
   var _loc2_;
   if(__type == null)
   {
      endUpdate();
   }
   else
   {
      _loc2_ = this.MsgMng.getMsgById(__mesId);
      gCheckingUpdate(_loc2_ != "" ? _loc2_ : "Let me check to see if there\'s anything new in Terrapinia...",__type);
   }
}
function gCheckingUpdate(__mes, __type)
{
   if(this.update_mc == null)
   {
      this.attachMovie("update_mc","update_mc",99990);
      Comm.sendCheckUpdate(__type);
   }
}
function gCloseUpdate(__mes, __error)
{
   this.update_mc.removeMovieClip();
   if(this.gameUpdate && __error != null)
   {
      if(__error == "e")
      {
         this.popUpUnknownFunkey_mc = this.popupMng_mc.openPopup("big",this.MsgMng.getMsgById("update_close_ent"),0,this,"endGameUpdate",null,"endGameUpdate");
      }
      else if(__error == "s")
      {
         this.popUpUnknownFunkey_mc = this.popupMng_mc.openPopup("big",this.MsgMng.getMsgById("update_close_ser"),0,this,"endGameUpdate",null,"endGameUpdate");
      }
   }
   endUpdate();
}
function onCloseUpdate()
{
   var _loc2_;
   if(this.gameUpdate)
   {
      _loc2_ = utils.storages.CStaticStorage.getData("bitty_code");
      if(!(_loc2_.bCode == "00000000" && (_loc2_.mCode == "00000000" || _loc2_.mCode == "FFFFFFFF") || _loc2_.bCode == "FFFFFFFF"))
      {
         this.popUpUnknownFunkey_mc = this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("update_game_ub"),10);
         this.showDefaultUB();
         return undefined;
      }
      this.endGameUpdate();
   }
   else
   {
      endUpdate();
      Hardware.checkNewFunkey();
   }
}
function endGameUpdate(__type)
{
   update_mc.removeMovieClip();
   if(this.gameUpdate && __type == "empty")
   {
      this.popUpUnknownFunkey_mc = this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("update_no_new_update"),20);
      this.showDefaultUB();
      return undefined;
   }
   this.gameUpdate = false;
   if(screenMng_mc.getTop().type != "main_menu")
   {
      screenMng_mc.getTop().setActive(true);
   }
   var _loc2_ = utils.storages.CStaticStorage.getData("current_bitty");
   if(_loc2_ == null)
   {
      utils.storages.CStaticStorage.setData("current_bitty",utils.storages.CStaticStorage.getData("bitty_code"));
   }
   Hardware.checkNewFunkey();
}
function endUpdate(Void)
{
   if(Boolean(utils.storages.CStaticStorage.getData("check_login_update")))
   {
      utils.storages.CStaticStorage.setData("check_login_update",null);
      this.update_mc.removeMovieClip();
      openDefaultScreen();
   }
   if(needTrunkUpdate())
   {
      utils.storages.CStaticStorage.setData("CHECK_TRUNK_UPDATE",true);
      Comm.sendCheckTrunkUpdate();
   }
}
function getUpdateType(Void)
{
   var _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"full_date",true);
   var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"fast_date",true);
   var _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc7_,"value",0);
   var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_,"value","").split("/");
   var _loc1_ = new Date();
   var _loc2_ = new Array(_loc1_.getFullYear(),_loc1_.getMonth(),_loc1_.getDate());
   var _loc8_ = new Date(_loc1_.getFullYear(),_loc1_.getMonth(),_loc1_.getDate()).valueOf();
   if(_loc8_ - _loc6_ >= 604800000)
   {
      return "full";
   }
   if(_loc2_[0] != _loc3_[0] || _loc2_[1] != _loc3_[1] || _loc2_[2] != _loc3_[2])
   {
      return "fast";
   }
   return null;
}
function setUpdateDate(Void)
{
   var _loc7_ = String(utils.storages.CStaticStorage.getData("update_type"));
   if(_loc7_ == null)
   {
      return undefined;
   }
   var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"full_date",true);
   var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"fast_date",true);
   var _loc2_ = new Date();
   var _loc4_ = new Array(_loc2_.getFullYear(),_loc2_.getMonth(),_loc2_.getDate());
   var _loc8_ = new Date(_loc2_.getFullYear(),_loc2_.getMonth(),_loc2_.getDate()).valueOf();
   if(_loc7_ == "full")
   {
      if(_loc6_ == null)
      {
         _loc6_ = this.User.addNewNode(_loc3_,"full_date");
      }
      _loc6_.attributes.value = _loc8_;
   }
   if(_loc5_ == null)
   {
      _loc5_ = this.User.addNewNode(_loc3_,"fast_date");
   }
   _loc5_.attributes.value = _loc4_[0] + "/" + _loc4_[1] + "/" + _loc4_[2];
   Comm.saveOptions(_loc3_);
}
function needTrunkUpdate(Void)
{
   var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc1_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"trunk_date",true);
   if(_loc1_ == null)
   {
      _loc1_ = User.addNewNode(_loc3_,"trunk_date");
      _loc1_.attributes.value = "0/0/0";
   }
   var _loc2_ = new Date();
   var _loc4_ = _loc2_.getFullYear() + "/" + (_loc2_.getMonth() + 1) + "/" + _loc2_.getDate();
   var _loc5_ = String(utils.xml.CXMLUtils.getAttributeAsString(_loc1_,"value",""));
   if(_loc5_ != _loc4_)
   {
      return true;
   }
   return false;
}
function setTrunkUpdate(Void)
{
   var _loc1_ = XMLNode(utils.storages.CStaticStorage.getData("OPTIONS"));
   var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc1_,"trunk_date",true);
   if(_loc2_ == null)
   {
      _loc2_ = User.addNewNode(_loc1_,"trunk_date");
   }
   var _loc3_ = new Date();
   _loc2_.attributes.value = _loc3_.getFullYear() + "/" + (_loc3_.getMonth() + 1) + "/" + _loc3_.getDate();
   Comm.saveOptions(_loc1_);
}
function cteateTempFocus()
{
   var _loc2_ = this.createTextField("temp_txt",root.getNextHighestDepth(),-10,-10,5,5);
   Selection.setFocus(_loc2_);
   _loc2_.removeTextField();
}
function onChangeTxt(objEvent)
{
   objEvent.target.text = objEvent.target.text.toUpperCase();
}
function resizeThisTextField(dtField, nXMax, nYMax, nFontMin)
{
   var _loc1_ = dtField.getTextFormat();
   while(dtField.textHeight > nYMax && _loc1_.size > nFontMin)
   {
      _loc1_.size = _loc1_.size - 1;
      dtField.setTextFormat(_loc1_);
   }
   while(dtField.textWidth > nXMax && _loc1_.size > nFontMin)
   {
      _loc1_.size = _loc1_.size - 1;
      dtField.setTextFormat(_loc1_);
   }
}
function createArkone(Void)
{
   CLogger.trace("Galaxy.as::createArkone: ArkOne=" + ArkOne);
   if(ArkOne != null)
   {
      return undefined;
   }
   ArkOne = new Arkone.CArkoneApplication(this);
   ArkOne.ip = String(utils.storages.CStaticStorage.getData("ARKONE_HOST"));
   ArkOne.port = Number(utils.storages.CStaticStorage.getData("ARKONE_PORT"));
   ArkOne.onConnectStatus = utils.delegate.DelegateX.create(this,onConnectStatus);
   ArkOne.onUserLogin = utils.delegate.DelegateX.create(this,onTestLogin);
   clearTimeout(connectTimeout);
   connectTimeout = setTimeout(ArkOne,"disconnect",15000);
   connectArkone(new Object({guest:1}));
}
function createUserPlugin(Void)
{
   CLogger.trace("Galaxy.as::createUserPlugin: UserPlugin=" + UserPlugin);
   if(UserPlugin != null)
   {
      return undefined;
   }
   UserPlugin = new Arkone.Plugins.CUserPlugin(ArkOne,"u_",String(utils.storages.CStaticStorage.getData("ARKONE_USERPLUGINID")),"0",true);
   ArkOne.addPlugin(UserPlugin);
   UserPlugin.onConnectService = utils.delegate.DelegateX.create(this,onConnectUserPlugin);
   UserPlugin.onReceiveUserProfile = utils.delegate.DelegateX.create(this,onReceiveUserProfile);
   UserPlugin.onReceiveBuddyList = utils.delegate.DelegateX.create(this,receiveBuddyList);
   UserPlugin.onReceiveAddBuddy = utils.delegate.DelegateX.create(this,addBuddy);
   UserPlugin.onReceiveAddBuddyRequest = utils.delegate.DelegateX.create(this,addBuddyRequest);
   UserPlugin.onReceiveDeleteBuddy = utils.delegate.DelegateX.create(this,deleteBuddy);
   UserPlugin.onReceiveDeleteBuddyRequest = utils.delegate.DelegateX.create(this,deleteBuddyRequest);
   UserPlugin.onReceiveFlagBuddy = utils.delegate.DelegateX.create(this,flagBuddy);
   UserPlugin.onReceiveOnlineStatusBuddy = utils.delegate.DelegateX.create(this,onlineStatusBuddy);
   UserPlugin.onReceiveChatStatusBuddy = utils.delegate.DelegateX.create(this,chatStatusBuddy);
   UserPlugin.onReceiveChangePhoneStatus = utils.delegate.DelegateX.create(this,phoneStatusBuddy);
   UserPlugin.onReceivePrivateMsg = utils.delegate.DelegateX.create(this,privateMessage);
   UserPlugin.onReceiveInvitation = utils.delegate.DelegateX.create(this,receiveInvitation);
   UserPlugin.onReceiveInvitationResponse = utils.delegate.DelegateX.create(this,receiveInvitationResponse);
   this.toolBar_mc.chatMng_mc.chatBoard_mc.sendBtnClick = utils.delegate.DelegateX.create(this,sendPrivateMsg);
}
function connectArkone(__user)
{
   if(ArkOne == null)
   {
      return undefined;
   }
   CLogger.trace("Galaxy.as::connectArkone: " + ArkOne.isConnected() + " t=" + getTimer());
   __user.clientID = String(utils.storages.CStaticStorage.getData("ARKONE_CLIENTID",""));
   ArkOne.setUser(__user);
   if(ArkOne.isConnected())
   {
      ArkOne.disconnect();
   }
   ArkOne.connect();
}
function onConnectStatus(connected)
{
   CLogger.trace("Galaxy.as::onConnectStatus: " + connected);
   if(!connected)
   {
      toolBar_mc.online_mc._visible = false;
      toolBar_mc.initChatBtn();
   }
   popupMng_mc.onConnectStatus(connected);
   screenMng_mc.onConnectStatus(connected);
   utils.storages.CStaticStorage.setData("server_online",connected);
}
function onTestLogin(doc)
{
   utils.storages.CStaticStorage.setData("server_enabled",true);
   clearTimeout(connectTimeout);
   ArkOne.disconnect();
}
function onConnectUserPlugin(connected)
{
   CLogger.trace("Galaxy.as::onConnectUserPlugin: " + connected);
   if(!connected)
   {
      this.toolBar_mc.setChatVisible(false);
   }
}
function onReceiveUserProfile(doc)
{
   CLogger.trace("Galaxy.as::onReceiveUserProfile: " + doc);
   if(doc.attributes.l == playerData.name)
   {
      playerData.hintQ = doc.attributes.sq;
      playerData.hintA = doc.attributes.sa;
      UserList.saveUser(playerData);
      User.updateUserRegInfo(playerData);
   }
}
function sendPrivateMsg(id, msg)
{
   CLogger.trace("Galaxy.as::sendPrivateMsg: " + id + "  >> " + msg);
   this.UserPlugin.sendPrivateMsg(id,msg);
}
function getBuddy(id)
{
   CLogger.trace("Galaxy.as::getBuddy: id=" + id);
   var _loc2_ = aBuddyList.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      if(aBuddyList.getItemAt(_loc1_).id == id)
      {
         return aBuddyList.getItemAt(_loc1_);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function getBuddyByName(name)
{
   CLogger.trace("Galaxy.as::getBuddyByName: name=" + name);
   var _loc2_ = aBuddyList.length;
   var _loc1_ = 0;
   while(_loc1_ < _loc2_)
   {
      if(aBuddyList.getItemAt(_loc1_).name == name)
      {
         return aBuddyList.getItemAt(_loc1_);
      }
      _loc1_ = _loc1_ + 1;
   }
}
function receiveBuddyList(doc)
{
   CLogger.trace("Galaxy.as::receiveBuddyList: " + doc);
   var _loc17_ = doc.attributes.r;
   var _loc16_;
   var _loc2_;
   var _loc1_;
   var _loc7_;
   var _loc3_;
   var _loc5_;
   var _loc4_;
   var _loc10_;
   var _loc11_;
   var _loc9_;
   if(_loc17_ == 0)
   {
      aBuddyList.removeAll();
      _loc16_ = doc.childNodes.length;
      _loc2_ = 0;
      while(_loc2_ < _loc16_)
      {
         _loc1_ = doc.childNodes[_loc2_];
         _loc7_ = _loc1_.attributes.id;
         _loc3_ = _loc1_.attributes.n;
         _loc5_ = parseInt(_loc1_.attributes.o);
         _loc4_ = parseInt(_loc1_.attributes.s);
         _loc10_ = _loc1_.attributes.bf;
         _loc11_ = _loc1_.attributes.cf;
         _loc9_ = _loc1_.attributes.ph;
         aBuddyList.addItem({id:_loc7_,name:_loc3_,status:_loc4_,online:_loc5_,bf:_loc10_,cf:_loc11_,label:_loc3_,ph:_loc9_,inCrib:0});
         _loc2_ = _loc2_ + 1;
      }
   }
}
function addBuddy(doc)
{
   CLogger.trace("Galaxy::addBuddy: " + doc);
   var _loc2_ = doc.attributes.r;
   var _loc3_ = doc.attributes.n;
   var _loc7_ = !(doc.attributes.a == null || doc.attributes.a == "") ? doc.attributes.a : "0";
   var _loc0_;
   var _loc5_;
   var _loc8_;
   var _loc6_;
   var _loc12_;
   var _loc13_;
   var _loc11_;
   if((_loc0_ = _loc2_) === "0")
   {
      _loc5_ = doc.attributes.b;
      _loc8_ = parseInt(doc.attributes.o);
      _loc6_ = parseInt(doc.attributes.s);
      _loc12_ = doc.attributes.bf;
      _loc13_ = doc.attributes.cf;
      _loc11_ = doc.attributes.ph;
      aBuddyList.addItem({id:_loc5_,name:_loc3_,status:_loc6_,online:_loc8_,bf:_loc12_,cf:_loc13_,ph:_loc11_,inCrib:0});
   }
   var _loc4_ = toolBar_mc.chatMng_mc.getStatus();
   if(_loc4_ == 0 || _loc4_ == 3)
   {
      if(_loc2_ == "4" && _loc7_ != "0")
      {
         popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_status_" + doc.attributes.a,[_loc3_]),5);
      }
      else
      {
         popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_add_r" + _loc2_,[_loc3_]),5);
      }
   }
}
function addBuddyRequest(doc)
{
   CLogger.trace("Galaxy::addBuddyRequest: " + doc);
   var _loc4_ = doc.attributes.b;
   var _loc3_ = doc.attributes.n;
   var _loc2_ = toolBar_mc.chatMng_mc.getStatus();
   if(_loc2_ == 0 || _loc2_ == 3)
   {
      this.popupMng_mc.openBuddyListPopup("add_req",30,_loc3_,_loc4_);
   }
   else
   {
      this.UserPlugin.sendAddBuddyResponse(_loc3_,"0",String(_loc2_));
   }
}
function deleteBuddy(doc)
{
   var _loc7_ = doc.attributes.r;
   var _loc5_ = doc.attributes.u;
   var _loc6_ = doc.attributes.b;
   var _loc10_ = getBuddy(_loc6_);
   var _loc0_;
   var _loc3_;
   var _loc8_;
   var _loc4_;
   var _loc2_;
   if((_loc0_ = _loc7_) !== "0")
   {
      this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_del_r" + _loc7_,[_loc10_.name]),5);
   }
   else
   {
      if(_loc5_ != ArkOne.getUser().userId)
      {
         _loc8_ = toolBar_mc.chatMng_mc.getStatus();
         if(_loc8_ == 0 || _loc8_ == 3)
         {
            this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_popup_del_req",[getBuddy(_loc5_).name]),5);
         }
         _loc3_ = _loc5_;
      }
      else
      {
         _loc3_ = _loc6_;
      }
      _loc4_ = aBuddyList.length;
      _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(aBuddyList.getItemAt(_loc2_).id == _loc3_)
         {
            aBuddyList.removeItemAt(_loc2_);
            this.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
function deleteBuddyRequest(doc)
{
   CLogger.trace("Galaxy::deleteBuddyRequest: " + doc);
   var _loc2_ = doc.attributes.n;
   var _loc3_ = getBuddyByName(_loc2_);
   var _loc4_;
   if(_loc3_ != null)
   {
      _loc4_ = toolBar_mc.chatMng_mc.getStatus();
      if(_loc4_ == 0 || _loc4_ == 3)
      {
         this.popupMng_mc.openBuddyListPopup("del_req",30,_loc2_,_loc3_.id);
      }
      else
      {
         this.UserPlugin.sendDeleteBuddyResponse(_loc3_.id,_loc2_,true);
      }
   }
}
function flagBuddy(doc)
{
   var _loc2_ = doc.attributes.r;
   var _loc3_;
   var _loc4_;
   var _loc5_;
   if(_loc2_ == 0)
   {
      _loc3_ = doc.attributes.b;
      _loc4_ = doc.attributes.bf;
      _loc5_ = doc.attributes.cf;
      updateBuddy({id:_loc3_,bf:_loc4_,cf:_loc5_});
   }
}
function chatStatusBuddy(doc)
{
   CLogger.trace("Galaxy::chatStatusBuddy: " + doc);
   var _loc4_ = doc.attributes.id;
   var _loc2_ = doc.attributes.s;
   updateBuddy({id:_loc4_,status:_loc2_});
   var _loc3_ = toolBar_mc.chatMng_mc.chatBoard_mc.getTab(_loc4_);
   var _loc5_ = getBuddy(_loc4_);
   var _loc7_;
   if(_loc3_ != null && _loc5_ != null && _loc5_.ph == "1")
   {
      if(_loc2_ == "0" || _loc2_ == "3")
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.enableTab(_loc3_);
      }
      else
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.disableTab(_loc3_);
      }
      _loc7_ = this.MsgMng.getMsgById("buddy_status_" + _loc2_,[_loc5_.name]);
      toolBar_mc.chatMng_mc.chatBoard_mc.addMsg(_loc3_.type,_loc4_,"",_loc7_);
   }
}
function phoneStatusBuddy(doc)
{
   var _loc2_ = doc.attributes.u;
   var _loc3_ = doc.attributes.ph;
   var _loc1_;
   if(_loc3_ == "0")
   {
      _loc1_ = toolBar_mc.chatMng_mc.chatBoard_mc.getTab(_loc2_);
      if(_loc1_ != null)
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.disableTab(_loc1_);
      }
   }
   updateBuddy({id:_loc2_,ph:_loc3_});
}
function onlineStatusBuddy(doc)
{
   CLogger.trace("Galaxy::onlineStatusBuddy: " + doc);
   var _loc2_ = doc.attributes.id;
   var _loc3_ = doc.attributes.o;
   updateBuddy({id:_loc2_,online:_loc3_});
   var _loc1_ = toolBar_mc.chatMng_mc.chatBoard_mc.getTab(_loc2_);
   var _loc4_ = getBuddy(_loc2_);
   if(_loc1_ != null && _loc4_ != null && _loc4_.ph == "1")
   {
      if(_loc3_ == "0")
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.disableTab(_loc1_);
      }
      else
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.enableTab(_loc1_);
      }
      toolBar_mc.chatMng_mc.chatBoard_mc.addMsg(_loc1_.type,_loc2_,"",MsgMng.getMsgById("online_status_" + _loc3_,[_loc4_.name]));
   }
}
function updateBuddy(update)
{
   var _loc8_ = aBuddyList.length;
   var _loc3_ = 0;
   var _loc2_;
   var _loc4_;
   var _loc6_;
   while(_loc3_ < _loc8_)
   {
      _loc2_ = aBuddyList.getItemAt(_loc3_);
      if(_loc2_.id == update.id)
      {
         _loc4_ = new Object();
         for(var _loc7_ in _loc2_)
         {
            _loc4_[_loc7_] = update[_loc7_] == null ? _loc2_[_loc7_] : update[_loc7_];
         }
         aBuddyList.replaceItemAt(_loc3_,_loc4_);
         this.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
         _loc6_ = popupMng_mc.getPopupByType("mpgame");
         if(_loc6_ != null)
         {
            _loc6_.updateChallengeBtn();
         }
         break;
      }
      _loc3_ = _loc3_ + 1;
   }
}
function updateAllBuddies(update)
{
   var _loc4_ = aBuddyList.length;
   var _loc1_ = 0;
   var _loc2_;
   while(_loc1_ < _loc4_)
   {
      _loc2_ = aBuddyList.getItemAt(_loc1_);
      update.id = _loc2_.id;
      updateBuddy(update);
      _loc1_ = _loc1_ + 1;
   }
}
function privateMessage(doc)
{
   CLogger.trace("Galaxy::privateMessage: " + doc);
   var _loc1_ = doc.attributes.f;
   var _loc5_ = doc.attributes.t;
   var _loc3_ = doc.attributes.m;
   var _loc4_;
   if(_loc1_ == ArkOne.getUser().userId)
   {
      toolBar_mc.chatMng_mc.chatBoard_mc.addMsg("f",_loc5_,ArkOne.getUser().login,_loc3_);
   }
   else
   {
      _loc4_ = getBuddy(_loc1_);
      if(_loc4_ != null)
      {
         toolBar_mc.chatMng_mc.chatBoard_mc.addMsg("f",_loc1_,_loc4_.name,_loc3_);
      }
   }
}
function receiveInvitation(doc)
{
   CLogger.trace("Galaxy::receiveInvitation: " + doc);
   var _loc14_ = doc.attributes.f;
   var _loc13_ = doc.attributes.t;
   var _loc11_ = doc.attributes.r != null ? doc.attributes.r : "0";
   var _loc6_ = new Object();
   for(var _loc9_ in doc.attributes)
   {
      _loc6_[_loc9_] = doc.attributes[_loc9_];
   }
   var _loc8_;
   var _loc0_;
   var _loc10_;
   var _loc12_;
   var _loc3_;
   var _loc5_;
   var _loc4_;
   var _loc7_;
   if(_loc11_ != "0")
   {
      _loc8_ = getBuddy(_loc13_);
      if((_loc0_ = _loc11_) !== "1")
      {
         this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_inv_r99"),5);
      }
      else
      {
         this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_inv_r1",[_loc8_.name]),5);
      }
   }
   else
   {
      _loc10_ = _loc6_.p == String(utils.storages.CStaticStorage.getData("ARKONE_CHATPLUGINID"));
      _loc12_ = toolBar_mc.chatMng_mc.getStatus();
      _loc3_ = screenMng_mc.getTop();
      if(isUserBusy())
      {
         UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
      }
      else if(_loc12_ == 1)
      {
         UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
      }
      else if(_loc10_ && (_loc12_ == 2 || popupMng_mc.getPopupByType("mpgame") != null))
      {
         UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
      }
      else if(_loc10_ && _loc3_ != null && (_loc3_.type == "chat" || _loc3_.type == "crib_chat" || _loc3_.type == "crib" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT"))))
      {
         UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
      }
      else if(_loc3_ != null && _loc3_.type == "zone" && _loc3_.isReady == false)
      {
         UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
      }
      else
      {
         _loc8_ = getBuddy(_loc14_);
         if(_loc8_ == null)
         {
            return undefined;
         }
         if(_loc3_ != null && _loc3_.type == "zone")
         {
            _loc3_.container.container.henchmanStopHunting();
         }
         if(_loc10_)
         {
            popupMng_mc.openBuddyListPopup("inv_req",30,_loc8_.name,_loc14_,null,_loc6_);
         }
         else
         {
            _loc5_ = DataMng.getGameData(_loc6_.gid);
            CLogger.trace("receiveInvitation: oGameData.ug = " + _loc5_.ug);
            CLogger.trace("receiveInvitation: oGameData.ug = " + _loc5_.name);
            if(_loc5_.ug == "1")
            {
               this.Comm.commUgg_cls.getLevelInfo(_loc6_.bid,_loc5_.name,{owner:this.popupMng_mc,fun:this.popupMng_mc.openSmartPopup,arg:["play_ug_game",{f:_loc14_,args:_loc6_,xml:null,mes_str:this.MsgMng.getMsgById("popup_ugg_fr_play")}]});
               return undefined;
            }
            _loc4_ = popupMng_mc.getPopupByType("mpgame");
            if(_loc4_ == null)
            {
               _loc7_ = User._Trunk._oFamiliar.funkID;
               _loc7_ = !_loc5_.checkAccess(_loc7_) ? null : _loc7_;
               popupMng_mc.openMPGamePopup(_loc6_.gid,_loc6_.bid,_loc8_,"invite",{room:_loc5_,jammer:null,familiar:_loc7_});
            }
            else if(_loc4_.isWaitingForOpponent)
            {
               UserPlugin.sendInvitationResponse(_loc14_,"2",_loc6_);
            }
            else
            {
               _loc4_.gameId = _loc6_.gid;
               _loc4_.sBID = _loc6_.bid;
               _loc4_.opponentAvatarId = _loc6_.av;
               _loc4_.setOpponent(_loc8_);
               _loc4_.content_mc.gotoAndStop("invite");
            }
         }
      }
   }
}
function receiveInvitationResponse(doc)
{
   CLogger.trace("Galaxy::receiveInvitationResponse: " + doc);
   var _loc10_ = doc.attributes.f;
   var _loc5_ = doc.attributes.t;
   var _loc6_ = doc.attributes.r != null ? doc.attributes.r : "0";
   var _loc7_ = doc.attributes.a;
   var _loc9_ = doc.attributes.p;
   var _loc8_ = _loc9_ == String(utils.storages.CStaticStorage.getData("ARKONE_CHATPLUGINID"));
   var _loc4_ = getBuddy(_loc5_);
   var _loc0_;
   var _loc2_;
   if(_loc6_ != "0")
   {
      if((_loc0_ = _loc6_) !== "1")
      {
         this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_inv_r99"),5);
      }
      else
      {
         this.popupMng_mc.openPopup("small",MsgMng.getMsgById("buddy_inv_r1",[_loc4_.name]),5);
      }
   }
   else
   {
      if(_loc4_ == null)
      {
         return undefined;
      }
      if(_loc8_)
      {
         switch(_loc7_)
         {
            case "0":
               this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("declined_crib_invite",[_loc4_.name]),5);
               break;
            case "1":
               break;
            case "2":
               this.popupMng_mc.openPopup("small",this.MsgMng.getMsgById("buddy_busy",[_loc4_.name]),5);
         }
      }
      else
      {
         _loc2_ = popupMng_mc.getPopupByType("mpgame");
         if(_loc2_ != null && _loc2_.isWaitingForOpponent && _loc2_.opponentId != null && _loc2_.opponentId == _loc5_)
         {
            _loc2_.setOpponent(_loc4_);
            switch(_loc7_)
            {
               case "1":
                  break;
               case "2":
                  _loc2_.sOpponentAnswer = "2";
                  _loc2_.content_mc.gotoAndStop("rejected");
                  break;
               case "3":
                  _loc2_.sOpponentAnswer = "3";
                  _loc2_.content_mc.gotoAndStop("rejected");
                  break;
               case "4":
                  _loc2_.sOpponentAnswer = "4";
                  _loc2_.content_mc.gotoAndStop("rejected");
            }
         }
      }
   }
}
function isUserBusy(Void)
{
   if(popupMng_mc.getPopupByType("fight") != null || popupMng_mc.getPopupByType("henchman_fight") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("block") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("milestone") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("distraction") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("rccar") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("postcard") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("fishing") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("creepy") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("trunk_sm") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("trunk_ask") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("trunk") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("wizard_lab") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("ug_game") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("play_ug_game") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("green_hippy") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("night_sphinx") != null)
   {
      return true;
   }
   if(popupMng_mc.getPopupByType("green_forge") != null)
   {
      return true;
   }
   return false;
}
function onAnotherLogin(doc)
{
   ArkOne.disconnect();
   popupMng_mc.openPopup("small",MsgMng.getMsgById("web_another_login"),0);
}
function createGamePlugin(gameId, bid, oppId, oParams)
{
   CLogger.trace("MPGame.as::createGamePlugin: GamePlugin=" + GamePlugin + " gameId=" + gameId + " opponentId=" + oppId + " bid=" + bid + " isInviter=" + isInviter);
   var _loc2_ = DataMng.getGameData(gameId);
   this.MPGameId = gameId;
   this.MPBoardId = bid;
   this.oMPGameParams = oParams;
   CLogger.trace("+++++++ GamePlugin.sPID " + GamePlugin.sPID);
   CLogger.trace("+++++++ oGameData.sPID " + _loc2_.sPID);
   CLogger.trace("+++++++ GamePlugin.sBID " + GamePlugin.sBID);
   CLogger.trace("+++++++ bid " + bid);
   if(GamePlugin != null && GamePlugin.sPID != null)
   {
      if(GamePlugin.sPID == _loc2_.sPID && GamePlugin.sBID == bid)
      {
         if(isInviter)
         {
            sendGameInvite();
         }
         return undefined;
      }
      destroyGamePlugin();
   }
   this.opponentId = oppId;
   var _loc3_ = _loc2_.a1plugin_url;
   var _loc5_;
   if(_loc3_ != null && _loc3_ != "")
   {
      _loc5_ = this.createEmptyMovieClip("a1_game_plugin_mc",99800);
      _loc5_.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_GAME")) + _loc3_);
   }
}
function setGamePlugin(plugin)
{
   GamePlugin = plugin;
   var _loc4_;
   var _loc2_;
   var _loc3_;
   if(GamePlugin != null)
   {
      ArkOne.addPlugin(GamePlugin);
      GamePlugin.onJoin = utils.delegate.DelegateX.create(this,onJoinGame);
      GamePlugin.opponentJoin = utils.delegate.DelegateX.create(this,onOpponentJoinGame);
      GamePlugin.onLeaveGame = utils.delegate.DelegateX.create(this,onLeaveGame);
      GamePlugin.onReceiveMsg = utils.delegate.DelegateX.create(this,onReceiveMsgInGame);
      GamePlugin.onConnectService = utils.delegate.DelegateX.create(this,onConnectGamePlugin);
      _loc4_ = String(Number(this.opponentId != null));
      _loc2_ = 0;
      _loc3_ = User.getBittyByte().id;
      if(this.oMPGameParams != null)
      {
         if(this.oMPGameParams.jammer != null)
         {
            _loc2_ = 3;
            _loc3_ = this.oMPGameParams.jammer;
         }
         else if(this.oMPGameParams.familiar != null)
         {
            _loc2_ = 2;
            _loc3_ = this.oMPGameParams.familiar;
         }
         else if(User._Trunk.isSuperDuper())
         {
            _loc2_ = 1;
         }
         else
         {
            _loc2_ = 0;
         }
      }
      GamePlugin.sendJoin(MPBoardId,_loc4_,{av:_loc3_,al:_loc2_});
      popupMng_mc.getPopupByType("mpgame").setGamePlugin(GamePlugin);
   }
}
function destroyGamePlugin(Void)
{
   CLogger.trace("MPGame.as::destroyGamePlugin: " + GamePlugin);
   if(GamePlugin != null)
   {
      GamePlugin.sendLeaveGame();
      ArkOne.removePlugin(GamePlugin);
      popupMng_mc.getPopupByType("mpgame").setGamePlugin(null);
      GamePlugin = null;
      this.a1_game_plugin_mc.removeMovieClip();
      CLogger.trace("MPGame.as::destroyGamePlugin: " + this.a1_game_plugin_mc);
   }
}
function onConnectGamePlugin(connected)
{
   CLogger.trace("MPGame.as::onConnectGamePlugin: " + connected);
   var _loc2_;
   var _loc1_;
   if(!connected)
   {
      if(popupMng_mc.getPopupByType("disconnect") == null)
      {
         popupMng_mc.openDisconnectPopup();
      }
      if(utils.storages.CStaticStorage.getData("playing_ug_game") == 1)
      {
         return undefined;
      }
      _loc2_ = popupMng_mc.getPopupByType("mpgame");
      if(_loc2_ != null)
      {
         popupMng_mc.closePopup(_loc2_);
      }
      else
      {
         _loc1_ = screenMng_mc.getScreenByType("game");
         if(_loc1_ != null)
         {
            if(!_loc1_.container.gameOver_mc._visible)
            {
               if(utils.storages.CStaticStorage.getData("playing_as3_game") == 1)
               {
                  _loc1_.container.container.closeAS3Game();
               }
               screenMng_mc.closeScreen(_loc1_);
            }
         }
      }
      destroyGamePlugin();
   }
}
function onJoinGame(doc)
{
   CLogger.trace("MPGame.as::onJoinGame: " + doc);
   var _loc3_ = doc.attributes.r != null ? doc.attributes.r : "0";
   var _loc4_ = doc.attributes.bid == null ? doc.attributes.b : doc.attributes.bid;
   CLogger.trace("MPGame.as::onJoinGame: isInviter=" + this.isInviter);
   var _loc0_;
   if((_loc0_ = _loc3_) !== "0")
   {
      popupMng_mc.openPopup("small",String("Server Could not join you to the Game").toUpperCase(),5);
   }
   else if(this.isInviter)
   {
      sendGameInvite();
   }
}
function sendGameInvite(Void)
{
   CLogger.trace("MPGame.as::sendGameInvite: " + this.opponentId + " " + GamePlugin.sPID + " " + GamePlugin.sBID + " " + MPGameId);
   if(this.opponentId == null || GamePlugin.sPID == null || GamePlugin.sBID == null || MPGameId == null)
   {
      return false;
   }
   UserPlugin.sendInvitation(this.opponentId,{p:GamePlugin.sPID,bid:GamePlugin.sBID,gid:MPGameId,av:User.getBittyByte().id});
   return true;
}
function onOpponentJoinGame(doc)
{
   CLogger.trace("MPGame.as::onOpponentJoinGame: " + doc);
   var _loc2_ = doc.attributes.n;
   var _loc3_ = doc.attributes.pr;
   popupMng_mc.getPopupByType("mpgame").openMPGame({n:_loc2_,pr:_loc3_});
}
function onLeaveGame(doc)
{
   CLogger.trace("MPGame.as::onLeaveGame: " + doc);
   var _loc1_ = doc.attributes.r;
   screenMng_mc.getScreenByType("game").container.container.opponentLeavesGame(_loc1_);
}
function onReceiveMsgInGame(doc)
{
   CLogger.trace("MPGame.as::onReceiveMsgInGame: " + doc);
   var _loc1_ = doc.attributes.n;
   var _loc3_ = doc.attributes.m;
   screenMng_mc.getScreenByType("game").container.container.showChatMsg(_loc1_,_loc3_);
}
_focusrect = false;
XML.prototype.ignoreWhite = true;
var isLoaded = false;
var nStartLoading = getTimer();
this.openIntro();
var Comm = new CCommunicator(this);
var Parser = new CParser(this);
var Format = new controls.formators.CFormat(this);
var MsgMng = new CMessageMng(this);
var chatMng_mc = this.toolBar_mc.chatMng_mc;
var messages_array = new Array();
var premsg = "";
var msg = "";
this.watch("msg",Comm.onMsgReceive,Comm);
var lc_recieve = new LocalConnection();
lc_recieve.getReady = function()
{
   premsg = "";
};
lc_recieve.transferData = function(str)
{
   premsg += str;
};
lc_recieve.callMethodAS2 = function(method)
{
   msg = unescape(premsg);
};
lc_recieve.connect("channelAS2recieve");
utils.storages.CStaticStorage.setData("APP_ROOT",this);
utils.storages.CStaticStorage.setData("IS_EDITOR",false);
utils.storages.CStaticStorage.setData("NOT_CLOSE",0);
utils.storages.CStaticStorage.setData("IS_PROFILE_INVALID",0);
utils.storages.CStaticStorage.setData("PATH_CRIB","misc/");
utils.storages.CStaticStorage.setData("PATH_ITEMS","items/");
utils.storages.CStaticStorage.setData("PATH_MISC","misc/");
utils.storages.CStaticStorage.setData("PATH_CRIB_LAYOUT","crib/");
utils.storages.CStaticStorage.setData("PATH_MILESTONE","misc/");
utils.storages.CStaticStorage.setData("PATH_ITEMS_PAINT_CAN","paint_can.swf");
utils.storages.CStaticStorage.setData("PATH_STATION","misc/");
utils.storages.CStaticStorage.setData("PATH_BITTY","funkeys/");
utils.storages.CStaticStorage.setData("PATH_ZONE","zones/");
utils.storages.CStaticStorage.setData("PATH_GAME","games/");
utils.storages.CStaticStorage.setData("PATH_STORE","stores/");
utils.storages.CStaticStorage.setData("PATH_MUSIC","music/");
utils.storages.CStaticStorage.setData("PATH_SOUND","soundfx/");
utils.storages.CStaticStorage.setData("PATH_VOICE","voice/");
utils.storages.CStaticStorage.setData("PATH_QUESTS","quests/");
utils.storages.CStaticStorage.setData("PATH_TRUNK","trunk/");
utils.storages.CStaticStorage.setData("IS_CRIB_CHAT",false);
utils.storages.CStaticStorage.setData("mcAlert",mcAlert);
utils.storages.CStaticStorage.setData("load_game",true);
utils.storages.CStaticStorage.setData("mainmenu_loaded",false);
utils.storages.CStaticStorage.setData("playing_game",false);
utils.storages.CStaticStorage.getData("playing_chat",false);
utils.storages.CStaticStorage.setData("DEF_SCREEN","city");
utils.storages.CStaticStorage.setData("GAME_DATA",new utils.storages.dataSet.CDataSet());
utils.storages.CStaticStorage.setData("CHECK_TRUNK_UPDATE",false);
var Hardware = new CHardware(this);
var UserList = new CUserList(this);
var User = new CUser(this);
var Promotion = new CPromotion(this);
var QuestMng = new quests.CQuestMng(this);
var DataMng;
var sInstId = "";
var gameUpdate = false;
var popUpUnknownFunkey_mc = null;
_quality = "BEST";
mx.controls.TextInput.prototype.addEventListener("change",mx.utils.Delegate.create(this,onChangeTxt));
TextField.prototype.onChanged = function()
{
   this.text = this.text.toUpperCase();
};
var aBuddyList = new Array();
var ArkOne;
var UserPlugin;
utils.storages.CStaticStorage.setData("server_enabled",false);
utils.storages.CStaticStorage.setData("server_online",false);
var connectTimeout;
var GamePlugin;
var opponentId;
var MPGameId;
var MPBoardId;
var isInviter = false;
var oMPGameParams;
_global.style.setStyle("color",26265);
_global.style.setStyle("themeColor","haloGreen");
_global.style.setStyle("fontSize",14);
_global.style.setStyle("fontFamily","DefFont_b");
_global.style.setStyle("embedFonts",true);
if(_global.styles.ComboBox == null)
{
   _global.styles.ComboBox = new mx.styles.CSSStyleDeclaration();
}
_global.styles.ComboBox.setStyle("backgroundColor",16777215);
_global.styles.ComboBox.setStyle("selectionColor",13158);
_global.styles.ComboBox.setStyle("rollOverColor",4810366);
_global.styles.ComboBox.setStyle("borderStyle","solid");
_global.styles.ComboBox.setStyle("borderColor",2704996);
if(_global.styles.Label == null)
{
   _global.styles.Label = new mx.styles.CSSStyleDeclaration();
}
_global.styles.Label = new mx.styles.CSSStyleDeclaration();
_global.styles.Label.setStyle("disabledColor",6710886);
if(_global.styles.List == null)
{
   _global.styles.List = new mx.styles.CSSStyleDeclaration();
}
_global.styles.List.setStyle("selectionColor",5050130);
_global.styles.List.setStyle("selectionDisabledColor",false);
_global.styles.List.setStyle("borderStyle","solid");
_global.styles.List.setStyle("borderColor",16777215);
if(_global.styles.TextArea == null)
{
   _global.styles.TextArea = new mx.styles.CSSStyleDeclaration();
}
version_mc.init();
CHintHud.init();
cursor_mc.init(this,this.getNextHighestDepth());
cursor_mc.setCursor("passive");
cursor_mc.setActive(true);
this.onEnterFrame = function()
{
   if(this.getBytesLoaded() == this.getBytesTotal())
   {
      this.mainIsLoaded();
      if(this.intro_mc.container_mc._currentframe >= 90)
      {
         this.closeIntro();
         this.onEnterFrame = null;
      }
   }
};
