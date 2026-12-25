class CGame extends MovieClip
{
   var PATH_GAME;
   var PATH_ITEMS;
   var PATH_MISC;
   var click_sfx;
   var container_mc;
   var event_arr;
   var music_mc;
   var objDataSet;
   var onEnterFrame;
   var popupMng_mc;
   var popup_sfx;
   var root;
   var sGameId;
   var sGameName;
   var sId;
   var sZone;
   var savedFunkey_obj;
   var screen;
   var user_cls;
   var xmlData;
   var CONTAINER_DEPTH = 100;
   var screenWidth = 800;
   var screenHeight = 600;
   var sGameURL = "";
   var conversion_array = new Array();
   var isFirstRun = true;
   var nScore = 0;
   var bGameStarted = false;
   var bMouseState = true;
   var MUSIC_DEPTH = 50;
   var isActive = true;
   function CGame()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.user_cls = this.root.User;
      this.popupMng_mc = this.root.popupMng_mc;
      if(utils.storages.CStaticStorage == undefined)
      {
         this.PATH_GAME = "";
         this.PATH_MISC = "";
         this.PATH_ITEMS = "";
      }
      else
      {
         this.PATH_GAME = String(utils.storages.CStaticStorage.getData("PATH_GAME",""));
         this.PATH_MISC = String(utils.storages.CStaticStorage.getData("PATH_MISC",""));
         this.PATH_ITEMS = String(utils.storages.CStaticStorage.getData("PATH_ITEMS",""));
      }
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setData(__data)
   {
      this.xmlData = __data;
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      this.sGameName = this.getMessage("game_" + this.sId);
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.savedFunkey_obj = this.objDataSet.getBittyData(String(this.root.User.getBittyByte().id));
      this.sGameId = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"id","");
      this.sGameURL = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData,"url","");
      if(this.user_cls.findShard(this.sZone,this.sGameId) == null)
      {
         this.isFirstRun = true;
         this.user_cls.saveGameScore(this.sZone,this.sGameId,0);
      }
      else
      {
         this.isFirstRun = false;
      }
      this._parent.leave_btn.enabled = false;
      var _loc8_ = "";
      this.conversion_array = new Array();
      var _loc9_ = this.xmlData.childNodes.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc7_;
      while(_loc3_ < _loc9_)
      {
         _loc2_ = this.xmlData.childNodes[_loc3_];
         _loc4_ = _loc2_.nodeName.toLowerCase();
         _loc7_ = parseInt(_loc2_.attributes.points);
         _loc7_ = !isNaN(_loc7_) ? _loc7_ : 0;
         if(_loc4_ == "help")
         {
            _loc8_ = _loc2_.firstChild.nodeValue;
         }
         else
         {
            this.conversion_array.push({name:_loc4_,points:_loc7_,data:_loc2_});
         }
         _loc3_ = _loc3_ + 1;
      }
      this.conversion_array.sortOn("points",Array.DESCENDING | Array.NUMERIC);
      this._parent.help_mc.help_txt.text = _loc8_ + "\n";
      this._parent.help_mc._sb._visible = this._parent.help_mc.help_txt.maxscroll > 1;
      var _loc11_ = this.root.MsgMng.getMsgById("howto_game");
      if(_loc11_ != undefined)
      {
         this._parent.help_mc.howto_txt.text = _loc11_;
      }
      var _loc10_ = this.objDataSet.getMusicData("game_" + this.sGameId);
      if(_loc10_ != undefined)
      {
         this.music_mc.init(_loc10_.url);
      }
      this.initSounds();
      this.loadGame(2500);
      this._parent.initialized();
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function initSounds(Void)
   {
      this.attachMovie("soundfx_mc","click_sfx",this.getNextHighestDepth());
      this.click_sfx.init("click");
      this.attachMovie("soundfx_mc","popup_sfx",this.getNextHighestDepth());
      this.popup_sfx.init("pop_up");
   }
   function setActive(__flag)
   {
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
      CLogger.trace("CGame::loadGame: " + this.PATH_GAME + this.sGameURL);
      if(this.sGameURL == null || this.PATH_GAME == null)
      {
         return undefined;
      }
      if(__timeout > 0)
      {
         this.screen.showLoadMessage(this._parent.loading_mc.load_txt,"play_game",["game_" + this.sId]);
      }
      this._parent.loading_mc._visible = true;
      if(this.isFirstRun == true)
      {
         _global.setTimeout(this,"showHelp",__timeout);
      }
      else
      {
         if(this.container_mc == null)
         {
            this.createEmptyMovieClip("container_mc",this.CONTAINER_DEPTH);
         }
         else
         {
            this.container_mc.unloadMovie();
         }
         _global.setTimeout(this.container_mc,"loadMovie",__timeout,this.PATH_GAME + this.sGameURL);
         this.onEnterFrame = function()
         {
            var _loc4_ = this.container_mc.getBytesLoaded();
            var _loc3_ = this.container_mc.getBytesTotal();
            if(_loc3_ > 0 && _loc4_ == _loc3_)
            {
               this.container_mc._lockroot = true;
               this.container_mc.globalSound.setVolume(this.user_cls.getSoundFXVolume());
               _global.setTimeout(this,"gameLoaded",50);
               delete this.onEnterFrame;
            }
         };
      }
   }
   function gameLoaded(Void)
   {
      CLogger.trace("CGame::gameLoaded: " + this.isFirstRun);
      this._parent.loading_mc._visible = false;
      this._parent.leave_btn.enabled = true;
   }
   function gameStart(Void)
   {
      CLogger.trace("CGame::gameStart: ");
      if(this.bGameStarted == true)
      {
         return undefined;
      }
      this.bGameStarted = true;
      this.setScore(0);
      this.root.cursor_mc.setActive(false);
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this._parent._parent._parent.gameStart();
      }
      else
      {
         this.container_mc.globalSound.setVolume(this.user_cls.getSoundFXVolume());
      }
      var _loc2_ = this.user_cls.getStats("game",{id:this.sGameId});
      if(_loc2_ == null)
      {
         this.user_cls.addStats("game",{id:this.sGameId,count:1});
      }
      else
      {
         this.user_cls.updateStats("game",{id:this.sGameId,count:parseInt(_loc2_.attributes.count) + 1});
      }
   }
   function setScore(__n)
   {
      CLogger.trace("CGame::setScore: |" + __n + "|");
      if(this.bGameStarted == false)
      {
         return undefined;
      }
      var _loc2_ = Number(__n);
      this.nScore = !(__n == null || isNaN(_loc2_)) ? _loc2_ : 0;
   }
   function showHelp(Void)
   {
      CLogger.trace("CGame::showHelp: " + this.isFirstRun);
      this.popup_sfx.playSound(1);
      this._parent.help_mc._visible = true;
      if(this.isFirstRun == true)
      {
         this._parent.loading_mc.load_txt.text = "";
      }
      else
      {
         this.container_mc.gamePause(true);
      }
   }
   function hideHelp(Void)
   {
      CLogger.trace("CGame::hideHelp: " + this.isFirstRun);
      this._parent.help_mc._visible = false;
      if(this.isFirstRun == true)
      {
         this.isFirstRun = false;
         this.loadGame(0);
      }
      else
      {
         this.container_mc.gamePause(false);
      }
   }
   function awardCoins(__n)
   {
      CLogger.trace("CGame::awardCoins:  " + __n);
      var _loc2_ = 0;
      while(_loc2_ < this.event_arr.length)
      {
         if(this.event_arr[_loc2_].ord == 6)
         {
            this.event_arr[_loc2_].obj.c = __n;
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function awardTrophy(__id)
   {
      var _loc3_ = this.user_cls.findTrophy(__id);
      var _loc2_;
      if(_loc3_ == null)
      {
         _loc2_ = this.objDataSet.getTrophyData(__id);
         if(_loc2_ != null)
         {
            this.event_arr.push({ord:2,obj:_loc2_});
         }
      }
   }
   function awardShard(Void)
   {
      CLogger.trace("CGame::awardShard: " + this.sZone);
      if(this.user_cls.hasShard(this.sZone,this.sGameId) == true)
      {
         return undefined;
      }
      var _loc2_ = this.objDataSet.getGemData(this.sZone);
      if(_loc2_ != null)
      {
         this.event_arr.push({ord:5,obj:_loc2_});
      }
   }
   function awardItem(__id)
   {
      CLogger.trace("CGame::awardItem: " + __id);
      var _loc2_ = this.objDataSet.getStaffData(__id);
      if(_loc2_ != undefined)
      {
         this.event_arr.push({ord:4,obj:_loc2_});
      }
   }
   function unlockGameRoom(__id)
   {
      var _loc2_;
      if(this.user_cls.findGame(this.sGameId) == null)
      {
         _loc2_ = this.objDataSet.getStaffData(__id);
         this.event_arr.push({ord:3,obj:_loc2_});
      }
   }
   function getSFXVolume(Void)
   {
      return this.user_cls.getSoundFXVolume();
   }
   function gameOver(__n)
   {
      CLogger.trace("CGame::gameOver: |" + __n + "|");
      if(this.bGameStarted == false)
      {
         return undefined;
      }
      this._parent.leave_btn.enabled = false;
      if(__n != null)
      {
         this.setScore(__n);
      }
      this.container_mc.gamePause(true);
      this._parent.help_mc._visible = false;
      this.root.cursor_mc.setActive(true);
      this.event_arr = new Array();
      this.event_arr.push({ord:6,obj:{s:this.nScore,c:0}});
      this.conversion(this.nScore);
      this.popup_sfx.playSound(1);
      this._parent.gameOver_mc.init(this.event_arr);
      this.bGameStarted = false;
   }
   function conversion(__n)
   {
      CLogger.trace("CGame::conversion: " + __n);
      var _loc6_ = this.user_cls.saveGameScore(this.sZone,this.sGameId,__n);
      var _loc7_ = false;
      var _loc8_ = this.conversion_array.length;
      var _loc2_ = 0;
      var _loc5_;
      var _loc4_;
      var _loc3_;
      while(_loc2_ < _loc8_)
      {
         if(this.conversion_array[_loc2_].name == "points-to-shard")
         {
            if(_loc6_ != null && _loc6_ >= this.conversion_array[_loc2_].points)
            {
               this.awardShard();
            }
         }
         else if(__n >= this.conversion_array[_loc2_].points)
         {
            switch(this.conversion_array[_loc2_].name)
            {
               case "points-to-gameroom":
                  this.unlockGameRoom(this.conversion_array[_loc2_].data.attributes.id);
                  break;
               case "points-to-trophy":
                  this.awardTrophy(this.conversion_array[_loc2_].data.attributes.id);
                  break;
               case "points-to-item":
                  this.awardItem(this.conversion_array[_loc2_].data.attributes.id);
                  break;
               case "points-to-coins":
                  if(_loc7_ == false)
                  {
                     _loc5_ = parseInt(this.conversion_array[_loc2_].data.attributes.coins);
                     _loc4_ = !isNaN(_loc5_) ? _loc5_ : 0;
                     _loc3_ = parseInt(this.savedFunkey_obj.rarity);
                     _loc3_ = !isNaN(_loc3_) ? _loc3_ : 0;
                     _loc4_ = _loc3_ != 2 ? (_loc3_ != 1 ? _loc4_ : Math.floor(_loc4_ * 1.5)) : _loc4_ * 2;
                     this.awardCoins(_loc4_);
                     _loc7_ = true;
                  }
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function playAgain(Void)
   {
      this.setScore(0);
      this.container_mc.removeMovieClip();
      this.loadGame(2500);
      this._parent.gameOver_mc._visible = false;
   }
   function leaveGame(Void)
   {
      var _loc3_ = this.root.MsgMng.getMsgById("thanks_game");
      if(_loc3_ == null)
      {
         _loc3_ = "Thanks for playing!";
      }
      this.root.toolBar_mc.showMessage(_loc3_);
      _global.setTimeout(this.root.screenMng_mc,"closeScreen",100,this.screen);
      _global.setTimeout(this.root.cursor_mc,"setActive",150,true);
      if(utils.storages.CStaticStorage.getData("IS_EDITOR"))
      {
         this._parent._parent._parent.removeClipEditor();
      }
   }
   function getMessage(__id)
   {
      return this.root.MsgMng.getMsgById(__id);
   }
   function clickOnLeaveGame(Void)
   {
      this.click_sfx.playSound(1);
      this.popup_sfx.playSound(1);
      this._parent.popup_mc._visible = true;
      this.container_mc.gamePause(true);
      this.bMouseState = Boolean(Mouse.show());
   }
   function clickOnYes(Void)
   {
      this.click_sfx.playSound(1);
      this.leaveGame();
   }
   function clickOnNo(Void)
   {
      this.click_sfx.playSound(1);
      if(this.bMouseState == false)
      {
         Mouse.hide();
      }
      this.container_mc.gamePause(false);
   }
}
