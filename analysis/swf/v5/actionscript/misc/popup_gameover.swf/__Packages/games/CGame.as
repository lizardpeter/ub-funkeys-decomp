class games.CGame extends MovieClip
{
   var GAMEOVER_NAME;
   var GamePlugin;
   var PATH_GAME;
   var PATH_ITEMS;
   var PATH_MISC;
   var _nPlayAgainTimeout;
   var _oGameData;
   var _oOpponent;
   var bGameStarted;
   var bMouseState;
   var block_bln;
   var chatByGame_arr;
   var chatMenu_arr;
   var chatStatus;
   var click_sfx;
   var container_mc;
   var conversion_array;
   var isActive;
   var isFirstRun;
   var label_list;
   var length;
   var listener_obj;
   var max_y;
   var min_y;
   var music_mc;
   var nAccessLevel;
   var nChatX;
   var nChatY;
   var nScore;
   var oParams;
   var onEnterFrame;
   var onMouseMove;
   var openGame;
   var opponentChatBubble;
   var popupMng_mc;
   var popup_sfx;
   var root;
   var sGameId;
   var sGameMode;
   var sGameName;
   var sGameURL;
   var sHelp;
   var sId;
   var sZone;
   var s_x;
   var savedFunkey_obj;
   var screen;
   var sliderBg_mc;
   var slider_mc;
   var userChatBubble;
   var user_cls;
   var xmlData;
   var VERSION = "4.0.03";
   var GAME_VERSION = "";
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 50;
   var CONTAINER_DEPTH = 100;
   var CHATBUBBLE_DEPTH = 500;
   var CHATMENU_DEPTH = 700;
   function CGame()
   {
      super();
      this.openGame = this.openNewGame;
   }
   function init()
   {
      this.screen = this._parent._parent;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT",""));
      this.user_cls = this.root.User;
      this.popupMng_mc = this.root.popupMng_mc;
      this.nAccessLevel = 0;
      this.isFirstRun = true;
      this.nScore = 0;
      this.bGameStarted = false;
      this.bMouseState = true;
      this.isActive = true;
      this._oOpponent = new Object({sId:"",sName:"",oAvatar:new Object(),bOnline:true,bLeave:false});
      this.PATH_GAME = String(utils.storages.CStaticStorage.getData("PATH_GAME",""));
      this.PATH_MISC = String(utils.storages.CStaticStorage.getData("PATH_MISC",""));
      this.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
      this.GAMEOVER_NAME = "game_gameover";
      this.sGameURL = "";
      this.conversion_array = new Array();
      this.nChatX = 790;
      this.nChatY = 120;
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setData(__data)
   {
      CLogger.trace("CGame::setData: " + this.oParams.id);
      this.xmlData = __data;
      this.sId = this.oParams.id;
      this.sZone = this.oParams.zoneid != null ? this.oParams.zoneid : "";
      this.sGameMode = this.oParams.mode != null ? this.oParams.mode : "0";
      this.GamePlugin = this.oParams.GamePlugin;
      this.sGameName = this.getMessage("game_" + this.sId);
      this.sGameId = this.oParams.oData.id;
      this.sGameURL = this.oParams.oData.url;
      this._oGameData = this.oParams.oData;
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(this.sGameMode != "0" ? 4 : 2);
      if(this.oParams.jammer != null)
      {
         this.savedFunkey_obj = this.root.DataMng.getFunkeyData(this.oParams.jammer);
         this.nAccessLevel = 3;
      }
      else if(this.oParams.familiar != null)
      {
         this.savedFunkey_obj = this.root.DataMng.getFunkeyData(this.oParams.familiar);
         this.nAccessLevel = 2;
      }
      else
      {
         this.savedFunkey_obj = this.user_cls.getBittyByte();
         if(this.user_cls._Trunk.isSuperDuper())
         {
            this.nAccessLevel = 1;
         }
         else
         {
            this.nAccessLevel = 0;
         }
      }
      CLogger.trace("CGame::setData: nAccessLevel=" + this.nAccessLevel);
      if(this.user_cls.findShard(this.sZone,this.sGameId) == null)
      {
         this.isFirstRun = true;
         this.user_cls.saveGameScore(this.sZone,this.sGameId,0);
      }
      else
      {
         this.isFirstRun = false;
      }
      var _loc9_;
      if(this.sGameMode == "0")
      {
         _loc9_ = this.root.DataMng.getFunkeyData(this._oGameData.getAccess()[0]);
         if(_loc9_ != null)
         {
            this.setOpponentName(_loc9_.name);
         }
      }
      this._parent.leave_btn.enabled = false;
      this.conversion_array = new Array();
      var _loc8_ = this.xmlData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc7_;
      while(_loc3_ < _loc8_)
      {
         _loc2_ = this.xmlData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         _loc7_ = parseInt(_loc2_.attributes.points);
         _loc7_ = !isNaN(_loc7_) ? _loc7_ : 0;
         if(_loc4_ == "txt")
         {
            this.sHelp = _loc2_.firstChild.nodeValue;
         }
         else
         {
            this.conversion_array.push({name:_loc4_,points:_loc7_,data:_loc2_});
         }
         _loc3_ = _loc3_ + 1;
      }
      this.conversion_array.sortOn("points",Array.DESCENDING | Array.NUMERIC);
      var _loc10_ = this.root.DataMng.getMusicData("game_" + this.sGameId);
      if(_loc10_ != null)
      {
         this.music_mc.init(_loc10_.url);
      }
      this.initSounds();
   }
   function openNewGame()
   {
      this.loadGame(2500);
      this._parent.initialized();
      this.initScroll();
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","click_sfx",this.MUSIC_DEPTH + 1);
      this.click_sfx.init("click");
      this.attachMovie("soundfx_mc","popup_sfx",this.MUSIC_DEPTH + 2);
      this.popup_sfx.init("pop_up");
   }
   function setActive(__flag)
   {
      CLogger.trace("CGame::setActive:" + __flag);
      this.isActive = __flag;
      if(__flag == true)
      {
         this.music_mc.startMusic();
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function getGrid(Void)
   {
      return null;
   }
   function loadGame(__timeout)
   {
      CLogger.trace("CGame::loadGame: " + __timeout + " " + this.sGameURL);
      var _loc3_;
      if(__timeout > 0)
      {
         _loc3_ = this.getMessage("play_game",[this.sGameName]);
         if(_loc3_ != null)
         {
            _loc3_ = _loc3_.indexOf("!") != -1 ? _loc3_ : _loc3_ + "!";
            this._parent.loading_mc.load_txt.text = _loc3_;
         }
      }
      this._parent.loading_mc._visible = true;
      if(this.isFirstRun && this.sGameMode == "0")
      {
         CLogger.trace("CGame::loadGame: isFirstRun=" + this.isFirstRun);
         _global.setTimeout(this,"showHelp",__timeout);
      }
      else
      {
         this.isFirstRun = false;
         _global.setTimeout(this,"startGameLoading",__timeout);
      }
   }
   function startGameLoading(Void)
   {
      if(this.container_mc == null)
      {
         this.createEmptyMovieClip("container_mc",this.CONTAINER_DEPTH);
      }
      else
      {
         this.container_mc.unloadMovie();
      }
      CLogger.trace("CGame::loadGame: loadMovie=" + this.PATH_GAME + this.sGameURL);
      this.container_mc.loadMovie(this.PATH_GAME + this.sGameURL);
      this.onEnterFrame = function()
      {
         var _loc4_ = this.container_mc.getBytesLoaded();
         var _loc3_ = this.container_mc.getBytesTotal();
         CLogger.trace("CGame::loadGame: loading... " + _loc4_ + ":" + _loc3_);
         if(_loc3_ > 0 && _loc4_ == _loc3_)
         {
            this.container_mc._lockroot = true;
            _global.setTimeout(this,"gameLoaded",100);
            delete this.onEnterFrame;
         }
      };
   }
   function gameLoaded(Void)
   {
      CLogger.trace("CGame::gameLoaded: isFirstRun=" + this.isFirstRun);
      this._parent.loading_mc._visible = false;
      this._parent.leave_btn.enabled = true;
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this.container_mc.globalSound.setVolume(100);
      }
      else
      {
         this.setGameVolume();
      }
   }
   function hideHelp(Void)
   {
      CLogger.trace("CGame::hideHelp: " + this.isFirstRun);
      this._parent.help_mc.removeMovieClip();
      if(this.isFirstRun)
      {
         if(this.sGameMode == "0")
         {
            this.isFirstRun = false;
            this.loadGame(0);
         }
      }
      else
      {
         this.pauseGame(false);
      }
   }
   function getSFXVolume(Void)
   {
      return this.user_cls.getSoundFXVolume();
   }
   function playAgain(Void)
   {
      CLogger.trace("CGame::playAgain: " + this.sGameMode + " " + this.GamePlugin);
      _global.clearTimeout(this._nPlayAgainTimeout);
      this.setScore(0);
      if(this.nAccessLevel == 3)
      {
         this.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mp_replay_5"),0);
         return undefined;
      }
      if(this.sGameMode == "0")
      {
         if(this._oGameData.as3 == "1")
         {
            this.root.Comm.closeAS3Game();
            _global.setTimeout(this,"openAS3Screen",500);
         }
         else
         {
            this.container_mc.removeMovieClip();
            this.loadGame(2500);
         }
         this.popupMng_mc.closePopup(this.popupMng_mc[this.GAMEOVER_NAME + "_mc"]);
      }
      else if(!this.root.ArkOne.getUser().logged)
      {
         this.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mp_replay_1"),0);
      }
      else if(this.root.GamePlugin == null)
      {
         this.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mp_replay_2"),0);
      }
      else if(!this._oOpponent.bOnline)
      {
         this.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mp_replay_3"),0);
      }
      else if(this._oOpponent.bLeave)
      {
         this.popupMng_mc.openPopup("small",this.root.MsgMng.getMsgById("mp_replay_4"),0);
      }
      else
      {
         this.container_mc.clickOnPlayAgain();
         this.GamePlugin.sendPlayAgain();
         this.popupMng_mc.closePopup(this.popupMng_mc[this.GAMEOVER_NAME + "_mc"]);
         if(this._oGameData.as3 == "1")
         {
            this.root.Comm.closeAS3Game();
            _global.setTimeout(this,"openAS3Screen",500);
         }
      }
   }
   function leaveGame(Void)
   {
      CLogger.trace("CGame::leaveGame: ");
      utils.storages.CStaticStorage.setData("playing_as3_game",0);
      utils.storages.CStaticStorage.setData("playing_ug_game",0);
      if(this._oGameData.as3 == "1")
      {
         this.root.Comm.closeAS3Game();
      }
      _global.clearTimeout(this._nPlayAgainTimeout);
      this.root.toolBar_mc.showMessage(this.root.MsgMng.getMsgById("thanks_game"));
      this.popupMng_mc.closePopup(this.popupMng_mc[this.GAMEOVER_NAME + "_mc"]);
      _global.setTimeout(this.root.screenMng_mc,"closeScreen",100,this.screen);
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this._parent._parent._parent.removeClipEditor();
      }
   }
   function opponentLeavesGame(__r)
   {
      CLogger.trace("CGame::opponentLeavesGame: " + this._oOpponent.sName);
      var _loc2_;
      if(__r == "0")
      {
         this._oOpponent.bOnline = false;
         _loc2_ = this.root.MsgMng.getMsgById("mpgame_disconnect",[this._oOpponent.sName]);
      }
      else if(__r == "1")
      {
         this._oOpponent.bLeave = true;
         _loc2_ = this.root.MsgMng.getMsgById("mpgame_has_left",[this._oOpponent.sName]);
      }
      this.popupMng_mc.openPopup("small",_loc2_,2);
      CLogger.trace("CGame::opponentLeavesGame: " + this.bGameStarted + "  " + this._parent.gameOver_mc._visible);
      if(!this.bGameStarted && !this._parent.gameOver_mc._visible)
      {
         this.leaveGame();
      }
   }
   function clickOnLeaveGame(Void)
   {
      CLogger.trace("CGame::clickOnLeaveGame: ");
      this.click_sfx.playSound(1);
      this.popup_sfx.playSound(1);
      this._parent.showPopup();
      this.pauseGame(true);
      this.bMouseState = Boolean(Mouse.show());
   }
   function clickOnYes(Void)
   {
      CLogger.trace("CGame::clickOnYes: ");
      this.click_sfx.playSound(1);
      this.leaveGame();
      this._parent.popup_mc.removeMovieClip();
   }
   function clickOnNo(Void)
   {
      trace("CGame::clickOnNo: ");
      this.click_sfx.playSound(1);
      if(!this.bMouseState)
      {
         Mouse.hide();
      }
      this.pauseGame(false);
      this._parent.popup_mc.removeMovieClip();
   }
   function onCloseScreen(Void)
   {
      CLogger.trace("CGame::onCloseScreen: chatStatus=" + this.chatStatus);
      utils.storages.CStaticStorage.setData("playing_game",false);
      if(this.root.update_mc == null)
      {
         this.label_list.removeEventListener("keyUp",this.listener_obj);
         if(this.sGameMode == "1")
         {
            this.root.destroyGamePlugin();
         }
         this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
         this.root.toolBar_mc.showBtomHUD();
         this.root.toolBar_mc._visible = true;
         this.root.Hardware.checkNewFunkey();
      }
      else
      {
         this.root.update_mc._visible = true;
      }
      _global.setTimeout(this.root.cursor_mc,"setActive",150,true);
      _global.setTimeout(this.root.QuestMng,"checkEvents",150,"time");
   }
   function getGameId(Void)
   {
      return this.sId;
   }
   function setGameVersion(__ver)
   {
      this.GAME_VERSION = __ver;
   }
   function gameStart(__defCursor)
   {
      CLogger.trace("CGame::gameStart: " + __defCursor);
      if(this.bGameStarted)
      {
         return undefined;
      }
      this.bGameStarted = true;
      this.setScore(0);
      if(__defCursor == null || __defCursor == false)
      {
         this.root.cursor_mc.setActive(false);
      }
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this._parent._parent._parent.gameStart();
      }
      else
      {
         this.setGameVolume();
      }
      var _loc2_;
      var _loc3_;
      if(this.root.update_mc == null)
      {
         _loc2_ = this.user_cls.getStats("game",{id:this.sGameId});
         if(_loc2_ == null)
         {
            if(this.sGameMode == "1")
            {
               this.user_cls.addStats("game",{id:this.sGameId,count:0,mpcount:1});
            }
            else
            {
               this.user_cls.addStats("game",{id:this.sGameId,count:1});
            }
         }
         else if(this.sGameMode == "1")
         {
            _loc3_ = _loc2_.attributes.mpcount != null ? parseInt(_loc2_.attributes.mpcount) + 1 : 1;
            this.user_cls.updateStats("game",{id:this.sGameId,count:_loc2_.attributes.count,mpcount:_loc3_});
         }
         else
         {
            _loc3_ = _loc2_.attributes.count != null ? parseInt(_loc2_.attributes.count) + 1 : 1;
            if(_loc2_.attributes.mpcount == null)
            {
               this.user_cls.updateStats("game",{id:this.sGameId,count:_loc3_});
            }
            else
            {
               this.user_cls.updateStats("game",{id:this.sGameId,count:_loc3_,mpcount:_loc2_.attributes.mpcount});
            }
         }
      }
      if(this.chatByGame_arr[this.sId] != null)
      {
         this.addMenuPopUp(0,this.chatByGame_arr[this.sId]);
      }
   }
   function setScore(__n)
   {
      CLogger.trace("CGame::setScore: |" + __n + "|");
      if(!this.bGameStarted)
      {
         return undefined;
      }
      var _loc2_ = Number(__n);
      this.nScore = !(__n == null || isNaN(_loc2_)) ? _loc2_ : 0;
   }
   function showHelp(Void)
   {
      CLogger.trace("CGame::showHelp: " + this.isFirstRun);
      this._parent.showHelp();
      this.initScroll();
      this.popup_sfx.playSound(1);
      this._parent.help_mc.help_txt.text = this.sHelp != null ? this.sHelp.toUpperCase() + "\n\n" : "";
      this.slider_mc._visible = this._parent.help_mc.help_txt.maxscroll > 1;
      this.sliderBg_mc._visible = this._parent.help_mc.help_txt.maxscroll > 1;
      this.slider_mc._y = this.max_y;
      this._parent.help_mc.help_txt.scroll = 0;
      if(this.isFirstRun)
      {
         this._parent.loading_mc.load_txt.text = "";
      }
      else
      {
         this.pauseGame(true);
      }
   }
   function pauseGame(__flag)
   {
      this.container_mc.gamePause(__flag);
   }
   function setGameVolume()
   {
      this.container_mc.globalSound.setVolume(this.user_cls.getSoundFXVolume());
   }
   function gameOver(__n, __nOppScore, __result)
   {
      CLogger.trace("CGame::gameOver: " + __n + " | " + __nOppScore + " | " + __result + "|" + this.bGameStarted);
      if(!this.bGameStarted)
      {
         return undefined;
      }
      for(var _loc2_ in this.chatMenu_arr)
      {
         this.chatMenu_arr[_loc2_].removeMovieClip();
      }
      this.chatMenu_arr = new Array();
      this.block_bln = false;
      if(__n != null)
      {
         this.setScore(__n);
      }
      var _loc10_ = !(__nOppScore == null || isNaN(Number(__nOppScore))) ? Number(__nOppScore) : 0;
      var _loc6_ = String(__result);
      this.pauseGame(true);
      this._parent.help_mc.removeMovieClip();
      this.root.cursor_mc.setActive(true);
      if(this.sGameMode == "1")
      {
         switch(_loc6_)
         {
            case "0":
            case "1":
            case "2":
            case "3":
               break;
            case "4":
               this.opponentLeavesGame("0");
               break;
            case "5":
               this.opponentLeavesGame("1");
               break;
            case "6":
            case "7":
            case "8":
            case "9":
         }
      }
      this.popup_sfx.playSound(1);
      var _loc5_ = {__game:this,nScore:this.nScore,nOppScore:_loc10_,sResult:_loc6_};
      this.popupMng_mc.openSmartPopup(this.GAMEOVER_NAME,_loc5_);
      this.bGameStarted = false;
   }
   function getGameMode(Void)
   {
      return this.sGameMode;
   }
   function setGameMode(__mode)
   {
      CLogger.trace("CGame::setGameMode: " + __mode);
      this.sGameMode = __mode;
   }
   function getGamePlugin(Void)
   {
      return this.oParams.GamePlugin;
   }
   function setGamePlugin(__plugin)
   {
      this.oParams.GamePlugin = __plugin;
   }
   function getUserName(Void)
   {
      return this.root.User.getName();
   }
   function getUserAvatar(Void)
   {
      return this.savedFunkey_obj;
   }
   function getOpponent(Void)
   {
      return this._oOpponent;
   }
   function getOpponentName(Void)
   {
      return this._oOpponent.sName;
   }
   function setOpponentName(__n)
   {
      this._oOpponent.sName = __n != null ? __n : "";
   }
   function getOpponentAvatar(Void)
   {
      return this._oOpponent.oAvatar;
   }
   function setOpponentAvatar(__pr)
   {
      CLogger.trace("CGame::setOpponentAvatar: " + __pr);
      var _loc2_ = __pr.split("|");
      this._oOpponent.oAvatar = this.root.DataMng.getFunkeyData(_loc2_[0] != null ? _loc2_[0] : "FFFFFFF0");
      this._oOpponent.al = _loc2_[1] != null ? parseInt(_loc2_[1]) : 0;
   }
   function setChatBubbleCrds(__user, __opponent)
   {
      CLogger.trace("CGame::setChatBubbleCrds: " + __user.x + ":" + __user.y);
      if(this.userChatBubble == null)
      {
         this.userChatBubble = this.createEmptyMovieClip("userChatBubble",this.CHATBUBBLE_DEPTH + 1);
      }
      this.userChatBubble._x = __user.x;
      this.userChatBubble._y = __user.y;
      this.userChatBubble.owner = this;
      if(this.opponentChatBubble == null)
      {
         this.opponentChatBubble = this.createEmptyMovieClip("opponentChatBubble",this.CHATBUBBLE_DEPTH + 2);
      }
      this.opponentChatBubble._x = __opponent.x;
      this.opponentChatBubble._y = __opponent.y;
      this.opponentChatBubble.owner = this;
      if(this.sGameMode != null && this.sGameMode == "1")
      {
         CLogger.trace("CGame::setChatBubbleCrds: initChat");
         this.initChat();
      }
   }
   function setChatMenuCrds(__crd)
   {
      CLogger.trace("CGame::setChatMenuCrds: " + __crd.x + ":" + __crd.y);
      this.nChatX = __crd.x == null ? this.nChatX : __crd.x;
      this.nChatY = __crd.y == null ? this.nChatY : __crd.y;
   }
   function getMessage(__id, __params)
   {
      CLogger.trace("CGame::getMessage: id=" + __id + " params=" + __params);
      return this.root.MsgMng.getMsgById(__id,__params);
   }
   function showChatMsg(__n, __msg)
   {
      CLogger.trace("CGame::showChatMsg: " + __n + " msg=" + __msg);
      if(__n == null || __n == "")
      {
         return undefined;
      }
      var _loc3_;
      if(__n == this._oOpponent.sName)
      {
         _loc3_ = this.opponentChatBubble;
      }
      else if(__n == this.getUserName())
      {
         _loc3_ = this.userChatBubble;
      }
      var _loc4_;
      if(_loc3_ != null)
      {
         _loc4_ = new CChatBubble(__msg,_loc3_);
      }
   }
   function sendChatMsg(__msg)
   {
      CLogger.trace("CGame:: sendChatMsg: __msg = " + __msg);
      if(__msg != null && __msg != "")
      {
         this.root.GamePlugin.sendTextMessage(__msg);
      }
   }
   function initChat(Void)
   {
      CLogger.trace("CGame:: initChat:");
      var _loc3_ = this.root.toolBar_mc.chatMng_mc.category_arr[5];
      for(var _loc2_ in this.chatMenu_arr)
      {
         this.chatMenu_arr[_loc2_].removeMovieClip();
      }
      this.chatMenu_arr = new Array();
      this.block_bln = false;
      this.chatByGame_arr = new Array();
      this.label_list.removeEventListener("keyUp",this.listener_obj);
      CLogger.trace("CGame:: keyUp:");
      this.listener_obj = new Object();
      this.listener_obj.keyUp = utils.delegate.DelegateX.create(this,this.onChatKeyUp);
      this.label_list.addEventListener("keyUp",this.listener_obj);
      var _loc4_ = _loc3_.childNodes.length;
      _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.chatByGame_arr[_loc3_.childNodes[_loc2_].attributes.id] = _loc3_.childNodes[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
   }
   function addMenuPopUp(__num, __xml)
   {
      CLogger.trace("CGame::addMenuPopUp: " + __num);
      var _loc3_ = this.attachMovie("menu" + __num.toString() + "_mc","cM_" + __num.toString() + "_mc",this.CHATMENU_DEPTH + __num,{id:__num});
      _loc3_._x = this.nChatX - _loc3_._width;
      _loc3_._y = this.nChatY;
      _loc3_.parseXML(__xml);
      this.chatMenu_arr[__num] = _loc3_;
      this.chatMenu_arr[__num - 1]._visible = false;
   }
   function delMenuPopUp(__num)
   {
      CLogger.trace("Game::delMenuPopUp: " + __num);
      this.chatMenu_arr[__num].removeMovieClip();
      this.chatMenu_arr[__num - 1]._visible = true;
      this.chatMenu_arr.splice(__num,1);
      this.block_bln = false;
   }
   function onChatKeyUp(objEvent)
   {
      CLogger.trace("Game::onChatKeyUp: " + objEvent.ascii);
      var _loc5_ = objEvent.ascii - 48;
      var _loc3_ = this.chatMenu_arr[this.chatMenu_arr.length - 1];
      var _loc4_ = _loc3_.phrasesKey_arr[_loc5_];
      CLogger.trace("Game::onChatKeyUp: xml=" + _loc4_ + " block=" + this.block_bln);
      if(_loc4_ == null || this.block_bln)
      {
         return undefined;
      }
      if(_loc5_ == 0)
      {
         this.delMenuPopUp(_loc3_.id);
         return undefined;
      }
      _loc3_.onSelectLine(_loc5_);
      if(_loc4_.childNodes.length > 1)
      {
         this.addMenuPopUp(_loc3_.id + 1,_loc4_);
      }
      else
      {
         this.block_bln = true;
         this.sendChatMsg(String(_loc4_.attributes.txt).toUpperCase());
         _global.setTimeout(this,"delMenuPopUp",500,_loc3_.id);
      }
   }
   function changeMoney(__num)
   {
      this.user_cls.changeBalance(__num,"coins");
   }
   function getMoney(Void)
   {
      return this.user_cls.getBalance("coins");
   }
   function initScroll(Void)
   {
      this.slider_mc = this._parent.help_mc.slider_mc;
      this.sliderBg_mc = this._parent.help_mc.sliderBg_mc;
      this.slider_mc._visible = false;
      this.sliderBg_mc._visible = false;
      this.s_x = this.slider_mc._x;
      this.min_y = 438;
      this.max_y = 163;
      this.length = this.min_y - this.max_y;
      this.slider_mc.onPress = utils.delegate.DelegateX.create(this,this.onSliderPress);
      this.slider_mc.onRelease = utils.delegate.DelegateX.create(this,this.onSliderRelease);
      this.slider_mc.onReleaseOutside = utils.delegate.DelegateX.create(this,this.onSliderRelease);
   }
   function onSliderPress(Void)
   {
      this.slider_mc.startDrag(false,this.s_x,this.min_y,this.s_x,this.max_y);
      this.onMouseMove = utils.delegate.DelegateX.create(this,this.onSliderMove);
   }
   function onSliderMove(Void)
   {
      var _loc3_ = this.length / (this._parent.help_mc.help_txt.maxscroll - 1);
      var _loc2_ = Math.abs(this.min_y - this.length - this.slider_mc._y);
      this._parent.help_mc.help_txt.scroll = Math.round(_loc2_ / _loc3_) + 1;
   }
   function onSliderRelease(Void)
   {
      this.slider_mc.stopDrag();
      delete this.onMouseMove;
   }
}
