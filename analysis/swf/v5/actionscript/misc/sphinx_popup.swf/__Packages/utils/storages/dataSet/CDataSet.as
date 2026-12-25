class utils.storages.dataSet.CDataSet
{
   var arrAccess2Zone;
   var arrBitties;
   var arrCategories;
   var arrChats;
   var arrGameRooms;
   var arrGames;
   var arrGems;
   var arrHelps;
   var arrMessages;
   var arrMessagesXML;
   var arrMilestones;
   var arrMilestonesById;
   var arrMilestonesBy_Id;
   var arrMusics;
   var arrPostCards;
   var arrPostCardsByZone;
   var arrSettings;
   var arrSoundsId;
   var arrStRotation;
   var arrStaff;
   var arrStaffByCat;
   var arrStores;
   var arrTrophies;
   var arrXMLAccess2Zone;
   var arrXMLBitties;
   var arrXMLCategories;
   var arrXMLChats;
   var arrXMLGameRooms;
   var arrXMLGames;
   var arrXMLGems;
   var arrXMLHelps;
   var arrXMLMessages;
   var arrXMLMusics;
   var arrXMLPostCards;
   var arrXMLSounds;
   var arrXMLStRotation;
   var arrXMLStaff;
   var arrXMLStores;
   var arrXMLTrophies;
   var arrZones;
   var xmlAccess2Zone;
   var xmlBitty;
   var xmlCategories;
   var xmlChat;
   var xmlData;
   var xmlGame;
   var xmlGameRoom;
   var xmlGem;
   var xmlHelps;
   var xmlMilestones;
   var xmlMusic;
   var xmlPostCards;
   var xmlSound;
   var xmlStRotation;
   var xmlStaff;
   var xmlStore;
   var xmlTrophy;
   var VERSION = "3.1.0";
   var complete_bln = false;
   function CDataSet(xml)
   {
      this.xmlData = xml;
      this.init();
   }
   function init(Void)
   {
      this.arrStaff = new Array();
      this.arrStaffByCat = new Array();
      this.arrGames = new Array();
      this.arrChats = new Array();
      this.arrGameRooms = new Array();
      this.arrBitties = new Array();
      this.arrTrophies = new Array();
      this.arrMessages = new Array();
      this.arrMessagesXML = new Array();
      this.arrCategories = new Array();
      this.arrStores = new Array();
      this.arrAccess2Zone = new Array();
      this.arrStRotation = new Array();
      this.arrGems = new Array();
      this.arrSoundsId = new Array();
      this.arrMusics = new Array();
      this.arrHelps = new Array();
      this.arrMilestones = new Array();
      this.arrMilestonesById = new Array();
      this.arrMilestonesBy_Id = new Array();
      this.arrPostCards = new Array();
      this.arrPostCardsByZone = new Array();
      this.arrSettings = new Array();
      this.arrZones = new Array();
      this.createDataSets();
   }
   function createDataSets(Void)
   {
      CLogger.trace("CDataSet::createDataSets: ");
      var _loc23_ = this.xmlData;
      this.xmlData = _loc23_;
      var _loc2_;
      var _loc12_;
      this.VERSION = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"version",this.VERSION);
      this.xmlCategories = utils.xml.CXMLUtils.findChildByName(this.xmlData,"categories",true);
      this.arrXMLCategories = utils.xml.CXMLUtils.findChildrenByName(this.xmlCategories,"category",true);
      _loc12_ = this.arrXMLCategories.length - 1;
      _loc2_ = _loc12_;
      var _loc6_;
      while(_loc2_ >= 0)
      {
         _loc6_ = new utils.storages.dataSet.CDataSetCategories(this.arrXMLCategories[_loc2_]);
         this.arrCategories[_loc6_.id] = _loc6_;
         this.arrStaffByCat[_loc6_.id] = new Array();
         _loc2_ = _loc2_ - 1;
      }
      this.xmlStaff = utils.xml.CXMLUtils.findChildByName(this.xmlData,"staff",true);
      this.arrXMLStaff = utils.xml.CXMLUtils.findChildrenByName(this.xmlStaff,"item",true);
      _loc12_ = this.arrXMLStaff.length - 1;
      _loc2_ = _loc12_;
      var _loc5_;
      while(_loc2_ >= 0)
      {
         _loc5_ = new utils.storages.dataSet.CDataSetStaff(this.arrXMLStaff[_loc2_]);
         this.arrStaff[_loc5_.id] = _loc5_;
         this.arrStaffByCat[_loc5_.type][_loc5_.id] = _loc5_;
         _loc2_ = _loc2_ - 1;
      }
      this.xmlGame = utils.xml.CXMLUtils.findChildByName(this.xmlData,"games",true);
      this.arrXMLGames = utils.xml.CXMLUtils.findChildrenByName(this.xmlGame,"game",true);
      _loc2_ = 0;
      var _loc8_;
      while(_loc2_ < this.arrXMLGames.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetGames(this.arrXMLGames[_loc2_]);
         this.arrGames[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlChat = utils.xml.CXMLUtils.findChildByName(this.xmlData,"chats",true);
      this.arrXMLChats = utils.xml.CXMLUtils.findChildrenByName(this.xmlChat,"chat",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLChats.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetChats(this.arrXMLChats[_loc2_]);
         this.arrChats[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlGameRoom = utils.xml.CXMLUtils.findChildByName(this.xmlData,"gamerooms",true);
      this.arrXMLGameRooms = utils.xml.CXMLUtils.findChildrenByName(this.xmlGameRoom,"gameroom",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLGameRooms.length)
      {
         _loc8_ = new Object({id:this.arrXMLGameRooms[_loc2_].attributes.id,xmlData:this.arrXMLGameRooms[_loc2_]});
         this.arrGameRooms[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlBitty = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitties",true);
      this.arrXMLBitties = utils.xml.CXMLUtils.findChildrenByName(this.xmlBitty,"bitty",true);
      _loc12_ = this.arrXMLBitties.length - 1;
      _loc2_ = _loc12_;
      while(_loc2_ >= 0)
      {
         this.arrBitties[this.arrXMLBitties[_loc2_].attributes.id] = new utils.storages.dataSet.CDataSetBitties(this.arrXMLBitties[_loc2_]);
         _loc2_ = _loc2_ - 1;
      }
      this.xmlTrophy = utils.xml.CXMLUtils.findChildByName(this.xmlData,"trophies",true);
      this.arrXMLTrophies = utils.xml.CXMLUtils.findChildrenByName(this.xmlTrophy,"trophy",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLTrophies.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetTrophies(this.arrXMLTrophies[_loc2_]);
         this.arrTrophies[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      var _loc21_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"messages",true);
      this.arrXMLMessages = utils.xml.CXMLUtils.findChildrenByName(_loc21_,"message",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLMessages.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetMessages(this.arrXMLMessages[_loc2_]);
         this.arrMessages[_loc8_.id] = _loc8_;
         this.arrMessagesXML[_loc8_.id] = this.arrXMLMessages[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      var _loc24_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"helps",true);
      this.arrXMLHelps = utils.xml.CXMLUtils.findChildrenByName(_loc24_,"help",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLHelps.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetHelps(this.arrXMLHelps[_loc2_]);
         this.arrHelps[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      var _loc22_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"milestones",true);
      var _loc11_ = utils.xml.CXMLUtils.findChildrenByName(_loc22_,"slide",true);
      _loc12_ = _loc11_.length;
      _loc2_ = 0;
      var _loc4_;
      var _loc7_;
      var _loc3_;
      var _loc9_;
      while(_loc2_ < _loc12_)
      {
         _loc4_ = _loc11_[_loc2_];
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_,"id","");
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_,"ord","").split("_")[0];
         if(this.arrMilestones[_loc3_] == null)
         {
            this.arrMilestones[_loc3_] = new utils.storages.dataSet.CDataSetMilestone(_loc4_.toString(),_loc3_);
         }
         else
         {
            this.arrMilestones[_loc3_].parseXML(_loc4_.toString());
         }
         _loc9_ = this.arrMilestones[_loc3_].getSlideArray();
         _loc8_ = _loc9_[_loc9_.length - 1];
         this.arrMilestonesById[_loc7_] = _loc8_;
         if(utils.storages.CStaticStorage.getData("IS_EDITOR") == 1)
         {
            this.arrMilestonesBy_Id[_loc7_] = new utils.storages.dataSet.CDataSetMilestone(_loc4_.toString(),_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.xmlStore = utils.xml.CXMLUtils.findChildByName(this.xmlData,"stores",true);
      this.arrXMLStores = utils.xml.CXMLUtils.findChildrenByName(this.xmlStore,"store",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLStores.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetStores(this.arrXMLStores[_loc2_]);
         this.arrStores[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlAccess2Zone = utils.xml.CXMLUtils.findChildByName(this.xmlData,"access-to-zone",true);
      this.arrXMLAccess2Zone = utils.xml.CXMLUtils.findChildrenByName(this.xmlAccess2Zone,"zone",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLAccess2Zone.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetAccess2Zone(this.arrXMLAccess2Zone[_loc2_]);
         this.arrAccess2Zone[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlStRotation = utils.xml.CXMLUtils.findChildByName(this.xmlData,"stock_rotation",true);
      this.arrXMLStRotation = utils.xml.CXMLUtils.findChildrenByName(this.xmlStRotation,"type",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLStRotation.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetStockRotation(this.arrXMLStRotation[_loc2_]);
         this.arrStRotation[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlGem = utils.xml.CXMLUtils.findChildByName(this.xmlData,"gems",true);
      this.arrXMLGems = utils.xml.CXMLUtils.findChildrenByName(this.xmlGem,"gem",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLGems.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetGems(this.arrXMLGems[_loc2_]);
         this.arrGems[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlSound = utils.xml.CXMLUtils.findChildByName(this.xmlData,"sounds",true);
      this.arrXMLSounds = utils.xml.CXMLUtils.findChildrenByName(this.xmlSound,"sound",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLSounds.length)
      {
         this.arrSoundsId[this.arrXMLSounds[_loc2_].attributes.id] = new utils.storages.dataSet.CDataSetSounds(this.arrXMLSounds[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.xmlMusic = utils.xml.CXMLUtils.findChildByName(this.xmlData,"musics",true);
      this.arrXMLMusics = utils.xml.CXMLUtils.findChildrenByName(this.xmlMusic,"music",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLMusics.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetMusics(this.arrXMLMusics[_loc2_]);
         this.arrMusics[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      this.xmlPostCards = utils.xml.CXMLUtils.findChildByName(this.xmlData,"postcards",true);
      this.arrXMLPostCards = utils.xml.CXMLUtils.findChildrenByName(this.xmlPostCards,"postcard",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLPostCards.length)
      {
         _loc8_ = new utils.storages.dataSet.CDataSetPostcards(this.arrXMLPostCards[_loc2_]);
         this.arrPostCards[_loc8_.id] = _loc8_;
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"settings",true);
      var _loc18_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"radica_url",true);
      this.arrSettings.radica_url = _loc18_.firstChild != null ? _loc18_.firstChild.nodeValue.toString() : "";
      var _loc14_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"credits",true);
      this.arrSettings.credits = _loc14_.firstChild != null ? _loc14_.firstChild.nodeValue.toString() : "";
      _loc14_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"credits",true);
      this.arrSettings.credits = _loc14_.firstChild != null ? _loc14_.firstChild.nodeValue.toString() : "";
      var _loc19_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"dirt_timeout",true);
      this.arrSettings.dirt_timeout = _loc19_.firstChild != null ? parseInt(_loc19_.firstChild.nodeValue.toString()) : 999999;
      var _loc15_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"clean_timeout",true);
      this.arrSettings.clean_timeout = _loc15_.firstChild != null ? parseInt(_loc15_.firstChild.nodeValue.toString()) : 999999;
      var _loc20_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"sphinx_timeout",true);
      this.arrSettings.sphinx_timeout = _loc20_.firstChild != null ? parseInt(_loc20_.firstChild.nodeValue.toString()) : 999999;
      var _loc16_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"fteller_timeout",true);
      this.arrSettings.fteller_timeout = _loc16_.firstChild != null ? parseInt(_loc16_.firstChild.nodeValue.toString()) : 999999;
      var _loc13_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"chatunlock_timeout",true);
      this.arrSettings.chatunlock_timeout = _loc13_.firstChild != null ? parseInt(_loc13_.firstChild.nodeValue.toString()) : 999999;
      var _loc17_ = utils.xml.CXMLUtils.findChildByName(_loc10_,"debug",true);
      this.arrSettings.debug = !(_loc17_.firstChild == null || parseInt(_loc17_.firstChild.toString()) == 0) ? true : false;
      this.complete_bln = true;
   }
   function updateStaff(Void)
   {
      this.arrStaff = new Array();
      this.arrXMLStaff = new Array();
      for(var _loc3_ in this.arrStaffByCat)
      {
         this.arrStaffByCat[_loc3_] = new Array();
      }
      this.xmlStaff = utils.xml.CXMLUtils.findChildByName(this.xmlData,"staff",true);
      this.arrXMLStaff = utils.xml.CXMLUtils.findChildrenByName(this.xmlStaff,"item",true);
      var _loc4_ = this.arrXMLStaff.length - 1;
      _loc3_ = _loc4_;
      var _loc2_;
      while(_loc3_ >= 0)
      {
         _loc2_ = new utils.storages.dataSet.CDataSetStaff(this.arrXMLStaff[_loc3_]);
         this.arrStaff[_loc2_.id] = _loc2_;
         this.arrStaffByCat[_loc2_.type][_loc2_.id] = _loc2_;
         _loc3_ = _loc3_ - 1;
      }
   }
   function getCategoryData(__id)
   {
      return this.arrCategories[__id];
   }
   function getStaffData(__id)
   {
      return this.arrStaff[__id];
   }
   function getStaffDataByType(__id, __type)
   {
      return this.arrStaffByCat[__type][__id];
   }
   function getGameData(__id)
   {
      return this.arrGames[__id].xmlData;
   }
   function getGameDataObj(__id)
   {
      return this.arrGames[__id];
   }
   function getChatData(__id)
   {
      return this.arrChats[__id].xmlData;
   }
   function getChatDataObj(__id)
   {
      return this.arrChats[__id];
   }
   function getGameRoomData(__id)
   {
      return this.arrGameRooms[__id].xmlData;
   }
   function getBittyData(__id)
   {
      return this.arrBitties[__id];
   }
   function getBittyNormalByName(__name)
   {
      for(var _loc3_ in this.arrBitties)
      {
         if(this.arrBitties[_loc3_].name == __name && this.arrBitties[_loc3_].rarity == "0")
         {
            return this.arrBitties[_loc3_];
         }
      }
   }
   function getTrophyData(__id)
   {
      return this.arrTrophies[__id];
   }
   function getMessageData(__id)
   {
      return this.arrMessages[__id];
   }
   function getMessageDataXML(__id)
   {
      return this.arrMessagesXML[__id];
   }
   function getStoreData(__id)
   {
      return this.arrStores[__id].xmlData;
   }
   function getAccess2ZoneData(__id)
   {
      return this.arrAccess2Zone[__id].access_array;
   }
   function getAccess2ZoneXML(__id)
   {
      return this.arrAccess2Zone[__id].xmlData;
   }
   function getStockRotation(__id)
   {
      return this.arrStRotation[__id];
   }
   function getSettings(__id)
   {
      return this.arrSettings[__id];
   }
   function getGemData(__id)
   {
      return this.arrGems[__id];
   }
   function getSoundData(__id)
   {
      return this.arrSoundsId[__id];
   }
   function getMusicData(__id)
   {
      return this.arrMusics[__id];
   }
   function getHelpData(__id)
   {
      return this.arrHelps[__id];
   }
   function getRandomHelpData(Void)
   {
      var _loc3_ = random(this.arrHelps.length);
      var _loc2_ = 0;
      for(var _loc4_ in this.arrHelps)
      {
         if(_loc3_ == _loc2_)
         {
            return this.arrHelps[_loc4_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMilestoneData(__id)
   {
      return this.arrMilestones[__id];
   }
   function getMilestoneDataById(__id)
   {
      return this.arrMilestonesById[__id];
   }
   function getMilestoneDataBy_Id(__id)
   {
      return this.arrMilestonesBy_Id[__id];
   }
   function getPostCardData(__id)
   {
      return this.arrPostCards[__id];
   }
   function getPostCardDataByZone(__id, __zone)
   {
      return this.arrPostCardsByZone[__zone][__id];
   }
   function getCategoriesAll(Void)
   {
      return this.arrCategories;
   }
   function getClassAll(Void)
   {
      return this.arrCategories;
   }
   function getItemsAll(Void)
   {
      return this.arrStaff;
   }
   function getStaffByCatAll(__type)
   {
      return this.arrStaffByCat[__type];
   }
   function getBittiesAll(Void)
   {
      return this.arrBitties;
   }
   function getGamesAll(Void)
   {
      return this.arrGames;
   }
   function getChatsAll(Void)
   {
      return this.arrChats;
   }
   function getGameRoomsAll(Void)
   {
      return this.arrGameRooms;
   }
   function getTrophyAll(Void)
   {
      return this.arrTrophies;
   }
   function getStoreAll(Void)
   {
      return this.arrStores;
   }
   function getMessageAll(Void)
   {
      return this.arrMessages;
   }
   function getStockRotationAll(Void)
   {
      return this.arrStRotation;
   }
   function getHelpsAll(Void)
   {
      return this.arrHelps;
   }
   function getMilestonesAll(Void)
   {
      return this.arrMilestones;
   }
   function getPostCardAll(Void)
   {
      return this.arrPostCards;
   }
   function getPostCardDataByZoneAll(__zone)
   {
      var _loc3_ = new Array();
      var _loc2_;
      for(var _loc5_ in this.arrPostCards)
      {
         _loc2_ = this.arrPostCards[_loc5_];
         if(_loc2_.zone == __zone)
         {
            _loc3_.push(_loc2_);
         }
      }
      return _loc3_;
   }
   function getXMLCategories(Void)
   {
      return this.arrXMLCategories;
   }
   function getXMLClass(Void)
   {
      return this.arrXMLCategories;
   }
   function getXMLStaff(Void)
   {
      return this.arrXMLStaff;
   }
   function getXMLStore(Void)
   {
      return this.arrXMLStores;
   }
   function getXMLBitties(Void)
   {
      return this.arrXMLBitties;
   }
   function getXMLGames(Void)
   {
      return this.arrXMLGames;
   }
   function getXMLChats(Void)
   {
      return this.arrXMLChats;
   }
   function getXMLGameRooms(Void)
   {
      return this.arrXMLGameRooms;
   }
   function getXMLTrophies(Void)
   {
      return this.arrXMLTrophies;
   }
   function getXMLStockRotation(Void)
   {
      return this.arrXMLStRotation;
   }
   function getXMLHelps(Void)
   {
      return this.arrXMLHelps;
   }
   function getCategoriesXMLNode(Void)
   {
      return this.xmlCategories;
   }
   function getClassXMLNode(Void)
   {
      return this.xmlCategories;
   }
   function getStaffXMLNode(Void)
   {
      return this.xmlStaff;
   }
   function getStoreXMLNode(Void)
   {
      return this.xmlStore;
   }
   function getBittyXMLNode(Void)
   {
      return this.xmlBitty;
   }
   function getGameXMLNode(Void)
   {
      return this.xmlGame;
   }
   function getChatXMLNode(Void)
   {
      return this.xmlChat;
   }
   function getGameRoomXMLNode(Void)
   {
      return this.xmlGameRoom;
   }
   function getTrophyXMLNode(Void)
   {
      return this.xmlTrophy;
   }
   function getStockRotationXMLNode(Void)
   {
      return this.xmlStRotation;
   }
   function getHelpsXMLNode(Void)
   {
      return this.xmlHelps;
   }
   function getMilestonesXMLNode(Void)
   {
      return this.xmlMilestones;
   }
   function getPostCardXMLNode(Void)
   {
      return this.xmlPostCards;
   }
   function getMainXML(Void)
   {
      return this.xmlData;
   }
   function getMainNodeByName(__name)
   {
      var _loc3_ = this.xmlData.childNodes;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(_loc3_[_loc2_].nodeName == __name)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function addNewStore(xmlNode)
   {
      this.arrXMLStores.appendChild(xmlNode);
      var _loc2_ = new utils.storages.dataSet.CDataSetStores(xmlNode);
      this.arrStores[_loc2_.id] = _loc2_;
   }
   function addNewStaff(xmlNode)
   {
      this.arrXMLStaff.appendChild(xmlNode);
      var _loc2_ = new utils.storages.dataSet.CDataSetStaff(xmlNode);
      this.arrStaff[_loc2_.id] = _loc2_;
   }
   function setComplete(__flag)
   {
      this.complete_bln = __flag;
   }
   function isCompleted(Void)
   {
      return this.complete_bln;
   }
   function localizateDataSet(__xml)
   {
      var _loc2_;
      var _loc14_;
      var _loc18_ = utils.xml.CXMLUtils.findChildByName(__xml,"categories",true);
      var _loc12_ = utils.xml.CXMLUtils.findChildrenByName(_loc18_,"category",true);
      _loc14_ = _loc12_.length - 1;
      _loc2_ = _loc14_;
      var _loc5_;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc5_ = _loc12_[_loc2_].attributes.id;
         _loc3_ = _loc12_[_loc2_].attributes.name;
         if(_loc3_ != null && _loc3_ != "")
         {
            this.getCategoryData(_loc5_).updateXML(_loc3_.toUpperCase());
         }
         _loc2_ = _loc2_ - 1;
      }
      var _loc16_ = utils.xml.CXMLUtils.findChildByName(__xml,"staff",true);
      var _loc13_ = utils.xml.CXMLUtils.findChildrenByName(_loc16_,"item",true);
      _loc14_ = _loc13_.length - 1;
      _loc2_ = _loc14_;
      while(_loc2_ >= 0)
      {
         _loc5_ = _loc13_[_loc2_].attributes.id;
         _loc3_ = _loc13_[_loc2_].attributes.name;
         if(_loc3_ != null && _loc3_ != "")
         {
            this.getStaffData(_loc5_).updateXML(_loc3_.toUpperCase());
         }
         _loc2_ = _loc2_ - 1;
      }
      var _loc17_ = utils.xml.CXMLUtils.findChildByName(__xml,"messages",true);
      var _loc10_ = utils.xml.CXMLUtils.findChildrenByName(_loc17_,"message",true);
      _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc10_.length)
      {
         _loc5_ = _loc10_[_loc2_].attributes.id;
         _loc4_ = _loc10_[_loc2_].attributes.txt;
         if(_loc4_ != null && _loc4_ != "")
         {
            this.getMessageData(_loc5_).updateXML(_loc4_.toUpperCase());
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc22_ = utils.xml.CXMLUtils.findChildByName(__xml,"games",true);
      var _loc8_ = utils.xml.CXMLUtils.findChildrenByName(_loc22_,"game",true);
      _loc2_ = 0;
      var _loc11_;
      while(_loc2_ < _loc8_.length)
      {
         _loc5_ = _loc8_[_loc2_].attributes.id;
         _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc8_[_loc2_],"txt",true);
         _loc4_ = _loc11_.firstChild.nodeValue.toString();
         if(_loc4_ != null && _loc4_ != "")
         {
            this.getGameDataObj(_loc5_).updateXML(_loc4_.toUpperCase());
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc19_ = utils.xml.CXMLUtils.findChildByName(__xml,"bitties",true);
      var _loc6_ = utils.xml.CXMLUtils.findChildrenByName(_loc19_,"bitty",true);
      _loc14_ = _loc6_.length - 1;
      _loc2_ = _loc14_;
      while(_loc2_ >= 0)
      {
         _loc5_ = _loc6_[_loc2_].attributes.id;
         _loc3_ = _loc6_[_loc2_].attributes.name;
         _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc6_[_loc2_],"txt",true);
         _loc4_ = _loc11_.firstChild.nodeValue.toString();
         this.getBittyData(_loc5_).updateXML(_loc3_.toUpperCase(),_loc4_.toUpperCase());
         _loc2_ = _loc2_ - 1;
      }
      var _loc21_ = utils.xml.CXMLUtils.findChildByName(__xml,"helps",true);
      var _loc9_ = utils.xml.CXMLUtils.findChildrenByName(_loc21_,"help",true);
      _loc2_ = 0;
      while(_loc2_ < _loc9_.length)
      {
         _loc5_ = _loc9_[_loc2_].attributes.id;
         _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc9_[_loc2_],"txt",true);
         _loc4_ = _loc11_.firstChild.nodeValue.toString();
         if(_loc4_ != null && _loc4_ != "")
         {
            this.getHelpData(_loc5_).updateXML(_loc4_.toUpperCase());
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc20_ = utils.xml.CXMLUtils.findChildByName(__xml,"milestones",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildrenByName(_loc20_,"slide",true);
      _loc14_ = _loc7_.length;
      _loc2_ = 0;
      if(_loc2_ < _loc14_)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc7_[_loc2_],"id","");
         _loc11_ = utils.xml.CXMLUtils.findChildByName(_loc7_[_loc2_],"txt",true);
         _loc4_ = _loc11_.firstChild.nodeValue.toString().toUpperCase();
         _loc3_ = _loc7_[_loc2_].attributes.name;
         if(_loc4_ != null && _loc4_ != "")
         {
            this.arrMilestonesById[_loc5_].mes = _loc4_;
         }
         if(_loc3_ != null && _loc3_ != "")
         {
            this.arrMilestonesById[_loc5_].name = _loc3_;
         }
         this.setComplete(true);
         return undefined;
      }
   }
   function setZonesData(xData)
   {
      if(xData == null)
      {
         return undefined;
      }
      var _loc5_ = xData.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = xData.childNodes[_loc2_];
         if(_loc3_.nodeName.toLowerCase() == "zone")
         {
            _loc4_ = new utils.storages.dataSet.CZoneData(_loc3_);
            this.arrZones[_loc4_.id] = _loc4_;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getZoneData(sId)
   {
      return this.arrZones[sId];
   }
}
