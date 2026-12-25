class games.CGameForAS3 extends games.CGame
{
   function CGameForAS3()
   {
      super();
      this.openGame = this.openAS3Screen;
   }
   function openAS3Screen() /*: 6 */
   {
      this.root.Comm.openAS3Screen();
      if(this.sGameMode == "1")
      {
         this.cGamePlugin = this.getGamePlugin();
         this.cGamePlugin.setStage(this);
      }
      if(this._oGameData.ug == "1")
      {
         utils.storages.CStaticStorage.setData("playing_ug_game", 1);
      }
      var _loc2_ = this.user_cls.getStats("game", {id: this.sGameId});
      if(_loc2_ == null)
      {
         this.user_cls.addStats("game", {id: this.sGameId, count: 1});
      }
      else
      {
         _loc3_ = _loc2_.attributes.count == null ? 1 : parseInt(_loc2_.attributes.count) + 1;
         if(_loc2_.attributes.mpcount == null)
         {
            this.user_cls.updateStats("game", {id: this.sGameId, count: _loc3_});
         }
      }
   }
   function parseAS3(__doc)
   {
      var _loc3_ = __doc.nodeName;
      switch(_loc3_)
      {
         case "as3_loaded":
            this.parseAS3Loaded(__doc);
            break;
         case "send_snapshot":
            this.drawSnapShotBig(__doc);
            break;
         case "as3_closed":
            this.parseAS3Closed(__doc);
            break;
         default:
            this.parseTransit(__doc);
      }
   }
   function parseTransit(__doc)
   {
      var _loc3_ = __doc.nodeName;
      switch(_loc3_)
      {
         case "as3_transit":
            this.parseTransit(__doc.childNodes[0]);
            break;
         case "setcurrentid":
            this.switchWrapperScreen(__doc);
            break;
         case "getgamedata":
            this.sendGameData();
            break;
         case "getugsettings":
            this.sendUGSettings();
            break;
         case "getstaticdata":
            this.sendStaticData();
            break;
         case "gamestart":
            this.gameStart(__doc.attributes.cursor == "true");
            break;
         case "snapshot":
            this.drawSnapShotBig(__doc);
            break;
         case "leavegame":
            this.leaveGame();
            break;
         case "leaveradica":
            this.root.Comm.sendRadicaClose();
            break;
         case "playagain":
            this.playAgain();
            break;
         case "firsttime":
            this.isFirstRun = false;
            break;
         case "getmessage":
            this.sendMessage(__doc);
            break;
         case "getconnectedfunkey":
            this.getConnectedFunkey();
            break;
         case "mp":
            this.sendMPMessageToGamePlugin(__doc.childNodes[0]);
            break;
         case "chat":
            this.sendChatMessageToGamePlugin(__doc);
            break;
         case "ugfinish":
            this.finishUGGame(__doc.childNodes[0]);
            break;
         case "ugsave":
            this.saveUGGame(__doc.childNodes[0]);
            break;
      }
   }
   function parseAS3Loaded(__doc)
   {
      var _loc4_ = __doc.attributes.result;
      if(_loc4_ == "0")
      {
         _loc2_ = new XML();
         _loc3_ = _loc2_.createElement("setid");
         _loc3_.attributes.id = "1";
         _loc2_.appendChild(_loc3_);
         this.root.Comm.transitToAS3Game(_loc2_);
      }
      else
      {
         CLogger.trace("game_as3 :: parseAS3Loaded :: ERROR " + __doc.attributes.err);
      }
   }
   function parseAS3Closed(__doc)
   {
   }
   function switchWrapperScreen(__doc)
   {
      this.newWindowId = __doc.attributes.id;
      this.gameScore = Number(__doc.attributes.score);
      this.gameOver(this.gameScore);
      this.root.Comm.sendSwitchWrapperScreen(this.newWindowId);
   }
   function drawSnapShotBig(__doc)
   {
      var _loc9_ = __doc.attributes.str;
      this.newWindowId = __doc.attributes.id;
      this.gameScore = Number(__doc.attributes.score);
      this.gameScoreOpp = Number(__doc.attributes.oppscore);
      this.gameScoreResult = __doc.attributes.result;
      var _loc12_ = this._parent.createEmptyMovieClip("bmdMC", 700);
      var _loc10_ = new MovieClipLoader();
      var _loc11_ = new Object();
      _loc11_.onLoadComplete = utils.delegate.DelegateX.create(this, this.drawSnapShotNext);
      _loc10_.addListener(_loc11_);
      _loc10_.loadClip(_loc9_, _loc12_);
      return;
      var _loc6_ = new Array();
      _loc6_ = _loc9_.split("|");
      CLogger.trace("drawSnapShotBig length " + _loc6_.length);
      CLogger.trace("drawSnapShotBig newWindowId " + this.newWindowId);
      CLogger.trace("drawSnapShotBig gameScore " + this.gameScore);
      _loc12_ = this._parent.createEmptyMovieClip("bmdMC", 700);
      var _loc7_ = new flash.display.BitmapData(800, 600, false, 13421772);
      _loc12_.attachBitmap(_loc7_, 5);
      this.pixelCnt = 0;
      for(var _loc5_ = 0; _loc5_ < 400; _loc5_++)
      {
         for(_loc3_ = 0; _loc3_ < 600; _loc3_++)
         {
            _loc4_ = "0x" + _loc6_[this.pixelCnt];
            this.pixelCnt++;
            _loc7_.setPixel(_loc5_, _loc3_, _loc4_);
         }
      }
      _global.setTimeout(this, "drawSnapShotNext", 40, _loc7_, _loc6_);
   }
   function drawSnapShotNext(bmd, bmdArr)
   {
      if(bmd)
      {
         for(_loc4_ = 400; _loc4_ < 800; _loc4_++)
         {
            for(_loc2_ = 0; _loc2_ < 600; _loc2_++)
            {
               _loc3_ = "0x" + bmdArr[this.pixelCnt];
               this.pixelCnt++;
               bmd.setPixel(_loc4_, _loc2_, _loc3_);
            }
         }
      }
      this.gameOver(this.gameScore, this.gameScoreOpp, this.gameScoreResult);
      this.root.Comm.sendSwitchWrapperScreen(this.newWindowId);
   }
   function drawSnapShot(__doc)
   {
      var _loc7_ = Number(__doc.attributes.piecen);
      var _loc8_ = __doc.attributes.str;
      var _loc5_ = new Array();
      _loc5_ = _loc8_.split("|");
      this.pixelCnt = 0;
      var _loc9_ = this._parent.createEmptyMovieClip("bmdMC" + _loc7_, _loc7_ + 700);
      var _loc6_ = new flash.display.BitmapData(800, 600, false, 13421772);
      _loc9_.attachBitmap(_loc6_, 5);
      for(var _loc4_ = 0; _loc4_ < 800; _loc4_++)
      {
         for(_loc2_ = 0; _loc2_ < 600; _loc2_++)
         {
            _loc3_ = "0x" + _loc5_[this.pixelCnt];
            this.pixelCnt++;
            _loc6_.setPixel(_loc4_, _loc2_, _loc3_);
         }
      }
   }
   function closeAS3Game()
   {
      utils.storages.CStaticStorage.setData("playing_as3_game", 0);
      utils.storages.CStaticStorage.setData("playing_ug_game", 0);
      this.root.Comm.closeAS3Game();
   }
   function sendGameData()
   {
      var _loc11_ = this.getGameMode();
      var _loc17_ = this.sUGMode;
      var _loc16_ = this.cGamePlugin.sBID;
      var _loc13_ = this.cGamePlugin.getMyUserId();
      var _loc19_ = this.getUserName();
      var _loc21_ = this.getUserAvatar().id;
      var _loc20_ = this.getOpponentName();
      var _loc18_ = this.getOpponentAvatar().id;
      var _loc14_ = this.user_cls.getSoundFXVolume();
      var _loc15_ = this.user_cls.getMusicVolume();
      var _loc7_ = new XML();
      var _loc9_ = _loc7_.createElement("gamesettings");
      var _loc10_ = _loc7_.createElement("volume");
      _loc10_.attributes.mv = _loc15_;
      _loc10_.attributes.sv = _loc14_;
      var _loc5_ = _loc7_.createElement("settings");
      _loc5_.attributes.mode = _loc11_;
      _loc5_.attributes.ugmode = _loc17_;
      _loc5_.attributes.bid = _loc16_;
      _loc5_.attributes.uid = _loc13_;
      _loc5_.attributes.on = _loc20_;
      _loc5_.attributes.oa = _loc18_;
      _loc5_.attributes.un = _loc19_;
      _loc5_.attributes.ua = _loc21_;
      _loc5_.attributes.isFirst = this.isFirstRun;
      _loc9_.appendChild(_loc10_);
      _loc9_.appendChild(_loc5_);
      _loc9_.appendChild(this.oParams.oData.xmlData);
      _loc7_.appendChild(_loc9_);
      if(_loc11_ == "1")
      {
         _loc3_ = this.root.toolBar_mc.chatMng_mc.category_arr[5].childNodes;
         _loc6_ = _loc3_.length;
         _loc4_ = undefined;
         _loc8_ = undefined;
         for(_loc2_ = 0; _loc2_ < _loc6_; _loc2_++)
         {
            _loc4_ = _loc3_[_loc2_];
            if(_loc4_.attributes.id == this.oParams.oData.xmlData.attributes.id)
            {
               _loc8_ = new XML(_loc3_[_loc2_]);
               break;
            }
         }
         _loc12_ = _loc7_.createElement("chat");
         _loc12_.appendChild(_loc8_);
         _loc9_.appendChild(_loc12_);
      }
      this.root.Comm.transitToAS3Game(_loc7_);
   }
   function sendUGSettings()
   {
      var _loc3_ = new XML();
      var _loc4_ = _loc3_.createElement("getugsettings");
      var _loc2_ = _loc3_.createElement("gamesettings");
      _loc2_.attributes.url = "data/" + escape(this.user_cls.sName) + "/" + this.oParams.oData.name + "/";
      _loc2_.attributes.name_arr = this.oParams.name_arr;
      _loc2_.attributes.assetsurl = this.oParams.oData.assetsurl;
      _loc2_.attributes.ugid = this.nUGId;
      _loc2_.attributes.mv = this.user_cls.getMusicVolume();
      _loc2_.attributes.sv = this.user_cls.getSoundFXVolume();
      CLogger.trace("sendUGSettings nUGId " + this.nUGId);
      var _loc6_ = new XML(this.xUGLevel.toString()).firstChild;
      var _loc5_ = _loc3_.createElement("level");
      _loc5_.appendChild(_loc6_);
      _loc4_.appendChild(_loc5_);
      _loc4_.appendChild(this.xUGData);
      _loc4_.appendChild(_loc2_);
      _loc3_.appendChild(_loc4_);
      this.root.Comm.transitToAS3Game(_loc3_);
   }
   function sendStaticData()
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("static");
      _loc2_.attributes.pathgame = String(utils.storages.CStaticStorage.getData("PATH_GAME", ""));
      _loc2_.attributes.pathmisc = String(utils.storages.CStaticStorage.getData("PATH_MISC", ""));
      _loc2_.attributes.pathitems = String(utils.storages.CStaticStorage.getData("PATH_ITEMS", ""));
      _loc2_.attributes.isloc = utils.storages.CStaticStorage.getData("LOC") ? String(utils.storages.CStaticStorage.getData("LOC")) : null;
      _loc2_.attributes.isug = this._oGameData.ug ? this._oGameData.ug : "0";
      _loc3_.appendChild(_loc2_);
      this.root.Comm.transitToAS3Game(_loc3_);
   }
   function sendMessage(_doc)
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("message");
      _loc2_.attributes.cnt = _doc.attributes.cnt;
      _loc2_.attributes.mess = this.root.MsgMng.getMsgById(_doc.attributes.messid);
      _loc2_.attributes.messid = _doc.attributes.messid;
      _loc3_.appendChild(_loc2_);
      this.root.Comm.transitToAS3Game(_loc3_);
   }
   function sendMPpackageToAS3(_doc)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("mp");
      _loc3_.appendChild(_doc);
      _loc2_.appendChild(_loc3_);
      this.root.Comm.transitToAS3Game(_loc2_);
   }
   function showChatMsg(__n, __msg)
   {
      if(__n != this._oOpponent.sName)
      {
         return;
      }
      this.sendChatMessageToAS3(__msg);
   }
   function sendChatMessageToAS3(_strMes)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("chat");
      _loc3_.attributes.str = _strMes;
      _loc2_.appendChild(_loc3_);
      this.root.Comm.transitToAS3Game(_loc2_);
   }
   function sendMPMessageToGamePlugin(_doc)
   {
      this.cGamePlugin.send2server(_doc);
   }
   function sendChatMessageToGamePlugin(_doc)
   {
      this.cGamePlugin.sendTextMessage(_doc.attributes.str);
   }
   function getConnectedFunkey()
   {
      var _loc3_ = new XML();
      var _loc2_ = _loc3_.createElement("getconnectedfunkey");
      _loc2_.attributes.funkid = this.user_cls.getBittyByte().id;
      _loc2_.attributes.famid = this.oParams.familiar;
      _loc2_.attributes.jamid = this.oParams.jammer;
      _loc3_.appendChild(_loc2_);
      this.root.Comm.transitToAS3Game(_loc3_);
   }
   function saveUGGame(_doc)
   {
      if(_doc.nodeName == "notsave")
      {
         this.mcUGPopup.onEditGame();
      }
      else
      {
         this.xUGLevel.attributes.n = _doc.attributes.n;
         this.xUGLevel.attributes.tnurl = _doc.attributes.tnurl;
         this.xUGLevel.childNodes[0].removeNode();
         this.xUGLevel.appendChild(_doc.childNodes[0]);
         this.mcUGPopup.onEditGame("save");
      }
      _global.setTimeout(this, "leaveGame", 1000);
   }
   function finishUGGame(_doc)
   {
      this.root.Comm.commUgg_cls.endLevel(_doc.attributes.id, _doc.attributes.rt, _doc.attributes.end);
      var _loc3_ = _doc.attributes.cn == "undefined" || !_doc.attributes.cn ? 0 : Number(_doc.attributes.cn);
      this.changeMoney(_loc3_);
      this.leaveGame();
   }
}
