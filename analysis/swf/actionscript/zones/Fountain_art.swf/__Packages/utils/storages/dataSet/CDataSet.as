class utils.storages.dataSet.CDataSet
{
   var arrAccess2Zone;
   var arrBitties;
   var arrCategories;
   var arrGameRooms;
   var arrGames;
   var arrGems;
   var arrHelps;
   var arrHenchmen;
   var arrMessages;
   var arrMilestones;
   var arrMusics;
   var arrSettings;
   var arrSoundsId;
   var arrStRotation;
   var arrStaff;
   var arrStaffByCat;
   var arrStaffId;
   var arrStores;
   var arrTrophies;
   var arrXMLAccess2Zone;
   var arrXMLBitties;
   var arrXMLCategories;
   var arrXMLGameRooms;
   var arrXMLGames;
   var arrXMLGems;
   var arrXMLHelps;
   var arrXMLHenchmen;
   var arrXMLMessages;
   var arrXMLMilestones;
   var arrXMLMusics;
   var arrXMLSounds;
   var arrXMLStRotation;
   var arrXMLStaff;
   var arrXMLStores;
   var arrXMLTrophies;
   var complite_bln;
   var xmlAccess2Zone;
   var xmlBitty;
   var xmlCategories;
   var xmlData;
   var xmlGame;
   var xmlGameRoom;
   var xmlGem;
   var xmlHelps;
   var xmlHenchmen;
   var xmlMilestones;
   var xmlMusic;
   var xmlSound;
   var xmlStRotation;
   var xmlStaff;
   var xmlStore;
   var xmlTrophy;
   function CDataSet(xml)
   {
      this.xmlData = xml;
      this.init();
   }
   function init(Void)
   {
      this.arrStaff = new Array();
      this.arrStaffId = new Array();
      this.arrStaffByCat = new Array();
      this.arrGames = new Array();
      this.arrGameRooms = new Array();
      this.arrBitties = new Array();
      this.arrHenchmen = new Array();
      this.arrTrophies = new Array();
      this.arrMessages = new Array();
      this.arrCategories = new Array();
      this.arrStores = new Array();
      this.arrAccess2Zone = new Array();
      this.arrStRotation = new Array();
      this.arrGems = new Array();
      this.arrSoundsId = new Array();
      this.arrMusics = new Array();
      this.arrHelps = new Array();
      this.arrMilestones = new Array();
      this.arrSettings = new Array();
      this.createDataSets();
   }
   function createDataSets(Void)
   {
      var _loc11_ = this.xmlData;
      this.xmlData = _loc11_;
      var _loc2_;
      this.xmlCategories = utils.xml.CXMLUtils.findChildByName(this.xmlData,"categories",true);
      this.arrXMLCategories = utils.xml.CXMLUtils.findChildrenByName(this.xmlCategories,"category",true);
      _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < this.arrXMLCategories.length)
      {
         _loc4_ = new utils.storages.dataSet.CDataSetCategories(this.arrXMLCategories[_loc2_]);
         this.arrCategories.push(_loc4_);
         this.arrStaffByCat[_loc4_.id] = new Array();
         _loc2_ = _loc2_ + 1;
      }
      this.xmlStaff = utils.xml.CXMLUtils.findChildByName(this.xmlData,"staff",true);
      this.arrXMLStaff = utils.xml.CXMLUtils.findChildrenByName(this.xmlStaff,"item",true);
      _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < this.arrXMLStaff.length)
      {
         _loc3_ = new utils.storages.dataSet.CDataSetStaff(this.arrXMLStaff[_loc2_]);
         this.arrStaff.push(_loc3_);
         this.arrStaffId[_loc3_.id] = _loc3_;
         this.arrStaffByCat[_loc3_.type].push(_loc3_);
         _loc2_ = _loc2_ + 1;
      }
      this.xmlGame = utils.xml.CXMLUtils.findChildByName(this.xmlData,"games",true);
      this.arrXMLGames = utils.xml.CXMLUtils.findChildrenByName(this.xmlGame,"game",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLGames.length)
      {
         this.arrGames.push(new utils.storages.dataSet.CDataSetGames(this.arrXMLGames[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlGameRoom = utils.xml.CXMLUtils.findChildByName(this.xmlData,"gamerooms",true);
      this.arrXMLGameRooms = utils.xml.CXMLUtils.findChildrenByName(this.xmlGameRoom,"gameroom",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLGameRooms.length)
      {
         this.arrGameRooms.push({id:this.arrXMLGameRooms[_loc2_].attributes.id,xmlData:this.arrXMLGameRooms[_loc2_]});
         _loc2_ = _loc2_ + 1;
      }
      this.xmlBitty = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitties",true);
      this.arrXMLBitties = utils.xml.CXMLUtils.findChildrenByName(this.xmlBitty,"bitty",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLBitties.length)
      {
         this.arrBitties[this.arrXMLBitties[_loc2_].attributes.id] = new utils.storages.dataSet.CDataSetBitties(this.arrXMLBitties[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.xmlHenchmen = utils.xml.CXMLUtils.findChildByName(this.xmlData,"henchmen",true);
      this.arrXMLHenchmen = utils.xml.CXMLUtils.findChildrenByName(this.xmlHenchmen,"henchman",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLHenchmen.length)
      {
         this.arrHenchmen.push(new utils.storages.dataSet.CDataSetHenchmen(this.arrXMLHenchmen[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlTrophy = utils.xml.CXMLUtils.findChildByName(this.xmlData,"trophies",true);
      this.arrXMLTrophies = utils.xml.CXMLUtils.findChildrenByName(this.xmlTrophy,"trophy",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLTrophies.length)
      {
         this.arrTrophies.push(new utils.storages.dataSet.CDataSetTrophies(this.arrXMLTrophies[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"messages",true);
      this.arrXMLMessages = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"message",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLMessages.length)
      {
         this.arrMessages.push(new utils.storages.dataSet.CDataSetMessages(this.arrXMLMessages[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      var _loc12_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"helps",true);
      this.arrXMLHelps = utils.xml.CXMLUtils.findChildrenByName(_loc12_,"help",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLHelps.length)
      {
         this.arrHelps.push(new utils.storages.dataSet.CDataSetHelps(this.arrXMLHelps[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"milestones",true);
      this.arrXMLMilestones = utils.xml.CXMLUtils.findChildrenByName(_loc10_,"milestone",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLMilestones.length)
      {
         this.arrMilestones.push(new utils.storages.dataSet.CDataSetMilestone(this.arrXMLMilestones[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlStore = utils.xml.CXMLUtils.findChildByName(this.xmlData,"stores",true);
      this.arrXMLStores = utils.xml.CXMLUtils.findChildrenByName(this.xmlStore,"store",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLStores.length)
      {
         this.arrStores.push(new utils.storages.dataSet.CDataSetStores(this.arrXMLStores[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlAccess2Zone = utils.xml.CXMLUtils.findChildByName(this.xmlData,"access-to-zone",true);
      this.arrXMLAccess2Zone = utils.xml.CXMLUtils.findChildrenByName(this.xmlAccess2Zone,"zone",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLAccess2Zone.length)
      {
         this.arrAccess2Zone.push(new utils.storages.dataSet.CDataSetAccess2Zone(this.arrXMLAccess2Zone[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlStRotation = utils.xml.CXMLUtils.findChildByName(this.xmlData,"stock_rotation",true);
      this.arrXMLStRotation = utils.xml.CXMLUtils.findChildrenByName(this.xmlStRotation,"type",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLStRotation.length)
      {
         this.arrStRotation.push(new utils.storages.dataSet.CDataSetStockRotation(this.arrXMLStRotation[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      this.xmlGem = utils.xml.CXMLUtils.findChildByName(this.xmlData,"gems",true);
      this.arrXMLGems = utils.xml.CXMLUtils.findChildrenByName(this.xmlGem,"gem",true);
      _loc2_ = 0;
      while(_loc2_ < this.arrXMLGems.length)
      {
         this.arrGems.push(new utils.storages.dataSet.CDataSetGems(this.arrXMLGems[_loc2_]));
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
         this.arrMusics.push(new utils.storages.dataSet.CDataSetMusics(this.arrXMLMusics[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
      var _loc8_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"settings",true);
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"radica_url",true);
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"credits",true);
      this.arrSettings.radica_url = _loc7_.firstChild != null ? _loc7_.firstChild.nodeValue.toString() : "";
      this.arrSettings.credits = _loc6_.firstChild != null ? _loc6_.firstChild.nodeValue.toString() : "";
      this.complite_bln = true;
   }
   function updateStaff(Void)
   {
      this.arrStaff.splice(0);
      this.arrXMLStaff.splice(0);
      this.arrXMLStaff = new Array();
      this.xmlStaff = utils.xml.CXMLUtils.findChildByName(this.xmlData,"staff",true);
      this.arrXMLStaff = utils.xml.CXMLUtils.findChildrenByName(this.xmlStaff,"item",true);
      var _loc2_ = 0;
      while(_loc2_ < this.arrXMLStaff.length)
      {
         this.arrStaff.push(new utils.storages.dataSet.CDataSetStaff(this.arrXMLStaff[_loc2_]));
         _loc2_ = _loc2_ + 1;
      }
   }
   function getCategoryData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrCategories.length)
      {
         if(this.arrCategories[_loc2_].id == id)
         {
            return this.arrCategories[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getClassData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrCategories.length)
      {
         if(this.arrCategories[_loc2_].id == id)
         {
            return this.arrCategories[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getStaffData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrStaff.length)
      {
         if(this.arrStaff[_loc2_].id == id)
         {
            return this.arrStaff[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getStaffDataByIndex(__id)
   {
      return this.arrStaffId[__id];
   }
   function getClassByStaff(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrStaff.length)
      {
         if(this.arrStaff[_loc2_].id == id)
         {
            return this.arrStaff[_loc2_].type;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getClassByStaffOnSid(sid)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrStaff.length)
      {
         if(this.arrStaff[_loc2_].sid == sid)
         {
            return this.arrStaff[_loc2_].type;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getStaffByCatArr(type)
   {
      return this.arrStaffByCat[type];
   }
   function getStaffDataByType(id, type)
   {
      var _loc3_ = this.arrStaffByCat[type];
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         if(_loc3_[_loc2_].id == id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getGameData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrGames.length)
      {
         if(this.arrGames[_loc2_].id == id)
         {
            return this.arrGames[_loc2_].xmlData;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getGameRoomData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrGameRooms.length)
      {
         if(this.arrGameRooms[_loc2_].id == id)
         {
            return this.arrGameRooms[_loc2_].xmlData;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getBittyData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrBitties.length)
      {
         if(this.arrBitties[id] != null)
         {
            return this.arrBitties[id];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getHenchmanData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrHenchmen.length)
      {
         if(this.arrHenchmen[_loc2_].id == id)
         {
            return this.arrHenchmen[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getTrophyData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrTrophies.length)
      {
         if(this.arrTrophies[_loc2_].id == id)
         {
            return this.arrTrophies[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getMessageData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrMessages.length)
      {
         if(this.arrMessages[_loc2_].id == id)
         {
            return this.arrMessages[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getStoreData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrStores.length)
      {
         if(this.arrStores[_loc2_].id == id)
         {
            return this.arrStores[_loc2_].xmlData;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getAccess2ZoneData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrAccess2Zone.length)
      {
         if(this.arrAccess2Zone[_loc2_].id == id)
         {
            return this.arrAccess2Zone[_loc2_].access_array;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getAccess2ZoneXML(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrAccess2Zone.length)
      {
         if(this.arrAccess2Zone[_loc2_].id == id)
         {
            return this.arrAccess2Zone[_loc2_].xmlData;
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getStockRotation(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrStRotation.length)
      {
         if(this.arrStRotation[_loc2_].id == id)
         {
            return this.arrStRotation[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getSettings(__id)
   {
      return this.arrSettings[__id];
   }
   function getAllStockRotation(Void)
   {
      return this.arrStRotation;
   }
   function getGemData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrGems.length)
      {
         if(this.arrGems[_loc2_].id == id)
         {
            return this.arrGems[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getSoundData(id)
   {
      if(this.arrSoundsId[id] != null)
      {
         return this.arrSoundsId[id];
      }
      return null;
   }
   function getMusicData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrMusics.length)
      {
         if(this.arrMusics[_loc2_].id == id)
         {
            return this.arrMusics[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getHelpData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrHelps.length)
      {
         if(this.arrHelps[_loc2_].id == id)
         {
            return this.arrHelps[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getRandomHelpData(Void)
   {
      return this.arrHelps[random(this.arrHelps.length)];
   }
   function getHelpsArr(Void)
   {
      return this.arrHelps;
   }
   function getMilestoneData(id)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrMilestones.length)
      {
         if(this.arrMilestones[_loc2_].id == id)
         {
            return this.arrMilestones[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function getMilestoneDataByType(id, type)
   {
      var _loc2_ = 0;
      while(_loc2_ < this.arrMilestones.length)
      {
         if(this.arrMilestones[_loc2_].id == id)
         {
            return this.arrMilestones[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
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
   function getBittiesAll(Void)
   {
      return this.arrBitties;
   }
   function getGamesAll(Void)
   {
      return this.arrGames;
   }
   function getGameRoomsAll(Void)
   {
      return this.arrGameRooms;
   }
   function getTrophyAll(Void)
   {
      return this.arrGames;
   }
   function getStockRotationAll(Void)
   {
      return this.arrStRotation;
   }
   function getHelpsnAll(Void)
   {
      return this.arrHelps;
   }
   function getMilestonesAll(Void)
   {
      return this.arrMilestones;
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
   function getXMLMilestones(Void)
   {
      return this.arrXMLMilestones;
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
      this.arrStores.push(new utils.storages.dataSet.CDataSetStores(xmlNode));
   }
   function addNewStaff(xmlNode)
   {
      this.arrXMLStaff.appendChild(xmlNode);
      this.arrStaff.push(new utils.storages.dataSet.CDataSetStaff(xmlNode));
   }
   function addNewBitty(xmlNode)
   {
      this.arrXMLStores.appendChild(xmlNode);
      this.arrStores.push(new utils.storages.dataSet.CDataSetStores(xmlNode));
   }
   function isComplited(Void)
   {
      return this.complite_bln;
   }
}
