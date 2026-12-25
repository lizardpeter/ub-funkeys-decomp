class data.CDataMng
{
   var _aCategories;
   var _aChatRooms;
   var _aCribRooms;
   var _aFamiliars;
   var _aFileRequests;
   var _aFiles;
   var _aFrames;
   var _aFunkeys;
   var _aGameRooms;
   var _aGames;
   var _aGems;
   var _aHelps;
   var _aItems;
   var _aItemsByCat;
   var _aJammers;
   var _aLoots;
   var _aMarts;
   var _aMessages;
   var _aMilestones;
   var _aMoods;
   var _aMusics;
   var _aParams;
   var _aPostCards;
   var _aSSRooms;
   var _aScreens;
   var _aSmartPopups;
   var _aSounds;
   var _aTrophies;
   var _aTrunk;
   var _aZones;
   var _mcComm;
   var _mcHolder;
   var _mcRoot;
   var _nFunkeysNumber;
   var _nGameRoomsNumber;
   var _nGamesNumber;
   var _nItemsNumber;
   var _nMartsNumber;
   var _nSSRoomsNumber;
   var _nZonesNumber;
   var VERSION = "4.0.01";
   function CDataMng(holder)
   {
      this._mcHolder = holder;
      this._mcRoot = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this._mcComm = this._mcRoot.Comm;
      this.init();
   }
   function init(Void)
   {
      this._aFileRequests = new Array();
      this._aFiles = new Array();
      this._aCategories = new Array();
      this._aItems = new Array();
      this._aItemsByCat = new Array();
      this._aGames = new Array();
      this._aChatRooms = new Array();
      this._aGameRooms = new Array();
      this._aSSRooms = new Array();
      this._aFunkeys = new Array();
      this._aTrophies = new Array();
      this._aMessages = new Array();
      this._aMarts = new Array();
      this._aParams = new Array();
      this._aGems = new Array();
      this._aSounds = new Array();
      this._aMusics = new Array();
      this._aHelps = new Array();
      this._aMilestones = new Array();
      this._aPostCards = new Array();
      this._aZones = new Array();
      this._aSmartPopups = new Array();
      this._aScreens = new Array();
      this._aFamiliars = new Array();
      this._aJammers = new Array();
      this._aMoods = new Array();
      this._aCribRooms = new Array();
      this._aLoots = new Array();
      this._aTrunk = new Array();
      this._nFunkeysNumber = 0;
      this._nZonesNumber = 0;
      this._nItemsNumber = 0;
      this._nGamesNumber = 0;
      this._nGameRoomsNumber = 0;
      this._nSSRoomsNumber = 0;
      this._nMartsNumber = 0;
      this.generateFrames();
      this._mcComm.loadData("system","index");
   }
   function onLoadData(xNode, sURL, sName)
   {
      var _loc7_ = xNode.nodeName.toLowerCase();
      CLogger.trace("CDataMng::onLoadData:" + sURL + " | " + sName + " | " + _loc7_);
      switch(_loc7_)
      {
         case "game-data":
            this.parseGameData(xNode,sURL,sName);
            break;
         case "files":
            this.parseFilesData(xNode);
            break;
         case "zones":
            this.parseZonesData(xNode);
            break;
         case "zone":
            this.parseZoneData(xNode);
            break;
         case "users":
            this.parseUsersData(xNode);
            break;
         case "options":
            this.parseGameOptions(xNode);
            break;
         case "settings":
            this.parseGameSettings(xNode);
            break;
         case "promocodes":
            utils.storages.CStaticStorage.setData("PROMOCODES_DATA",new utils.storages.promoCodes.CPromoCodes(xNode));
            this._mcRoot.screenMng_mc.getScreenByName("mainMenu_mc").container.container.setPromoCode(xNode);
            break;
         case "voc":
            this._mcRoot.Format.initVoc(xNode);
            break;
         case "bitty-crib":
            utils.storages.CStaticStorage.setData("GAME_CRIB_XML",xNode);
            this._mcRoot.screenMng_mc.getScreenByName("crib_mc").container.setData();
            break;
         case "profile":
            if(xNode.attributes.name == null || xNode.attributes.name != "")
            {
               this.setDefaultProfile();
            }
            else
            {
               utils.storages.CStaticStorage.setData("GAME_PROFILE_XML",xNode);
            }
            break;
         case "sphinx":
            this._mcRoot.popupMng_mc.sphinxPopup_mc.container_mc.screen_mc.setData(xNode);
            break;
         case "fteller":
            this._mcRoot.popupMng_mc.ftellerPopup_mc.container_mc.setData(xNode);
            break;
         case "chat":
            this._mcRoot.toolBar_mc.chatMng_mc.init(xNode);
            break;
         case "quests":
            this._mcRoot.QuestMng.setData(xNode);
            break;
         case "categories":
            this.parseCategoriesData(xNode);
            break;
         case "items":
            this.parseItemsData(xNode);
            break;
         case "funkeys":
            this.parseFunkeysData(xNode);
            this._mcRoot.checkNewBitty();
            break;
         case "trophies":
            this.parseTrophiesData(xNode);
            break;
         case "gamerooms":
            this.parseGameRoomsData(xNode);
            break;
         case "ss_rooms":
            this.parseSSRoomsData(xNode);
            break;
         case "chats":
            this.parseChatRoomsData(xNode);
            break;
         case "games":
            this.parseGamesData(xNode);
            break;
         case "gems":
            this.parseGemsData(xNode);
            break;
         case "marts":
            this.parseMartsData(xNode);
            break;
         case "musics":
            this.parseMusicsData(xNode);
            break;
         case "sounds":
            this.parseSoundsData(xNode);
            break;
         case "messages":
            this.parseMessagesData(xNode);
            break;
         case "helps":
            this.parseHelpsData(xNode);
            break;
         case "milestones":
            this.parseMilestonesData(xNode);
            break;
         case "postcards":
            this.parsePostCardsData(xNode);
            break;
         case "smart_popups":
            this.parsePopupsData(xNode);
            break;
         case "screens":
            this.parseScreensData(xNode);
            break;
         case "params":
            this.parseParamsData(xNode);
            break;
         case "familiars":
            this.parseFamiliars(xNode);
            break;
         case "cleanings":
            this.parseItemsData(xNode);
            break;
         case "cribrooms":
            this.parseCribRooms(xNode);
            break;
         case "jammers":
            this.parseJammers(xNode);
            break;
         case "moods":
            this.parseMoods(xNode);
            break;
         case "loots":
            this.parseLoots(xNode);
      }
      var _loc6_;
      var _loc2_;
      if(sURL != null && sName != null)
      {
         _loc6_ = this._aFileRequests.length;
         _loc2_ = 0;
         while(_loc2_ < _loc6_)
         {
            if(this._aFileRequests[_loc2_].url == sURL && this._aFileRequests[_loc2_].name == sName)
            {
               if(this._aFileRequests[_loc2_].oParams != null)
               {
                  this._aFileRequests[_loc2_].oParams.owner[this._aFileRequests[_loc2_].oParams.func](this._aFileRequests[_loc2_].oParams.params);
               }
               this._aFileRequests.splice(_loc2_,1);
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
   }
   function parseGameData(xNode, sURL, sName)
   {
      var _loc3_ = xNode.childNodes.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.onLoadData(xNode.childNodes[_loc2_],sURL,sName);
         _loc2_ = _loc2_ + 1;
      }
   }
   function loadFile(sID, oParams)
   {
      var _loc2_ = this.getFileByID(sID);
      if(_loc2_ != null)
      {
         this._aFileRequests.push({url:"system",name:_loc2_._sID,oParams:oParams});
         this._mcComm.loadData("system",_loc2_._sID);
      }
   }
   function parseFilesData(xData)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(xData,"file",true);
      var _loc5_ = _loc4_.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = new data.CFile(_loc4_[_loc3_]);
         if(_loc2_ != null)
         {
            this._aFiles[_loc2_._sID] = _loc2_;
         }
         _loc3_ = _loc3_ + 1;
      }
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         this.loadStartFiles(_loc4_);
      }
   }
   function getFileByID(sID)
   {
      return this._aFiles[sID];
   }
   function loadStartFiles(aFiles)
   {
      var _loc7_ = aFiles.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc7_)
      {
         if(aFiles[_loc2_].attributes.l != null && aFiles[_loc2_].attributes.l == "1")
         {
            this.loadFile(aFiles[_loc2_].attributes.id,{owner:this,func:"onLoadStartData",params:null});
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onLoadStartData(Void)
   {
      if(this._aFileRequests.length <= 1)
      {
         this._mcRoot.onLoadGameData();
      }
   }
   function parseCategoriesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"category",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = _loc6_ - 1;
      var _loc4_;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getCategoryData(_loc4_);
         if(_loc3_ == null)
         {
            _loc3_ = new data.CItemsCategory(_loc5_[_loc2_]);
            this._aCategories[_loc4_] = _loc3_;
            this._aItemsByCat[_loc4_] = new Array();
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function getCategoryData(__id)
   {
      return this._aCategories[__id];
   }
   function getCategoriesAll(Void)
   {
      return this._aCategories;
   }
   function parseItemsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"item",true);
      var _loc6_ = _loc5_.length;
      var _loc4_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc4_].attributes.id;
         _loc2_ = this.getItemData(_loc3_);
         if(_loc2_ == null)
         {
            _loc2_ = new data.CItem(_loc5_[_loc4_],this);
            this._aItems[_loc3_] = _loc2_;
            this._aItemsByCat[_loc2_.type][_loc3_] = _loc2_;
            if(_loc2_.trunk)
            {
               this._aTrunk[_loc3_] = this._aItems[_loc3_];
            }
            this._nItemsNumber = this._nItemsNumber + 1;
         }
         else
         {
            _loc2_.setData(_loc5_[_loc4_]);
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function getItemData(__id)
   {
      return this._aItems[__id];
   }
   function deleteItem(sID)
   {
      var _loc2_ = this.getItemData(sID);
      if(_loc2_ != null)
      {
         if(this._aItemsByCat[_loc2_.type][sID] != null)
         {
            this._aItemsByCat[_loc2_.type][sID] = null;
         }
         this._aItems[sID] = null;
      }
   }
   function getItemsAll(Void)
   {
      return this._aItems;
   }
   function getItemsByCat(__type)
   {
      return this._aItemsByCat[__type];
   }
   function parseGamesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"game",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getGameData(_loc3_);
         if(_loc4_ == null)
         {
            this._aGames[_loc3_] = new data.CGame(_loc5_[_loc2_]);
            this._nGamesNumber = this._nGamesNumber + 1;
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getGameData(__id)
   {
      return this._aGames[__id];
   }
   function getGamesAll(Void)
   {
      return this._aGames;
   }
   function parseChatRoomsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"chat",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getChatRoomData(_loc4_);
         if(_loc3_ == null)
         {
            this._aChatRooms[_loc4_] = new data.CChatRoom(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getChatRoomData(__id)
   {
      return this._aChatRooms[__id];
   }
   function getChatRoomsAll(Void)
   {
      return this._aChatRooms;
   }
   function parseGameRoomsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"gameroom",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getGameRoomData(_loc4_);
         if(_loc3_ == null)
         {
            this._aGameRooms[_loc4_] = new data.CGameRoom(_loc5_[_loc2_]);
            this._nGameRoomsNumber = this._nGameRoomsNumber + 1;
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getGameRoomData(__id)
   {
      return this._aGameRooms[__id];
   }
   function getGameRoomsAll(Void)
   {
      return this._aGameRooms;
   }
   function parseSSRoomsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"ss_room",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getSSRoomData(_loc4_);
         if(_loc3_ == null)
         {
            this._aSSRooms[_loc4_] = new data.CSSRoomData(_loc5_[_loc2_]);
            this._nSSRoomsNumber = this._nSSRoomsNumber + 1;
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getSSRoomData(__id)
   {
      return this._aSSRooms[__id];
   }
   function getSSRoomsAll(Void)
   {
      return this._aSSRooms;
   }
   function getSSRoomsCnt(Void)
   {
      return this._nSSRoomsNumber;
   }
   function parseFunkeysData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"funkey",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getFunkeyData(_loc3_);
         if(_loc4_ == null)
         {
            this._aFunkeys[_loc3_] = new data.CFunkey(_loc5_[_loc2_]);
            this._nFunkeysNumber = this._nFunkeysNumber + 1;
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getFunkeyData(__id)
   {
      return this._aFunkeys[__id];
   }
   function getNormalFunkeyByName(__name)
   {
      for(var _loc3_ in this._aFunkeys)
      {
         if(this._aFunkeys[_loc3_].name == __name && this._aFunkeys[_loc3_].rarity == "0")
         {
            return this._aFunkeys[_loc3_];
         }
      }
   }
   function getFunkeysAll(Void)
   {
      return this._aFunkeys;
   }
   function parseTrophiesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"trophy",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getTrophyData(_loc4_);
         if(_loc3_ == null)
         {
            this._aTrophies[_loc4_] = new data.CTrophy(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getTrophyData(__id)
   {
      return this._aTrophies[__id];
   }
   function getTrophiesAll(Void)
   {
      return this._aTrophies;
   }
   function parseMessagesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"message",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getMessageData(_loc3_);
         if(_loc4_ == null)
         {
            this._aMessages[_loc3_] = new data.CMessage(_loc5_[_loc2_]);
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMessageData(__id)
   {
      return this._aMessages[__id];
   }
   function getMessagesAll(Void)
   {
      return this._aMessages;
   }
   function parseMartsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"mart",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getMartData(_loc4_);
         if(_loc3_ == null)
         {
            this._aMarts[_loc4_] = new data.CMart(_loc5_[_loc2_]);
            this._nMartsNumber = this._nMartsNumber + 1;
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMartData(__id)
   {
      return this._aMarts[__id];
   }
   function getMartsAll(Void)
   {
      return this._aMarts;
   }
   function parseGemsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"gem",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getGemData(_loc3_);
         if(_loc4_ == null)
         {
            this._aGems[_loc3_] = new data.CGem(_loc5_[_loc2_]);
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getGemData(__id)
   {
      return this._aGems[__id];
   }
   function parseSoundsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"sound",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getSoundData(_loc4_);
         if(_loc3_ == null)
         {
            this._aSounds[_loc4_] = new data.CFXSound(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getSoundData(__id)
   {
      return this._aSounds[__id];
   }
   function parseMusicsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"music",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getMusicData(_loc4_);
         if(_loc3_ == null)
         {
            this._aMusics[_loc4_] = new data.CMusic(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMusicData(__id)
   {
      return this._aMusics[__id];
   }
   function parseHelpsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"help",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getHelpData(_loc3_);
         if(_loc4_ == null)
         {
            this._aHelps[_loc3_] = new data.CHelp(_loc5_[_loc2_]);
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getHelpData(__id)
   {
      return this._aHelps[__id];
   }
   function getHelpsAll(Void)
   {
      return this._aHelps;
   }
   function getRandomHelpData(Void)
   {
      var _loc3_ = random(this._aHelps.length);
      var _loc2_ = 0;
      for(var _loc4_ in this._aHelps)
      {
         if(_loc3_ == _loc2_)
         {
            return this._aHelps[_loc4_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function parseMilestonesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"slide",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc2_],"ord","").split("_")[0];
         _loc4_ = this.getMilestoneData(_loc3_);
         if(_loc4_ == null)
         {
            this._aMilestones[_loc3_] = new data.CMilestone(_loc5_[_loc2_],_loc3_);
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMilestoneData(__id)
   {
      return this._aMilestones[__id];
   }
   function getMilestonesAll(Void)
   {
      return this._aMilestones;
   }
   function parsePostCardsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"postcard",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getPostCardData(_loc3_);
         if(_loc4_ == null)
         {
            this._aPostCards[_loc3_] = new data.CPostcard(_loc5_[_loc2_]);
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getPostCardData(__id)
   {
      return this._aPostCards[__id];
   }
   function getPostCardsAll(Void)
   {
      return this._aPostCards;
   }
   function getPostCardsByZone(__zone)
   {
      var _loc2_ = new Array();
      for(var _loc4_ in this._aPostCards)
      {
         if(this._aPostCards[_loc4_].zone == __zone)
         {
            _loc2_.push(this._aPostCards[_loc4_]);
         }
      }
      return _loc2_;
   }
   function parseZonesData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"zone",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getZoneData(_loc4_);
         if(_loc3_ == null)
         {
            this._aZones[_loc4_] = new data.CZone(_loc5_[_loc2_]);
            this._nZonesNumber = this._nZonesNumber + 1;
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getZoneData(sId)
   {
      return this._aZones[sId];
   }
   function getZonesAll(Void)
   {
      return this._aZones;
   }
   function parsePopupsData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"popup",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getSmartPopupByID(_loc4_);
         if(_loc3_ == null)
         {
            this._aSmartPopups[_loc4_] = new data.CSmartPopup(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getSmartPopupByID(sID)
   {
      return this._aSmartPopups[sID];
   }
   function parseScreensData(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"screen",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc4_ = _loc5_[_loc2_].attributes.id;
         _loc3_ = this.getScreenByID(_loc4_);
         if(_loc3_ == null)
         {
            this._aScreens[_loc4_] = new data.CScreen(_loc5_[_loc2_]);
         }
         else
         {
            _loc3_.setData(XMLNode(_loc5_[_loc2_]));
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getScreenByID(sID)
   {
      return this._aScreens[sID];
   }
   function parseParamsData(xData)
   {
      var _loc4_ = xData.childNodes.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = xData.childNodes[_loc2_];
         this._aParams[_loc3_.nodeName] = _loc3_.firstChild.nodeValue;
         _loc2_ = _loc2_ + 1;
      }
   }
   function getParams(__id)
   {
      return this._aParams[__id];
   }
   function parseGameSettings(xData)
   {
      var _loc5_ = xData.childNodes.length;
      var _loc1_ = 0;
      var _loc2_;
      var _loc3_;
      while(_loc1_ < _loc5_)
      {
         _loc2_ = xData.childNodes[_loc1_].nodeName.toLowerCase();
         _loc3_ = xData.childNodes[_loc1_].attributes.value;
         utils.storages.CStaticStorage.setData(_loc2_.toUpperCase(),_loc3_);
         _loc1_ = _loc1_ + 1;
      }
   }
   function parseGameOptions(xData)
   {
      utils.storages.CStaticStorage.setData("OPTIONS",xData);
      var _loc8_ = xData.childNodes.length;
      var _loc4_ = 0;
      var _loc6_;
      var _loc2_;
      var _loc5_;
      var _loc3_;
      while(_loc4_ < _loc8_)
      {
         _loc6_ = xData.childNodes[_loc4_].nodeName.toLowerCase();
         _loc2_ = xData.childNodes[_loc4_].attributes.value;
         switch(_loc6_)
         {
            case "fullscreen":
               utils.storages.CStaticStorage.setData("OPTIONS_FULLSCREEN",parseInt(_loc2_));
               this._mcRoot.Comm.sendFullScreen(parseInt(_loc2_));
               break;
            case "checkupdate":
               _loc5_ = parseInt(_loc2_);
               utils.storages.CStaticStorage.setData("OPTIONS_CHECKUPDATE",_loc5_);
               break;
            case "autosave":
               _loc5_ = parseInt(_loc2_);
               utils.storages.CStaticStorage.setData("OPTIONS_AUTOSAVE",_loc5_);
               break;
            case "installationid":
               this._mcRoot.setInstId(_loc2_);
               break;
            case "intro":
               utils.storages.CStaticStorage.setData("OPTIONS_INTRO",parseInt(_loc2_));
               break;
            case "loc":
               _loc3_ = _loc2_;
               _loc3_ = !(_loc3_ == null || _loc3_.toString() == "" || _loc3_.toString() == "en") ? _loc3_.toString() : null;
               utils.storages.CStaticStorage.setData("LOC",_loc3_);
               break;
            case "open-screen":
               if(_loc2_ != null || _loc2_.toString() != "")
               {
                  utils.storages.CStaticStorage.setData("DEF_SCREEN",_loc2_);
               }
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function parseUsersData(xData)
   {
      this._mcRoot.users_array.removeAll();
      this._mcRoot.users_array.addItem({label:"",data:{name:"",password:"",savepassword:0,hintQ:"",hintA:"",gname:""}});
      var _loc13_ = xData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc9_;
      var _loc6_;
      var _loc12_;
      var _loc11_;
      var _loc10_;
      while(_loc3_ < _loc13_)
      {
         _loc2_ = xData.childNodes[_loc3_];
         if(_loc2_.nodeName == "user")
         {
            _loc4_ = unescape(_loc2_.attributes.name).toUpperCase();
            _loc9_ = unescape(_loc2_.attributes.password).toUpperCase();
            _loc6_ = parseInt(_loc2_.attributes.savepassword);
            _loc12_ = unescape(_loc2_.attributes.hintq).toUpperCase();
            _loc11_ = unescape(_loc2_.attributes.hinta).toUpperCase();
            _loc10_ = _loc2_.attributes.gname != null ? unescape(_loc2_.attributes.gname).toUpperCase() : "";
            this._mcRoot.users_array.addItem({label:(_loc10_ != "" ? _loc10_ : _loc4_),data:{name:_loc4_,password:_loc9_,savepassword:_loc6_,hintQ:_loc12_,hintA:_loc11_,gname:_loc10_,isNew:false}});
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function parseZoneData(xData)
   {
      var _loc3_ = xData.attributes.id;
      var _loc2_ = this.getZoneData(_loc3_);
      if(_loc2_ != null)
      {
         _loc2_._xFullData = xData;
      }
      var _loc5_;
      if(_loc3_ == "racer")
      {
         _loc5_ = this.getZoneData("stand");
         _loc5_._xFullData = xData;
      }
   }
   function parseFamiliars(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"familiar",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getFamiliarData(_loc3_);
         if(_loc4_ == null)
         {
            this._aFamiliars[_loc3_] = new data.CFamiliar(_loc5_[_loc2_]);
            this._aTrunk[_loc3_] = this._aFamiliars[_loc3_];
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getFamiliarData(sId)
   {
      return this._aFamiliars[sId];
   }
   function getFamiliarsAll(Void)
   {
      return this._aFamiliars;
   }
   function parseJammers(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"jammer",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getJammerData(_loc3_);
         if(_loc4_ == null)
         {
            this._aJammers[_loc3_] = new data.CJammer(_loc5_[_loc2_]);
            this._aTrunk[_loc3_] = this._aJammers[_loc3_];
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getJammerData(sId)
   {
      return this._aJammers[sId];
   }
   function getJammersAll(Void)
   {
      return this._aJammers;
   }
   function parseMoods(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"mood",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getMoodData(_loc3_);
         if(_loc4_ == null)
         {
            this._aMoods[_loc3_] = new data.CMood(_loc5_[_loc2_]);
            this._aTrunk[_loc3_] = this._aMoods[_loc3_];
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getMoodData(sId)
   {
      return this._aMoods[sId];
   }
   function getMoodsAll(Void)
   {
      return this._aMoods;
   }
   function parseCribRooms(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"room",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getCribRoomData(_loc3_);
         if(_loc4_ == null)
         {
            this._aCribRooms[_loc3_] = new data.CCribRoom(_loc5_[_loc2_]);
            this._aTrunk[_loc3_] = this._aCribRooms[_loc3_];
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getCribRoomData(sId)
   {
      return this._aCribRooms[sId];
   }
   function getCribRoomsAll(Void)
   {
      return this._aCribRooms;
   }
   function parseLoots(xData)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(xData,"loot",true);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_[_loc2_].attributes.id;
         _loc4_ = this.getLootData(_loc3_);
         if(_loc4_ == null)
         {
            this._aLoots[_loc3_] = new data.CLoot(_loc5_[_loc2_]);
            this._aTrunk[_loc3_] = this._aLoots[_loc3_];
         }
         else
         {
            _loc4_.setData(_loc5_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getLootData(sId)
   {
      return this._aLoots[sId];
   }
   function getLootsAll(Void)
   {
      return this._aLoots;
   }
   function getTrunkData(sId)
   {
      return this._aTrunk[sId];
   }
   function getTrunkAll(Void)
   {
      return this._aTrunk;
   }
   function setDefaultProfile(Void)
   {
      var _loc1_ = new XML("<profile userid=\"\" name=\"\" password=\"\" balance=\"100\" playtime=\"0\" talisman=\"0\" car=\"0\"><music volume=\"50\"/><soundfx volume=\"50\"/><menu><items fixed=\"1\"><item id=\"1c\" total=\"1\" used=\"0\"/><item id=\"1e\" total=\"1\" used=\"0\"/><item id=\"1i\" total=\"1\" used=\"0\"/><item id=\"1q\" total=\"1\" used=\"0\"/><item id=\"2a\" total=\"1\" used=\"0\"/><item id=\"6b\" total=\"1\" used=\"0\"/><item id=\"9f\" total=\"1\" used=\"0\"/><item id=\"10f\" total=\"1\" used=\"0\"/></items></menu><games/><trophies/><milestones/><zones/><bitty-crib><screens><screen id=\"0\" name=\"Living Room\"/><screen id=\"1\" name=\"Game Room\"/><screen id=\"2\" name=\"Trophy Room\"/></screens></bitty-crib></profile>");
      utils.storages.CStaticStorage.setData("GAME_PROFILE_XML",_loc1_.firstChild);
   }
   function getArray(s_arr)
   {
      var _loc6_ = new Array();
      var _loc3_;
      var _loc7_;
      var _loc1_;
      var _loc2_;
      if(s_arr != undefined && s_arr != "")
      {
         _loc3_ = s_arr.split(",");
         _loc7_ = _loc3_.length;
         _loc1_ = 0;
         while(_loc1_ < _loc7_)
         {
            if(_loc3_[_loc1_] != null && _loc3_[_loc1_] != "")
            {
               _loc2_ = _loc3_[_loc1_].split(":");
               _loc6_.push({x:parseInt(_loc2_[0]),y:parseInt(_loc2_[1])});
            }
            _loc1_ = _loc1_ + 1;
         }
      }
      return _loc6_;
   }
   function generateFrames(Void)
   {
      this._aFrames = new Array();
      this._aFrames.a = 1;
      this._aFrames.b = 2;
      this._aFrames.c = 3;
      this._aFrames.d = 4;
      this._aFrames.e = 5;
      this._aFrames.f = 6;
      this._aFrames.g = 7;
      this._aFrames.h = 8;
      this._aFrames.i = 9;
      this._aFrames.j = 10;
      this._aFrames.k = 11;
      this._aFrames.l = 12;
      this._aFrames.m = 13;
      this._aFrames.n = 14;
      this._aFrames.o = 15;
      this._aFrames.p = 16;
      this._aFrames.q = 17;
      this._aFrames.r = 18;
      this._aFrames.s = 19;
      this._aFrames.t = 20;
      this._aFrames.u = 21;
      this._aFrames.v = 22;
      this._aFrames.w = 23;
      this._aFrames.x = 24;
      this._aFrames.y = 25;
      this._aFrames.z = 26;
      this._aFrames.aa = 27;
      this._aFrames.bb = 27;
      this._aFrames.cc = 27;
      this._aFrames.dd = 28;
      this._aFrames.ee = 29;
   }
}
