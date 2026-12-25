class CUser
{
   var data_xml;
   var isGameCompleted;
   var nBalance;
   var nMusicVolume;
   var nPlayTime;
   var nSoundFXVolume;
   var objDataSet;
   var owner;
   var sName;
   var sPwd;
   var sToday;
   var sUserId;
   var statsNode_xml;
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
      this.sPwd = "";
      this.sUserId = "";
      this.nBalance = 0;
      this.data_xml = null;
      this.nSoundFXVolume = 50;
      this.nMusicVolume = 50;
      this.timerTimeout = 60000;
      clearInterval(this.timerInterval);
      this.isGameCompleted = false;
      var _loc2_ = new Date();
      this.sToday = _loc2_.getMonth() + 1 + "/" + _loc2_.getDate() + "/" + _loc2_.getFullYear();
   }
   function saveProfile(Void)
   {
      this.forceSaveProfile();
   }
   function forceSaveProfile(Void)
   {
      if(this.data_xml == null || this.sName == null || this.sName == "")
      {
         return undefined;
      }
      this.owner.Comm.saveData(this.getName(),"profile",this.data_xml);
   }
   function updateTimer(Void)
   {
      CLogger.trace("User::updateTimer: ");
      this.nPlayTime = this.statsNode_xml.attributes.minutes != null ? parseInt(this.statsNode_xml.attributes.minutes) + 1 : 1;
      this.statsNode_xml.attributes.minutes = this.nPlayTime;
      this.forceSaveProfile();
   }
   function setData(__doc)
   {
      this.data_xml = __doc;
      this.fixItemsS1();
      this.setUserId(this.data_xml.attributes.userid);
      this.setName(this.data_xml.attributes.name);
      this.setBalance(parseFloat(this.data_xml.attributes.balance));
      this.isGameCompleted = this.data_xml.attributes.complete != null ? Boolean(parseInt(this.data_xml.attributes.complete)) : false;
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"music",true);
      this.setMusicVolume(parseInt(_loc3_.attributes.volume));
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"soundfx",true);
      this.setSoundFXVolume(parseInt(_loc2_.attributes.volume));
      this.statsNode_xml = utils.xml.CXMLUtils.findChildByName(this.data_xml,"statistics",true);
      if(this.statsNode_xml == null)
      {
         this.statsNode_xml = this.addNewNode(this.data_xml,"statistics");
         this.statsNode_xml.attributes.sessions = 0;
         this.statsNode_xml.attributes.days = 1;
         this.statsNode_xml.attributes.minutes = 0;
         this.statsNode_xml.attributes.date = this.sToday;
      }
      this.nPlayTime = parseInt(this.statsNode_xml.attributes.minutes);
      this.startSession();
      this.setBittyByte(this.oBittyByte.id);
      clearInterval(this.timerInterval);
      this.timerInterval = setInterval(this,"updateTimer",this.timerTimeout);
   }
   function fixItemsS1(Void)
   {
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"items",true);
      if(_loc7_.attributes.fixed != null && _loc7_.attributes.fixed == 1)
      {
         return undefined;
      }
      _loc7_.attributes.fixed = 1;
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"item",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc2_],"count",0);
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc2_],"used",0);
         if(_loc4_ < 0)
         {
            _loc4_ = 0;
         }
         _loc5_[_loc2_].attributes.count = _loc4_ + Math.abs(_loc3_);
         if(_loc3_ < 0)
         {
            _loc3_ = 0;
            _loc5_[_loc2_].attributes.used = 0;
         }
         _loc2_ = _loc2_ + 1;
      }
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
   function setUserId(__id)
   {
      CLogger.trace("User::setUserId: " + __id);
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
      CLogger.trace("User::SetName: " + __name);
      this.sName = __name;
      this.owner.toolBar_mc.showName(this.sName);
      if(this.data_xml != null && this.data_xml.attributes.name != this.sName)
      {
         this.data_xml.attributes.name = this.sName;
         this.forceSaveProfile();
      }
   }
   function getName(Void)
   {
      return this.sName;
   }
   function setPwd(__pwd)
   {
      this.sPwd = __pwd;
   }
   function getPwd(Void)
   {
      return this.sPwd;
   }
   function setBalance(__n)
   {
      this.nBalance = !(isNaN(__n) || __n < 0) ? __n : 0;
      this.owner.toolBar_mc.showBalance(String(this.nBalance));
      if(this.data_xml != null && parseFloat(this.data_xml.attributes.balance) != this.nBalance)
      {
         this.data_xml.attributes.balance = String(this.nBalance);
         this.forceSaveProfile();
      }
   }
   function changeBalance(__n)
   {
      this.setBalance(this.getBalance() + __n);
      return this.nBalance;
   }
   function getBalance(Void)
   {
      return this.nBalance;
   }
   function setBittyByte(__id)
   {
      if(__id == undefined)
      {
         return undefined;
      }
      this.oBittyByte = this.objDataSet.getBittyData(String(__id));
      if(this.oBittyByte == null)
      {
         this.oBittyByte = {id:String(__id),rarity:"0",url:"",name:"",series:0};
         return false;
      }
      this.owner.screenMng_mc.updateBittyByte(this.oBittyByte);
      this.owner.toolBar_mc.updateBittyByte(this.oBittyByte);
      var _loc3_;
      var _loc4_;
      if(this.data_xml != null)
      {
         _loc3_ = this.getStats("funkey",{id:__id});
         if(_loc3_ == null)
         {
            this.addStats("funkey",{id:__id,count:1});
         }
         else
         {
            this.updateStats("funkey",{id:__id,count:parseInt(_loc3_.attributes.count) + 1});
         }
         _loc4_ = this.getStats("series",{id:this.oBittyByte.series});
         if(_loc4_ == null)
         {
            this.addStats("series",{id:this.oBittyByte.series});
         }
      }
      return true;
   }
   function getBittyByte(Void)
   {
      return this.oBittyByte;
   }
   function startSession(Void)
   {
      CLogger.trace("User::startSession:");
      var _loc2_ = parseInt(this.statsNode_xml.attributes.sessions);
      _loc2_ = !isNaN(_loc2_) ? _loc2_ : 0;
      this.statsNode_xml.attributes.sessions = _loc2_ + 1;
      var _loc3_;
      if(this.statsNode_xml.attributes.date != this.sToday)
      {
         _loc3_ = parseInt(this.statsNode_xml.attributes.days);
         _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
         this.statsNode_xml.attributes.days = _loc3_ + 1;
         this.statsNode_xml.attributes.date = this.sToday;
         this.owner.Comm.sendStatistics(new XML(this.statsNode_xml.toString()).firstChild);
      }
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
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"items",true);
      var _loc8_ = this.createIndexesArray(_loc7_,"item");
      var _loc2_;
      var _loc5_;
      var _loc3_;
      var _loc4_;
      for(var _loc9_ in this.objDataSet.arrStaffId)
      {
         _loc2_ = _loc8_[_loc9_];
         if(_loc2_ == undefined)
         {
            _loc5_ = new XML();
            _loc2_ = _loc5_.createElement("item");
            _loc2_.attributes.id = _loc9_;
            _loc2_.attributes.count = 1;
            _loc2_.attributes.used = 0;
            _loc7_.appendChild(_loc2_);
         }
         else
         {
            _loc3_ = parseInt(_loc2_.attributes.count);
            _loc4_ = _loc3_ + __cnt <= 99 ? _loc3_ + __cnt : 99;
            _loc2_.attributes.count = _loc4_;
         }
      }
      this.owner.toolBar_mc.mcMenu.updateItemsMenu();
   }
   function addItem(__id, __cnt)
   {
      CLogger.trace("User::addItem: " + __id + " cnt=" + __cnt);
      var _loc2_ = this.findItem(__id);
      var _loc8_;
      var _loc6_;
      var _loc9_;
      var _loc3_;
      var _loc4_;
      if(_loc2_ == undefined)
      {
         _loc8_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true);
         _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"items",true);
         _loc9_ = new XML();
         _loc2_ = _loc9_.createElement("item");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.count = 1;
         _loc2_.attributes.used = 0;
         _loc6_.appendChild(_loc2_);
      }
      else
      {
         _loc3_ = parseInt(_loc2_.attributes.count);
         _loc4_ = _loc3_ + __cnt <= 99 ? _loc3_ + __cnt : 99;
         _loc2_.attributes.count = _loc4_;
      }
      this.owner.toolBar_mc.mcMenu.updateItemsMenu();
      this.forceSaveProfile();
   }
   function findItem(__id)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"item",true);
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
   function buyItem(__id, __cnt)
   {
      this.addItem(__id,__cnt);
      var _loc3_ = this.getStats("item",{id:__id});
      if(_loc3_ == null)
      {
         this.addStats("item",{id:__id,count:__cnt});
      }
      else
      {
         this.updateStats("item",{id:__id,count:parseInt(_loc3_.attributes.count) + __cnt});
      }
   }
   function getItems(Void)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"menu",true);
      var _loc2_ = utils.xml.CXMLUtils.findChildrenByName(_loc4_,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc2_,"item",true);
      return _loc3_;
   }
   function addGame(__id, __zone)
   {
      CLogger.trace("User::addGame: " + __id + " " + __zone);
      var _loc2_ = this.findGame(__id);
      var _loc3_;
      var _loc6_;
      if(_loc2_ == undefined)
      {
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"games",true);
         _loc6_ = new XML();
         _loc2_ = _loc6_.createElement("game");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.is_free = "false";
         _loc2_.attributes.zone = __zone;
         _loc3_.appendChild(_loc2_);
      }
      _loc2_.attributes.zone = __zone;
      _loc2_.attributes.is_free = "true";
      this.forceSaveProfile();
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
   function addMilestone(__id)
   {
      CLogger.trace("User::addMilestone: " + __id);
      if(this.findMilestone(__id) != null)
      {
         return undefined;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"milestones",true);
      var _loc3_ = new XML("<milestone id=\"\" />");
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"milestone",true);
      _loc2_.attributes.id = __id;
      _loc5_.appendChild(_loc2_);
      this.forceSaveProfile();
   }
   function findMilestone(__id)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"milestones",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"milestone",true);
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
   function addTrophy(__id)
   {
      CLogger.trace("User::addTrophy: " + __id);
      var _loc2_ = this.findTrophy(__id);
      var _loc4_;
      var _loc5_;
      if(_loc2_ == undefined)
      {
         _loc4_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"trophies",true);
         _loc5_ = new XML();
         _loc2_ = _loc5_.createElement("trophy");
         _loc2_.attributes.id = __id;
         _loc4_.appendChild(_loc2_);
      }
      this.forceSaveProfile();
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
   function findShard(__zone, __game)
   {
      CLogger.trace("User::findShard: " + __zone + " " + __game);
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
      CLogger.trace("User::addShard: " + __game + " " + __zone);
      var _loc2_ = this.findShard(__zone,__game);
      if(_loc2_ == null)
      {
         this.saveGameScore(__zone,__game,0);
      }
      _loc2_.attributes.has_shard = 1;
      this.forceSaveProfile();
   }
   function saveGameScore(__zone, __game, __score)
   {
      CLogger.trace("User::saveGameScore: " + __zone + " " + __game + "  " + __score);
      var _loc2_ = this.findShard(__zone,__game);
      var _loc3_ = 0;
      var _loc6_;
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc6_ = this.getZone(__zone);
         _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc6_,"gem",true);
         if(_loc4_ == null)
         {
            _loc4_ = this.addNewNode(_loc6_,"gem");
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
      this.forceSaveProfile();
      return _loc3_;
   }
   function hasShard(__zone, __game)
   {
      CLogger.trace("User::hasShard: " + __zone + " " + __game);
      var _loc2_ = this.findShard(__zone,__game);
      return _loc2_ != null && _loc2_.attributes.has_shard == "1";
   }
   function getShardCount(__zone)
   {
      var _loc3_ = 0;
      var _loc7_ = this.getZone(__zone);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc7_,"gem",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"shard",true);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(_loc4_[_loc2_].attributes.has_shard == "1")
         {
            _loc3_ = _loc3_ + 1;
         }
         _loc2_ = _loc2_ + 1;
      }
      CLogger.trace("User::getShardCount: " + __zone + " res=" + _loc3_);
      return _loc3_;
   }
   function hasGem(__zone)
   {
      var _loc2_ = this.getShardCount(__zone);
      CLogger.trace("User::hasGem: res=" + _loc2_);
      return _loc2_ == 4;
   }
   function getGemCount(Void)
   {
      CLogger.trace("User::getGemCount: ");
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
      CLogger.trace("User::getGemCount: res=" + _loc4_);
      return _loc4_;
   }
   function getMap(__zone)
   {
      var _loc2_ = this.getZone(__zone);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"map",true);
      return String(_loc3_.attributes.tiles);
   }
   function setMap(__zone, __tiles)
   {
      var _loc3_ = this.getZone(__zone);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"map",true);
      if(_loc2_.attributes.tiles != __tiles)
      {
         _loc2_.attributes.tiles = __tiles;
         this.forceSaveProfile();
      }
   }
   function hasTalisman(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(this.data_xml,"talisman",0);
      return Boolean(_loc2_);
   }
   function setTalisman(__flag)
   {
      if(__flag == undefined)
      {
         __flag = false;
      }
      this.data_xml.attributes.talisman = Number(__flag);
      this.forceSaveProfile();
   }
   function getZone(__zone)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"zones",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"zone",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __zone)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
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
      var _loc9_;
      if(_loc4_ == undefined)
      {
         _loc9_ = new XML();
         _loc4_ = _loc9_.createElement("object");
         _loc4_.attributes.id = __id;
         _loc4_.attributes.type = __type;
         _loc4_.attributes.kind = __kind;
         _loc7_.appendChild(_loc4_);
      }
      this.forceSaveProfile();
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
   function completeGame(Void)
   {
      this.data_xml.attributes.complete = "1";
      this.isGameCompleted = true;
      this.addStats("completegame",{time:this.statsNode_xml.attributes.minutes});
   }
   function getPlayTime(Void)
   {
      return this.nPlayTime;
   }
   function addStats(__index, __attr)
   {
      if(__index == undefined || __index == "")
      {
         return undefined;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.statsNode_xml,__index + "s",true);
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(this.statsNode_xml,__index + "s");
      }
      var _loc3_ = this.addNewNode(_loc5_,__index);
      for(var _loc4_ in __attr)
      {
         _loc3_.attributes[_loc4_] = __attr[_loc4_];
      }
      this.forceSaveProfile();
      return _loc3_;
   }
   function getStats(__index, __attr)
   {
      if(__index == undefined || __index == "")
      {
         return null;
      }
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.statsNode_xml,__index + "s",true);
      if(_loc7_ == null)
      {
         return null;
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,__index,true);
      if(_loc3_ == null)
      {
         return null;
      }
      var _loc8_ = new Array();
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id != undefined && _loc3_[_loc2_].attributes.id == __attr.id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function updateStats(__index, __attr)
   {
      if(__index == undefined || __index == "")
      {
         return undefined;
      }
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.statsNode_xml,__index + "s",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc8_,__index,true);
      var _loc6_ = _loc4_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc6_)
      {
         if(_loc4_[_loc2_].attributes.id == __attr.id)
         {
            for(var _loc5_ in __attr)
            {
               _loc4_[_loc2_].attributes[_loc5_] = __attr[_loc5_];
            }
         }
         _loc2_ = _loc2_ + 1;
      }
      this.forceSaveProfile();
   }
   function saveCribStats(__localy, __server, __uploaded)
   {
      CLogger.trace("User::saveCribStats: " + __localy + " " + __server + " " + __uploaded);
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.statsNode_xml,"crib",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.addNewNode(this.statsNode_xml,"crib");
         _loc2_.attributes.localy = 0;
         _loc2_.attributes.server = 0;
         _loc2_.attributes.uploaded = 0;
      }
      if(__localy != null && __localy > 0)
      {
         _loc2_.attributes.localy = parseInt(_loc2_.attributes.localy) + __localy;
      }
      if(__server != null && __server > 0)
      {
         _loc2_.attributes.server = parseInt(_loc2_.attributes.server) + __server;
      }
      if(__uploaded != null && __uploaded > 0)
      {
         _loc2_.attributes.uploaded = parseInt(_loc2_.attributes.uploaded) + __uploaded;
      }
      this.forceSaveProfile();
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
      _loc2_.attributes.name = __name;
   }
   function getCribName(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"bitty-crib",true);
      return _loc2_.attributes.name.toUpperCase();
   }
   function saveLastVisit2Mart(__martid, __time)
   {
      CLogger.trace("User::saveLastVisit2Mart: " + __martid + " time=" + __time);
      var _loc2_ = this.findMart(__martid);
      var _loc3_;
      if(_loc2_ == null)
      {
         _loc3_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"marts",true);
         _loc2_ = this.addNewNode(_loc3_,"mart");
         _loc2_.attributes.id = __martid;
      }
      _loc2_.attributes.time = __time;
   }
   function saveLastTime4Item(__martid, __itemid, __time)
   {
      var _loc2_ = this.findItemInMart(__martid,__itemid);
      var _loc3_;
      if(_loc2_ == null)
      {
         _loc3_ = this.findMart(__martid);
         _loc2_ = this.addNewNode(_loc3_,"item");
         _loc2_.attributes.id = __itemid;
      }
      _loc2_.attributes.time = __time;
   }
   function findItemInMart(__martid, __itemid)
   {
      var _loc5_ = this.findMart(__martid);
      var _loc7_;
      if(_loc5_ == null)
      {
         _loc7_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"marts",true);
         _loc5_ = this.addNewNode(_loc7_,"mart");
         _loc5_.attributes.id = __martid;
         _loc5_.attributes.time = 0;
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"item",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __itemid)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function findMart(__martid)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(this.data_xml,"marts",true);
      if(_loc6_ == null)
      {
         _loc6_ = this.addNewNode(this.data_xml,"marts");
         return null;
      }
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc6_,"mart",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_[_loc2_].attributes.id == __martid)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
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
}
