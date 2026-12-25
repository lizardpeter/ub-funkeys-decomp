class CUser
{
   var _DataMng;
   var _Trunk;
   var bHasProfile;
   var data_xml;
   var dirtNode_xml;
   var distractionsNode_xml;
   var isGameCompleted;
   var itemsDP_cls;
   var nBalance;
   var nCoconuts;
   var nDirtLevel;
   var nDirtTimer;
   var nMusicVolume;
   var nPlayTime;
   var nSoundFXVolume;
   var oPlayerData;
   var owner;
   var sGName;
   var sName;
   var sPwd;
   var sToday;
   var sUserId;
   var stats_cls;
   var timerInterval;
   var timerTimeout;
   var oBittyByte = {id:"00000000",rarity:"0",url:"",name:"",series:0};
   function CUser(__owner)
   {
      super();
      this.owner = __owner;
      this.init();
   }
   function init(Void)
   {
      this.sName = "";
      this.sGName = "";
      this.sPwd = "";
      this.sUserId = "";
      this.nBalance = 0;
      this.nCoconuts = 0;
      this.nDirtLevel = 0;
      this.nDirtTimer = 0;
      this.data_xml = null;
      this.bHasProfile = false;
      this.nSoundFXVolume = 50;
      this.nMusicVolume = 50;
      this.timerTimeout = 60000;
      clearInterval(this.timerInterval);
      this.isGameCompleted = false;
      this._Trunk.destroyTrunkPlugin();
   }
   function checkProfileUser(__xml)
   {
      var _loc2_ = Number(utils.storages.CStaticStorage.getData("OPTIONS_AUTOSAVE"));
      var _loc6_;
      if((_loc2_ == 1 || _loc2_ == null || isNaN(_loc2_)) && Boolean(utils.storages.CStaticStorage.getData("server_enabled")) && this.owner.ArkOne != null && this.owner.ArkOne.getUser().guest == "0" && this.owner.ArkOne.getUser().logged)
      {
         _loc6_ = !(__xml.attributes.sid == "" || __xml.attributes.sid == null) ? __xml.attributes.sid : 0;
         this.owner.popupMng_mc.openSmartPopup("profile",{type:"auto",visible:false,owner:this,fun:"onUserLogin",sid:_loc6_,xml:__xml});
         return undefined;
      }
      this.onUserLogin(__xml,"stat");
   }
   function onUserLogin(__xml, __type, __arr)
   {
      utils.storages.CStaticStorage.setData("USER_PROFILE_XML",__xml);
      this.setData(__xml);
      this.owner.toolBar_mc.setData(__xml);
      this.owner.toolBar_mc.initChatBtn();
      this.owner.UserPlugin.sendChangePhoneStatus(String(Number(this.hasCPhone())));
      this.bHasProfile = true;
      this.getGemS1Count();
      this.owner.startGame();
      if(__type != null)
      {
         this.owner.popupMng_mc.openSmartPopup("profile",{type:__type,visible:false,xml:this.data_xml});
      }
   }
   function saveProfile(Void)
   {
      this.forceSaveProfile();
   }
   function forceSaveProfile(Void)
   {
      CLogger.trace("User::forceSaveProfile: ");
      if(this.data_xml == null || this.sName == null || this.sName == "")
      {
         return undefined;
      }
      this.owner.Comm.saveData(this.sName,"profile",this.data_xml);
   }
   function updateTimer(Void)
   {
      this.nPlayTime = this.stats_cls.updatePlayTimer();
      this.updateDirtTimer();
      if(this.owner.screenMng_mc.getTop().type == "chat")
      {
         this.updateChatRoom(this.owner.screenMng_mc.getTop().sId,1);
      }
      this.owner.QuestMng.checkEvents("time");
      this._Trunk.checkExpiredFamiliars();
      this.forceSaveProfile();
   }
   function updateDirtTimer(Void)
   {
      if(this.findMilestone("17") == null)
      {
         return undefined;
      }
      var _loc5_ = this.getTimeAsMinutes(new Date());
      var _loc2_ = _loc5_ - this.nDirtTimer;
      var _loc4_;
      var _loc3_;
      if(this.getDirtLevel() < 5 && _loc2_ > 0)
      {
         _loc4_ = Number(this._DataMng.getParams("dirt_timeout"));
         if(_loc2_ >= _loc4_)
         {
            _loc3_ = Math.floor(_loc2_ / _loc4_);
            if(_loc3_ > 0)
            {
               this.setDirtLevel(this.getDirtLevel() + _loc3_);
            }
         }
      }
   }
   function setData(__doc)
   {
      this.data_xml = __doc;
      this.itemsDP_cls = new user.CUserItemDataProvider(utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true),this);
      this.stats_cls = new user.CUserStatistics(this.data_xml,this);
      this._Trunk = new user.CUserTrunk(this.data_xml,this);
      this._Trunk.createTrunkPlugin();
      if(Boolean(utils.storages.CStaticStorage.getData("server_enabled")) && this.owner.ArkOne != null && this.owner.ArkOne.getUser().guest == "0" && this.owner.ArkOne.getUser().logged)
      {
         this._Trunk._TrunkPlugin.sendGetUserAssetRequest();
      }
      var _loc3_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_PROFILE_XML",""));
      if(this.data_xml.attributes.ver == null || Number(this.data_xml.attributes.ver) < Number(_loc3_.attributes.ver))
      {
         this.addBonusItems(_loc3_);
         this.data_xml.attributes.ver = _loc3_.attributes.ver;
      }
      var _loc2_ = new Date();
      this.sToday = _loc2_.getMonth() + 1 + "/" + _loc2_.getDate() + "/" + _loc2_.getFullYear();
      this.setUserId(this.data_xml.attributes.userid);
      this.setBalance(parseInt(this.data_xml.attributes.balance),"coins");
      if(this.data_xml.attributes.coconuts == null)
      {
         this.data_xml.attributes.coconuts = 0;
      }
      this.nCoconuts = parseInt(this.data_xml.attributes.coconuts);
      this.isGameCompleted = this.data_xml.attributes.complete != null ? Boolean(parseInt(this.data_xml.attributes.complete)) : false;
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"music",true);
      this.setMusicVolume(parseInt(_loc8_.attributes.volume));
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"soundfx",true);
      this.setSoundFXVolume(parseInt(_loc7_.attributes.volume));
      this.dirtNode_xml = utils.xml.CXMLUtils.findChildByName(this.data_xml,"dirt",true);
      if(this.dirtNode_xml == null)
      {
         this.dirtNode_xml = this.addNewNode(this.data_xml,"dirt");
         this.dirtNode_xml.attributes.level = 0;
         this.dirtNode_xml.attributes.timer = 0;
      }
      this.nDirtLevel = parseInt(this.dirtNode_xml.attributes.level);
      this.nDirtTimer = parseInt(this.dirtNode_xml.attributes.timer);
      if(this.nDirtTimer < 1000000)
      {
         this.dirtNode_xml.attributes.timer = this.nDirtTimer = this.getTimeAsMinutes(new Date());
      }
      this.distractionsNode_xml = utils.xml.CXMLUtils.findChildByName(this.data_xml,"distractions",true);
      if(this.distractionsNode_xml == null)
      {
         this.distractionsNode_xml = this.addNewNode(this.data_xml,"distractions");
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"chats",true);
      if(_loc6_ == null)
      {
         _loc6_ = this.addNewNode(this.data_xml,"chats");
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"artefacts",true);
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(this.data_xml,"artefacts");
      }
      if(utils.xml.CXMLUtils.findChildByName(this.data_xml,"quests",true) == null)
      {
         this.addNewNode(this.data_xml,"quests");
      }
      this.nPlayTime = this.stats_cls.startSession();
      this.setBittyByte(this.oBittyByte.id);
      this.sName = unescape(this.data_xml.attributes.name);
      if(this.nPlayTime > 1 && this.findMilestone("1") == null)
      {
         this.addMilestone("1");
      }
      if(this.data_xml.attributes.gname == null)
      {
         this.data_xml.attributes.gname = "";
      }
      if(this.data_xml.attributes.gname == "" && this.oPlayerData.gname != "")
      {
         this.updateUserRegInfo(this.oPlayerData);
      }
      this.sGName = this.data_xml.attributes.gname != "" ? unescape(this.data_xml.attributes.gname) : this.sName;
      this.setName(this.sGName);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"marts",true);
      if(_loc4_ != null)
      {
         _loc4_.removeNode();
      }
      this._Trunk.checkExpiredFamiliars();
      clearInterval(this.timerInterval);
      this.timerInterval = setInterval(this,"updateTimer",this.timerTimeout);
      this.forceSaveProfile();
   }
   function getData(Void)
   {
      return this.data_xml;
   }
   function setCrib(__xml)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(__xml,"bitty-crib",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"bitty-crib",true);
      _loc3_.removeNode();
      this.data_xml.appendChild(_loc2_);
   }
   function getCrib(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"bitty-crib",true);
   }
   function getTrophies(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"trophies",true);
   }
   function getGames(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"games",true);
   }
   function getZones(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
   }
   function getChats(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"chats",true);
   }
   function getMilestones(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"milestones",true);
   }
   function getGems(Void)
   {
      var _loc6_ = new XML("<zones/>").firstChild;
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"zone",true);
      var _loc8_ = _loc7_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = _loc7_[_loc2_].attributes.id;
         _loc4_ = this.getShardCount(_loc3_);
         if(_loc4_ >= 1)
         {
            _loc5_ = this.addNewNode(_loc6_,"zone");
            _loc5_.attributes.id = _loc3_;
            _loc5_.attributes.cnt = _loc4_;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function getArtefacts(__name)
   {
      var _loc6_ = new XML("<artefacts/>").firstChild;
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"artefacts",true);
      var _loc8_ = _loc7_.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc8_)
      {
         _loc3_ = _loc7_.childNodes[_loc2_];
         if(_loc3_.nodeName == __name)
         {
            _loc4_ = this.addNewNode(_loc6_,__name);
            _loc4_.attributes.id = _loc3_.attributes.id;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc6_;
   }
   function setUserId(__id)
   {
      this.sUserId = __id != null ? __id : "";
      if(this.sUserId != this.data_xml.attributes.userid)
      {
         this.data_xml.attributes.userid = this.sUserId;
         this.forceSaveProfile();
      }
   }
   function getUserId(Void)
   {
      return this.sUserId;
   }
   function setName(__name)
   {
      this.owner.toolBar_mc.showName(__name);
   }
   function getName(Void)
   {
      return this.sGName;
   }
   function setPwd(__pwd)
   {
      this.sPwd = __pwd;
   }
   function getPwd(Void)
   {
      return this.sPwd;
   }
   function setBalance(__n, __curr)
   {
      var _loc2_ = !(isNaN(__n) || __n < 0) ? __n : 0;
      var _loc4_ = __curr != null ? __curr : "coins";
      switch(_loc4_)
      {
         case "coins":
            this.nBalance = _loc2_;
            if(this.data_xml != null && parseFloat(this.data_xml.attributes.balance) != this.nBalance)
            {
               this.data_xml.attributes.balance = String(this.nBalance);
               this.forceSaveProfile();
            }
            this.owner.toolBar_mc.showBalance(String(this.nBalance));
            break;
         case "coconuts":
            this.nCoconuts = _loc2_;
            if(this.data_xml != null && parseInt(this.data_xml.attributes.coconuts) != this.nCoconuts)
            {
               this.data_xml.attributes.coconuts = String(this.nCoconuts);
               this.forceSaveProfile();
            }
            this.owner.toolBar_mc.showBalanceCoconut(String(this.nCoconuts));
      }
      return _loc2_;
   }
   function changeBalance(__n, __curr)
   {
      if(__n == null)
      {
         return undefined;
      }
      var _loc2_ = this.getBalance(__curr) + __n;
      _loc2_ = _loc2_ >= 0 ? _loc2_ : 0;
      return this.setBalance(_loc2_,__curr);
   }
   function getBalance(__curr)
   {
      var _loc2_ = __curr != null ? __curr : "coins";
      switch(_loc2_)
      {
         case "coins":
            return this.nBalance;
         case "coconuts":
            return this.nCoconuts;
         default:
            return;
      }
   }
   function hasWebRegistration(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsString(this.data_xml,"gname","");
      return Boolean(_loc2_ != "");
   }
   function setBittyByte(__id)
   {
      CLogger.trace("User::setBittyByte: " + __id);
      if(__id == null)
      {
         return false;
      }
      this.oBittyByte = this._DataMng.getFunkeyData(__id);
      if(this.oBittyByte == null)
      {
         this.oBittyByte = {id:String(__id),rarity:"0",url:"",name:"",series:0};
         return false;
      }
      if(this.data_xml != null)
      {
         if(this.oBittyByte.ms != "" && this.findMilestone(this.oBittyByte.ms) == null)
         {
            this.owner.popupMng_mc.openMilestonePopup(this.oBittyByte.ms);
         }
         this.stats_cls.updateFunkeyStats(this.oBittyByte);
         this._Trunk.checkSuperDuper();
      }
      this.owner.screenMng_mc.updateBittyByte(this.oBittyByte);
      this.owner.popupMng_mc.updateBittyByte(this.oBittyByte);
      this.owner.toolBar_mc.updateBittyByte(this.oBittyByte);
      if(utils.storages.CStaticStorage.getData("playing_ug_game") == 1 && utils.storages.CStaticStorage.getData("playing_as3_game") == 1)
      {
         this.owner.screenMng_mc.getScreenByName("game_mc").container.container.getConnectedFunkey();
      }
      return true;
   }
   function getBittyByte(Void)
   {
      return this.oBittyByte;
   }
   function startSession(Void)
   {
      return this.stats_cls.startSession();
   }
   function setMusicVolume(__n)
   {
      this.nMusicVolume = __n;
      var _loc2_;
      if(this.data_xml != null)
      {
         _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"music",true);
         _loc2_.attributes.volume = this.nMusicVolume;
      }
      this.owner.screenMng_mc.setMusicVolume(this.nMusicVolume);
   }
   function getMusicVolume(Void)
   {
      return this.nMusicVolume;
   }
   function setSoundFXVolume(__n)
   {
      this.nSoundFXVolume = __n;
      var _loc2_;
      if(this.data_xml != null)
      {
         _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"soundfx",true);
         _loc2_.attributes.volume = this.nSoundFXVolume;
      }
      this.owner.screenMng_mc.setSoundFXVolume(this.nSoundFXVolume);
   }
   function getSoundFXVolume(Void)
   {
      return this.nSoundFXVolume;
   }
   function addAllItem(__cnt)
   {
      this.itemsDP_cls.addAllItem(__cnt);
   }
   function addItem(__id, __cnt)
   {
      this.itemsDP_cls.addItem(__id,__cnt);
   }
   function removeItem(__id, __cnt)
   {
      this.itemsDP_cls.removeItem(__id,__cnt);
   }
   function findItem(__id)
   {
      return this.itemsDP_cls.findItem(__id);
   }
   function findItemByUniqueId(__id)
   {
      return this.itemsDP_cls.findItemByUniqueId(__id);
   }
   function buyItem(__id, __cnt, __curr)
   {
      this.itemsDP_cls.buyItem(__id,__cnt,__curr);
   }
   function getItems(Void)
   {
      return this.itemsDP_cls.getItems();
   }
   function addGame(__id, __zone, __flag)
   {
      var _loc2_ = this.findGame(__id);
      var _loc3_;
      if(_loc2_ == null)
      {
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"games",true);
         _loc2_ = this.addNewNode(_loc3_,"game");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.is_free = "false";
         _loc2_.attributes.zone = __zone;
      }
      _loc2_.attributes.zone = __zone;
      _loc2_.attributes.is_free = __flag != null ? __flag.toString() : "true";
      return _loc2_;
   }
   function findGame(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"games",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"game",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateGame(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"games",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"game",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addMilestone(__id, __zone)
   {
      if(this.findMilestone(__id,__zone) != null)
      {
         return undefined;
      }
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"milestones",true);
      var _loc2_ = this.addNewNode(_loc4_,"milestone");
      _loc2_.attributes.id = __id;
      if(__zone != null && __zone != "")
      {
         _loc2_.attributes.zone = __zone;
      }
      _loc4_.appendChild(_loc2_);
   }
   function findMilestone(__id, __zone)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"milestones",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"milestone",true);
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            if(__zone == null)
            {
               return _loc3_[_loc2_];
            }
            if(_loc3_[_loc2_].attributes.zone != null && _loc3_[_loc2_].attributes.zone == __zone)
            {
               return _loc3_[_loc2_];
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function addTrophy(__trophy_id, __points, __game_id)
   {
      var _loc2_ = this.findTrophy(__trophy_id);
      var _loc3_;
      if(_loc2_ == null)
      {
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"trophies",true);
         _loc2_ = this.addNewNode(_loc3_,"trophy");
         _loc2_.attributes.id = __trophy_id;
         _loc2_.attributes.points = __points;
         _loc2_.attributes.gameid = __game_id;
      }
   }
   function findTrophy(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"trophies",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"trophy",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getTrophiesByGame(__game_id)
   {
      var _loc4_ = new Array();
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"trophies",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"trophy",true);
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.gameid != null && _loc3_[_loc2_].attributes.gameid == __game_id)
         {
            _loc4_.push(_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function updateHighScore(__id, __points)
   {
      if(__id == null || __points == null)
      {
         return undefined;
      }
      var _loc2_ = this.findTrophy(__id);
      if(_loc2_ == null)
      {
         return undefined;
      }
      var _loc4_ = !isNaN(parseInt(_loc2_.attributes.points)) ? parseInt(_loc2_.attributes.points) : 0;
      if(_loc4_ < __points)
      {
         _loc2_.attributes.points = __points;
      }
   }
   function findChatRoom(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"chats",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"chat",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function updateChatRoom(__id, __time)
   {
      var _loc2_ = this.findChatRoom(__id);
      var _loc3_;
      if(_loc2_ == null)
      {
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"chats",true);
         _loc2_ = this.addNewNode(_loc3_,"chat");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.t = __time;
         _loc2_.attributes.is_free = "0";
      }
      else
      {
         _loc2_.attributes.t = !isNaN(Number(_loc2_.attributes.t)) ? Number(_loc2_.attributes.t) + __time : __time;
      }
      if(_loc2_.attributes.is_free == "0" && Number(_loc2_.attributes.t) >= Number(this._DataMng.getParams("chatunlock_timeout")))
      {
         _loc2_.attributes.is_free = "1";
         this.owner.popupMng_mc.openUnlockChatPopup(__id);
      }
   }
   function getChatRooms(Void)
   {
      return utils.xml.CXMLUtils.findChildByName(this.data_xml,"chats",true);
   }
   function findShard(__zone, __game)
   {
      var _loc7_ = this.getZone(__zone);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"gem",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"shard",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.game == __game)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function addShard(__game, __zone)
   {
      var _loc2_ = this.findShard(__zone,__game);
      if(_loc2_ == null)
      {
         this.saveGameScore(__zone,__game,0);
         _loc2_ = this.findShard(__zone,__game);
      }
      _loc2_.attributes.has_shard = 1;
   }
   function hasShard(__zone, __game)
   {
      var _loc2_ = this.findShard(__zone,__game);
      return _loc2_ != null && _loc2_.attributes.has_shard == "1";
   }
   function getShardCount(__zone)
   {
      var _loc4_ = 0;
      var _loc7_ = this.getZone(__zone);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"gem",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"shard",true);
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.has_shard == "1")
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function hasGem(__zone)
   {
      var _loc3_ = this.getShardCount(__zone);
      if(_loc3_ == 0)
      {
         if(this.getArtefact("gem","gem_" + __zone)[0] != null)
         {
            return true;
         }
      }
      if(__zone == "island" || __zone == "day" || __zone == "night")
      {
         return _loc3_ == 1;
      }
      return _loc3_ >= 4;
   }
   function getGemCount(Void)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"zone",true);
      var _loc4_ = 0;
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         if(this.hasGem(_loc3_) == true)
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function getGemS1Count(Void)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"zone",true);
      var _loc4_ = 0;
      var _loc6_ = _loc5_.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = _loc5_[_loc3_].attributes.id;
         if(_loc2_ == "city" || _loc2_ == "lava" || _loc2_ == "space" || _loc2_ == "underwater")
         {
            if(this.hasGem(_loc2_))
            {
               _loc4_ = _loc4_ + 1;
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function addSpItem(__game, __zone)
   {
      var _loc2_ = this.findShard(__zone,__game);
      if(_loc2_ == null)
      {
         this.saveGameScore(__zone,__game,0);
         _loc2_ = this.findShard(__zone,__game);
      }
      _loc2_.attributes.has_item = 1;
   }
   function hasSpItem(__zone, __game)
   {
      var _loc2_ = this.findShard(__zone,__game);
      return _loc2_ != null && _loc2_.attributes.has_item == "1";
   }
   function saveGameScore(__zone, __game, __score)
   {
      var _loc2_ = this.findShard(__zone,__game);
      var _loc3_ = 0;
      var _loc5_;
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc5_ = this.getZone(__zone);
         _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"gem",true);
         if(_loc4_ == null)
         {
            _loc4_ = this.addNewNode(_loc5_,"gem");
         }
         _loc2_ = this.addNewNode(_loc4_,"shard");
         _loc2_.attributes.game = __game;
         _loc3_ = __score != null ? __score : 0;
         _loc2_.attributes.score = _loc3_;
         _loc2_.attributes.has_shard = 0;
      }
      else
      {
         _loc3_ = __score != null ? Number(_loc2_.attributes.score) + __score : Number(_loc2_.attributes.score);
         _loc2_.attributes.score = _loc3_;
      }
      return _loc3_;
   }
   function getMap(__zone)
   {
      var _loc2_ = this.getZone(__zone);
      return String(utils.xml.CXMLUtils.findChildByName(_loc2_,"map",true).attributes.tiles);
   }
   function setMap(__zone, __tiles)
   {
      var _loc3_ = this.getZone(__zone);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"map",true);
      if(_loc2_.attributes.tiles != __tiles)
      {
         _loc2_.attributes.tiles = __tiles;
      }
   }
   function hasTalisman(Void)
   {
      return Boolean(utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"talisman",0));
   }
   function setTalisman(__flag)
   {
      if(__flag == null)
      {
         __flag = false;
      }
      this.data_xml.attributes.talisman = Number(__flag);
      this.owner.toolBar_mc.showHoodwink(__flag);
   }
   function hasPineapple(Void)
   {
      var _loc2_ = false;
      if(this.data_xml.attributes.pineapple == null)
      {
         this.data_xml.attributes.pineapple = 0;
      }
      else
      {
         _loc2_ = Boolean(utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"pineapple",0));
      }
      return _loc2_;
   }
   function setPineapple(__flag)
   {
      if(__flag == null)
      {
         __flag = false;
      }
      this.data_xml.attributes.pineapple = Number(__flag);
      this.owner.toolBar_mc.showPineapple(__flag);
   }
   function hasArtefact(__name, __id)
   {
      var _loc3_ = this.getArtefact(__name,__id);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.a == null || _loc3_[_loc2_].attributes.a != null && _loc3_[_loc2_].attributes.a == "1")
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function getArtefact(__name, __id)
   {
      var _loc4_ = new Array();
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"artefacts",true);
      var _loc8_ = _loc7_.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = _loc7_.childNodes[_loc3_];
         if(__id != null)
         {
            if(_loc2_.attributes.id == __id && _loc2_.nodeName == __name)
            {
               _loc4_.push(_loc2_);
            }
         }
         else if(_loc2_.nodeName == __name)
         {
            _loc4_.push(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function getArtefactByParam(__name, __id, __param)
   {
      var _loc4_ = new Array();
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"artefacts",true);
      var _loc6_ = _loc5_.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc6_)
      {
         _loc2_ = _loc5_.childNodes[_loc3_];
         if(_loc2_.attributes[__param] == __id && _loc2_.nodeName == __name)
         {
            _loc4_.push(_loc2_);
         }
         _loc3_ = _loc3_ + 1;
      }
      return _loc4_;
   }
   function setArtefact(__name, __id, __props)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"artefacts",true);
      var _loc5_ = this.getArtefact(__name,__id);
      var _loc3_;
      if(_loc5_.length == 0)
      {
         _loc3_ = this.addNewNode(_loc6_,__name);
      }
      else
      {
         _loc3_ = _loc5_[0];
      }
      if(_loc3_.attributes.id == null)
      {
         _loc3_.attributes.id = __id;
      }
      if(__props != null)
      {
         for(var _loc4_ in __props)
         {
            _loc3_.attributes[_loc4_] = __props[_loc4_];
         }
      }
   }
   function removeArtefact(__name, __id)
   {
      var _loc3_ = this.getArtefact(__name,__id);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         _loc3_[_loc2_].removeNode();
         _loc2_ = _loc2_ + 1;
      }
   }
   function hasCar(Void)
   {
      return !(this.data_xml.attributes.car != null && this.data_xml.attributes.car == "1") ? false : true;
   }
   function setCar(__flag)
   {
      var _loc2_ = __flag != null ? String(Number(__flag)) : "0";
      if(this.data_xml.attributes.car == null || this.data_xml.attributes.car != _loc2_)
      {
         this.data_xml.attributes.car = _loc2_;
      }
   }
   function hasPhone(Void)
   {
      return !(this.data_xml.attributes.phone != null && this.data_xml.attributes.phone == "1") ? false : true;
   }
   function setPhone(__flag)
   {
      var _loc2_ = __flag != null ? String(Number(__flag)) : "0";
      if(this.data_xml.attributes.phone == null || this.data_xml.attributes.phone != _loc2_)
      {
         this.data_xml.attributes.phone = _loc2_;
      }
   }
   function hasCPhone(Void)
   {
      return !(this.data_xml.attributes.cphone != null && this.data_xml.attributes.cphone == "1") ? false : true;
   }
   function setCPhone(__flag)
   {
      var _loc2_ = __flag != null ? String(Number(__flag)) : "0";
      if(this.data_xml.attributes.cphone == null || this.data_xml.attributes.cphone != _loc2_)
      {
         this.data_xml.attributes.cphone = _loc2_;
         this.owner.toolBar_mc.initChatBtn();
      }
   }
   function addRemovedObject(__zone, __id, __type, __kind)
   {
      var _loc8_ = this.getZone(__zone);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"removed-objects",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"object",true);
      var _loc4_;
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            _loc4_ = _loc3_[_loc2_];
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      if(_loc4_ == null)
      {
         _loc4_ = this.addNewNode(_loc7_,"object");
         _loc4_.attributes.id = __id;
         _loc4_.attributes.type = __type;
         _loc4_.attributes.kind = __kind;
      }
   }
   function getRemovedObjectCount(__zone, __type, __kind)
   {
      var _loc8_ = this.getZone(__zone);
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"removed-objects",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"object",true);
      var _loc4_ = 0;
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.type == __type && _loc3_[_loc2_].attributes.kind == __kind)
         {
            _loc4_ = _loc4_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function getRemovedObjects(__zone)
   {
      var _loc2_ = this.getZone(__zone);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"removed-objects",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc3_,"object",true);
      return _loc4_;
   }
   function isRemovedObject(__zone, __id)
   {
      var _loc6_ = this.getZone(__zone);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc6_,"removed-objects",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"object",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function getZone(__zone)
   {
      var _loc4_;
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"zone",true);
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc3_[_loc2_].attributes.id == __zone)
         {
            _loc4_ = _loc3_[_loc2_];
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc9_;
      var _loc8_;
      var _loc10_;
      if(_loc4_ == null)
      {
         _loc4_ = this.addNewNode(_loc7_,"zone");
         _loc4_.attributes.id = __zone;
         _loc9_ = this.addNewNode(_loc4_,"gem");
         _loc9_.attributes.count = 0;
         _loc8_ = this.addNewNode(_loc4_,"map");
         _loc8_.attributes.tiles = "0000000000000000000000000";
         _loc10_ = this.addNewNode(_loc4_,"removed-objects");
      }
      return _loc4_;
   }
   function completeGame(__series)
   {
      this.data_xml.attributes.complete = "1";
      this.isGameCompleted = true;
      this.stats_cls.addStats("completegame",{series:__series,time:this.getPlayTime()});
   }
   function getPlayTime(Void)
   {
      return this.nPlayTime;
   }
   function getTimeAsMinutes(__date)
   {
      return Math.floor(Math.round(__date.getTime() / 1000) / 60);
   }
   function getTimeAsHour(__date)
   {
      return Math.floor(this.getTimeAsMinutes(__date) / 60);
   }
   function getTimeAsString(__date)
   {
      var _loc1_ = __date;
      var _loc6_ = _loc1_.getMonth() + 1;
      var _loc9_ = _loc6_ >= 10 ? String(_loc6_) : "0" + _loc6_;
      var _loc4_ = _loc1_.getDate();
      var _loc8_ = _loc4_ >= 10 ? String(_loc4_) : "0" + _loc4_;
      var _loc11_ = String(_loc1_.getFullYear());
      var _loc3_ = _loc1_.getHours();
      var _loc7_ = _loc3_ >= 10 ? String(_loc3_) : "0" + _loc3_;
      var _loc5_ = _loc1_.getMinutes();
      var _loc10_ = _loc5_ >= 10 ? String(_loc5_) : "0" + _loc5_;
      var _loc2_ = _loc1_.getSeconds();
      var _loc13_ = _loc2_ >= 10 ? String(_loc2_) : "0" + _loc2_;
      var _loc12_ = _loc9_ + "/" + _loc8_ + "/" + _loc11_ + " " + _loc7_ + ":" + _loc10_ + ":" + _loc2_;
      return _loc12_;
   }
   function saveUpdate4Stats(Void)
   {
      this.stats_cls.addStats("autoupdate",{date:this.getTimeAsString(new Date())});
   }
   function addStats(__index, __attr)
   {
      return this.stats_cls.addStats(__index,__attr);
   }
   function getStats(__index, __attr)
   {
      return this.stats_cls.getStats(__index,__attr);
   }
   function getProfileStats(Void)
   {
      var _loc2_ = new XML("<profile />").firstChild;
      var _loc4_ = new XML(this.stats_cls.xStats.toString()).firstChild;
      _loc2_.appendChild(_loc4_);
      for(var _loc3_ in this.data_xml.attributes)
      {
         _loc2_.attributes[_loc3_] = this.data_xml.attributes[_loc3_];
      }
      return _loc2_;
   }
   function updateStats(__index, __attr)
   {
      this.stats_cls.updateStats(__index,__attr);
   }
   function saveCribStats(__localy, __server, __uploaded)
   {
      this.stats_cls.saveCribStats(__localy,__server,__uploaded);
   }
   function enterGrandstands(__id)
   {
      this.stats_cls.enterGrandstands(__id);
   }
   function addPortalStats(__from, __to)
   {
      this.stats_cls.addPortalStats(__from,__to);
   }
   function addDistractionStats(__id, __result, __obj)
   {
      this.stats_cls.addDistractionStats(__id,__result,__obj);
   }
   function addHenchmanStats(__id, __result)
   {
      this.stats_cls.addHenchmanStats(__id,__result);
   }
   function updateItemByStats(__xml)
   {
      var _loc7_ = new XML(__xml.toString()).firstChild;
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"statistics",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"items",true);
      if(_loc4_ == null)
      {
         _loc5_.appendChild(new XML("<items/>").firstChild);
         _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"items",true);
      }
      var _loc3_ = this.createIndexArray(this.getItems());
      var _loc2_ = this.createIndexArray(utils.xml.CXMLUtils.findChildrenByName(_loc4_,"item",true));
      for(var _loc6_ in _loc3_)
      {
         if(_loc2_[_loc6_] == null)
         {
            _loc2_[_loc6_] = _loc3_[_loc6_];
         }
      }
      _loc4_.removeNode();
      _loc5_.appendChild(new XML("<items/>").firstChild);
      _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"items",true);
      for(_loc6_ in _loc2_)
      {
         _loc4_.appendChild(new XML("<item id=\"" + _loc6_ + "\" count=\"" + utils.xml.CXMLUtils.getAttributeAsString(_loc2_[_loc6_],"total","0") + "\"/>").firstChild);
      }
      return _loc7_.toString();
   }
   function createIndexArray(__arr)
   {
      var _loc7_ = new Array();
      var _loc2_ = 0;
      var _loc5_;
      var _loc1_;
      var _loc3_;
      while(_loc2_ < __arr.length)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(__arr[_loc2_],"id","");
         _loc1_ = __arr[_loc2_];
         _loc3_ = new XML("<item/>").firstChild;
         for(var _loc6_ in _loc1_.attributes)
         {
            _loc3_.attributes[_loc6_] = _loc1_.attributes[_loc6_];
         }
         _loc7_[_loc5_] = _loc3_;
         _loc2_ = _loc2_ + 1;
      }
      return _loc7_;
   }
   function getSaveCribs(Void)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"cribs",true);
      var _loc2_;
      var _loc3_;
      if(_loc4_ == null)
      {
         _loc4_ = this.addNewNode(this.data_xml,"cribs");
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = this.addNewNode(_loc4_,"crib");
            _loc3_.attributes.ord = _loc2_;
            _loc3_.attributes.name = "EMPTY";
            _loc2_ = _loc2_ + 1;
         }
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc4_,"crib",true);
      return _loc5_;
   }
   function setSaveCrib(__name, __index)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"cribs",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"crib",true);
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"ord",null);
         if(__index == _loc4_)
         {
            _loc3_[_loc2_].attributes.name = __name;
            this.setCribName(__name);
            return undefined;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function cleaSaveCrib(__name)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"cribs",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"crib",true);
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"name",null);
         if(__name == _loc4_)
         {
            _loc3_[_loc2_].attributes.name = "EMPTY";
            this.setCribName("EMPTY");
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setCribName(__name)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"bitty-crib",true);
      _loc2_.attributes.name = escape(__name);
   }
   function getCribName(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"bitty-crib",true);
      return unescape(_loc2_.attributes.name).toUpperCase();
   }
   function setDirtLevel(__level)
   {
      CLogger.trace("User::setDirtLevel:" + __level);
      if(__level == null)
      {
         return undefined;
      }
      var _loc2_ = __level;
      if(_loc2_ < 0)
      {
         _loc2_ = 0;
      }
      else if(_loc2_ > 5)
      {
         _loc2_ = 5;
      }
      this.owner.screenMng_mc.updateDirtLevel(this.nDirtLevel,_loc2_);
      var _loc4_ = this.getTimeAsMinutes(new Date());
      this.dirtNode_xml.attributes.timer = this.nDirtTimer = _loc4_;
      this.dirtNode_xml.attributes.level = this.nDirtLevel = _loc2_;
   }
   function getDirtLevel(Void)
   {
      return this.nDirtLevel;
   }
   function getDirtTimer(Void)
   {
      return this.nDirtTimer;
   }
   function setCleaning(__id)
   {
      var _loc2_ = this.getCleaning(__id);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.dirtNode_xml,"cleaning");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.time = 0;
      }
      var _loc3_ = this.getTimeAsMinutes(new Date());
      _loc2_.attributes.time = _loc3_;
      if(this.nDirtLevel == 0)
      {
         this.dirtNode_xml.attributes.timer = _loc3_;
      }
   }
   function getCleaning(__id)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.dirtNode_xml,"cleaning",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setDistraction(__id)
   {
      var _loc2_ = this.getDistraction(__id);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.distractionsNode_xml,"distraction");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.time = 0;
      }
      var _loc3_ = this.getTimeAsMinutes(new Date());
      _loc2_.attributes.time = _loc3_;
   }
   function getDistraction(__id)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.distractionsNode_xml,"distraction",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setQuest(__id, __result)
   {
      var _loc3_ = this.getQuest(__id);
      var _loc2_;
      if(_loc3_ == null)
      {
         _loc3_ = this.addNewNode(utils.xml.CXMLUtils.findChildByName(this.data_xml,"quests",true),"quest");
         _loc3_.attributes.id = __id;
         _loc3_.attributes.cnt = 1;
      }
      else if(__result == "1" && _loc3_.attributes.r != "1")
      {
         _loc3_.attributes.cnt = parseInt(_loc3_.attributes.cnt) + 1;
         _loc2_ = _loc3_.childNodes.length - 1;
         while(_loc2_ >= 0)
         {
            _loc3_.childNodes[_loc2_].removeNode();
            _loc2_ = _loc2_ - 1;
         }
      }
      _loc3_.attributes.time = this.getTimeAsMinutes(new Date());
      _loc3_.attributes.r = __result;
      return _loc3_;
   }
   function getQuest(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"quests",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"quest",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setActivityBridge(__zone, __id, __bln)
   {
      var _loc2_ = this.findBridge(__zone,__id);
      var _loc3_;
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc3_ = this.getZone(__zone);
         _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"bridges",true);
         _loc2_ = this.addNewNode(_loc4_,"bridge");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.value = 0;
         _loc2_.attributes.used = 0;
         _loc2_.attributes.order = 0;
      }
      _loc2_.attributes.value = Number(__bln);
   }
   function setStoneUsage(__zone, __id, __bln, _ord)
   {
      var _loc2_ = this.findBridge(__zone,__id);
      _loc2_.attributes.used = Number(__bln);
      _loc2_.attributes.order = _ord;
   }
   function getActivityBridge(__zone, __id)
   {
      var _loc2_ = this.findBridge(__zone,__id);
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"value",0);
      return Boolean(_loc3_);
   }
   function getXMLBridge(__zone)
   {
      var _loc3_ = this.getZone(__zone);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"bridges",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(_loc3_,"bridges");
         _loc2_.attributes.is_open = "0";
      }
      return _loc2_;
   }
   function findBridge(__zone, __id)
   {
      var _loc6_ = this.getXMLBridge(__zone);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"bridge",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function setOpenGate(__zone, __bln)
   {
      if(__bln == null)
      {
         __bln = false;
      }
      var _loc3_ = this.getXMLBridge(__zone);
      _loc3_.attributes.is_open = Number(__bln);
   }
   function setPromocode(__xml)
   {
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__xml,"value","");
      if(this.getPromocode(_loc3_) != null)
      {
         return undefined;
      }
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"promocodes",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.data_xml,"promocodes");
      }
      _loc2_.appendChild(__xml);
      this.stats_cls.addStats("promocode",{id:_loc3_});
   }
   function getPromocode(__value)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"promocodes",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"promocode",true);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc2_],"value","");
         if(__value.toLowerCase() == _loc3_.toLowerCase())
         {
            return _loc4_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return undefined;
   }
   function addNewNode(__xml, __name)
   {
      var _loc2_ = new XML("<" + __name + "/>");
      var _loc1_ = utils.xml.CXMLUtils.findChildByName(_loc2_,__name,true);
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function addNewCribRoom(__defXML)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.getCrib(),"screens",true);
      var _loc3_ = this.addNewNode(_loc5_,"screen");
      for(var _loc4_ in __defXML.attributes)
      {
         _loc3_.attributes[_loc4_] = __defXML.attributes[_loc4_];
      }
   }
   function createIndexesArray(__xml, __name)
   {
      var _loc3_ = new Array();
      var _loc2_ = utils.xml.CXMLUtils.findChildrenByName(__xml,__name,true);
      var _loc4_ = _loc2_.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc4_)
      {
         _loc3_[_loc2_[_loc1_].attributes.id] = _loc2_[_loc1_];
         _loc1_ = _loc1_ + 1;
      }
      return _loc3_;
   }
   function initCurse(Void)
   {
      if(this.findMilestone("17") == null)
      {
         this.owner.popupMng_mc.openMilestonePopup("17");
      }
   }
   function createGribXml(__name)
   {
      this.forceSaveProfile();
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(this.getData(),"name","");
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(this.getData(),"car","0");
      var _loc2_ = new XML("<profile name=\"" + _loc5_ + "\" car=\"" + _loc4_ + "\">" + this.getZones().toString() + this.getGames().toString() + this.getChats().toString() + this.getTrophies().toString() + this.getMilestones().toString() + this.getCrib().toString() + this.getArtefacts("gem") + "</profile>").firstChild;
      if(__name != null && __name != "")
      {
         _loc2_.attributes.crib_name = __name;
      }
      return _loc2_;
   }
   function setProfileId(__id)
   {
      this.data_xml.attributes.sid = __id;
      this.forceSaveProfile();
   }
   function getProfileId(Void)
   {
      return !(this.data_xml.attributes.sid == "" || this.data_xml.attributes.sid == null) ? this.data_xml.attributes.sid : 0;
   }
   function addBonusItems(xDefault)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(xDefault,"menu",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc6_,"items",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"item",true);
      var _loc5_ = _loc4_.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = _loc4_[_loc3_].attributes.id;
         if(_loc2_ != null && this.itemsDP_cls.findItem(_loc2_) == null && this._DataMng.getItemData(_loc2_) != null)
         {
            this.itemsDP_cls.addItem(_loc2_,parseInt(_loc4_[_loc3_].attributes.total));
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function localLogin(playerData)
   {
      CLogger.trace("User::localLogin: " + playerData.name + "  " + playerData.gname);
      this.oPlayerData = playerData;
      this.setName(this.oPlayerData.gname != "" ? this.oPlayerData.gname : this.oPlayerData.name);
      this.setPwd(this.oPlayerData.password);
      if(this.data_xml == null)
      {
         this.owner.UserList.saveUser(this.oPlayerData);
         this.owner.Comm.loadData(this.oPlayerData.name,"profile");
      }
      else
      {
         this.updateUserRegInfo(this.oPlayerData);
      }
   }
   function updateUserRegInfo(playerData)
   {
      this.owner.UserList.saveUser(playerData);
      this.data_xml.attributes.gname = playerData.gname;
      this.data_xml.attributes.hintQ = playerData.hintQ;
      this.data_xml.attributes.hintA = playerData.hintA;
      this.data_xml.attributes.password = playerData.password;
      this.sGName = playerData.gname;
      this.forceSaveProfile();
   }
   function createPlayerProfile(playerData)
   {
      this.owner.Comm.createPlayer(playerData);
      var _loc2_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_PROFILE_XML",""));
      _loc2_.attributes.name = escape(playerData.name);
      _loc2_.attributes.password = escape(playerData.password);
      _loc2_.attributes.savepassword = playerData.savepassword;
      _loc2_.attributes.hintQ = escape(playerData.hintQ);
      _loc2_.attributes.hintA = escape(playerData.hintA);
      _loc2_.attributes.gname = escape(playerData.gname);
      this.owner.Comm.saveData(playerData.name,"profile",_loc2_);
      utils.storages.CStaticStorage.setData("USER_PROFILE_XML",_loc2_);
      this.bHasProfile = true;
   }
}
