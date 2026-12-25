class rooms.CGameRoom extends CWalkScreen
{
   var BITTY_DEPTH;
   var PATH_GAME;
   var _DataMng;
   var _oMartData;
   var _parent;
   var _sSpecial;
   var access_array;
   var activateBots;
   var attachMovie;
   var awardItem;
   var bg_mc;
   var bittyStartNode;
   var bitty_mc;
   var bots_array;
   var checkingDirtLevel;
   var container_mc;
   var createEmptyMovieClip;
   var createGrid;
   var fg_mc;
   var gameName_s;
   var games_array;
   var grid_mc;
   var isActive;
   var loadBittyByte;
   var loading_array;
   var localToGlobal;
   var mask_mc;
   var message_cl;
   var music_mc;
   var nBotsQnt;
   var oParams;
   var onEnterFrame;
   var onEnterScreen;
   var owner;
   var podium_mc;
   var popupMng_mc;
   var portalClosed;
   var root;
   var sGameType;
   var sId;
   var sType;
   var sZone;
   var screen;
   var seller_mc;
   var setAccess;
   var setSoundFXVolume;
   var storeId;
   var tach_array;
   var user_cls;
   var webAccessDenied;
   var xmlData;
   var VERSION = "4.0.03";
   var BG_DEPTH = 150;
   var FG_DEPTH = 500000;
   function CGameRoom()
   {
      super();
      this.sType = "game_room";
      this.games_array = new Array();
      this.gameName_s = "";
      this.tach_array = new Array("T0000001","T0000002","T0000003");
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.activateBots(this.isActive);
      var _loc2_;
      if(this.isActive)
      {
         this.music_mc.startMusic();
         this.startAnimation();
         _loc2_ = this.root.User.getMusicVolume();
         if(_loc2_ > 0)
         {
            this.setSoundFXVolume(_loc2_);
         }
      }
      else
      {
         this.music_mc.setVolume(0);
         this.stopAnimation();
         this.setSoundFXVolume(0);
      }
      if(this.checkSetActiveRoom(__flag))
      {
         this.setAnimationActiv(false);
      }
   }
   function setAnimationActiv(__bln)
   {
      this.activateBots(__bln);
      var _loc2_;
      if(__bln)
      {
         this.startAnimation();
         this.music_mc.startMusic();
         _loc2_ = this.root.User.getMusicVolume();
         if(_loc2_ > 0)
         {
            this.setSoundFXVolume(_loc2_);
         }
      }
      else
      {
         this.music_mc.setVolume(0);
         this.stopAnimation();
         this.setSoundFXVolume(0);
      }
   }
   function checkSetActiveRoom(__bln)
   {
      var _loc2_ = this.popupMng_mc.getPopupByType("ug_game");
      _loc2_.content_mc.code_mc.playBgMusic(__bln);
      return __bln && _loc2_ != null;
   }
   function setData(__data)
   {
      CLogger.trace("GameRoom::setData: ");
      this.xmlData = __data;
      this.sId = this.oParams.id;
      this.sZone = this.oParams.zoneid;
      this.sGameType = this.oParams.gametype;
      this._sSpecial = this.xmlData.attributes.sp != null ? this.xmlData.attributes.sp : "0";
      this.initSounds();
      this.setAccess(this.oParams.oData._xAccess != null ? this.oParams.oData._xAccess : this._DataMng.getZoneData(this.sZone)._xAccess);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc12_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_,"bgurl","");
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_,"fgurl","");
      var _loc11_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_,"pdurl","");
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(_loc5_,"grid",true);
      this.createGrid(_loc9_);
      this.loadLayout(_loc12_,_loc8_,_loc11_);
      this.games_array = new Array();
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < this.xmlData.childNodes.length)
      {
         if(this.xmlData.childNodes[_loc2_].nodeName.toLowerCase() == "game")
         {
            _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.xmlData.childNodes[_loc2_],"id","");
            _loc4_ = this.sGameType != "chat" ? this._DataMng.getGameData(_loc3_) : this._DataMng.getChatRoomData(_loc3_);
            this.games_array.push(_loc4_);
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"store",true);
      this.storeId = utils.xml.CXMLUtils.getAttributeAsNumber(_loc10_,"id",0);
      if(this.storeId > 0)
      {
         this._oMartData = this._DataMng.getMartData(String(this.storeId));
      }
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc7_.attributes.x),y:parseInt(_loc7_.attributes.y)};
      this.grid_mc.startTracePaths(new Array(this.bittyStartNode));
      var _loc6_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc6_ = this._DataMng.getMusicData(this.sType);
         if(_loc6_ != null)
         {
            this.music_mc.init(_loc6_.url);
         }
         this.nBotsQnt = 3 + Math.floor(Math.random() * 2);
      }
      this.onEnterFrame = this.checkLoading;
   }
   function initSounds(Void)
   {
      super.initSounds();
   }
   function checkLoading(Void)
   {
      var _loc5_ = this.loading_array.length;
      var _loc3_ = _loc5_ - 1;
      var _loc4_;
      while(_loc3_ >= 0)
      {
         _loc4_ = this.loading_array[_loc3_];
         if(_loc4_.container_mc.getBytesLoaded() == _loc4_.container_mc.getBytesTotal())
         {
            this.loading_array.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ - 1;
      }
      if(this.loading_array.length == 0 && this.grid_mc._bPathTraced)
      {
         this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
         this.initBots(this.nBotsQnt);
         this.loadSeller();
         this.onEnterScreen();
         _global.setTimeout(this._parent,"initialized",1000);
         delete this.onEnterFrame;
      }
   }
   function initHint(Void)
   {
      CLogger.trace("GameRoom::initHint: " + this.games_array.length);
      var _loc4_;
      var _loc5_;
      if(this.sZone != "rib")
      {
         _loc4_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      }
      else
      {
         _loc5_ = utils.storages.CStaticStorage.setData("LOC") != null ? "" : "THE ";
         _loc4_ = this.message_cl.getMsgById("leave_room",[_loc5_ + this.message_cl.getMsgById("hall_" + this.sZone)]);
      }
      this.owner.door_btn.addHint(_loc4_);
      var _loc3_ = "";
      var _loc2_ = 0;
      while(_loc2_ < this.games_array.length)
      {
         if(this.games_array[_loc2_].chat)
         {
            _loc3_ += this.message_cl.getMsgById("chat_" + this.games_array[_loc2_].id);
         }
         else
         {
            _loc3_ += this.message_cl.getMsgById("game_" + this.games_array[_loc2_].id);
         }
         _loc3_ += _loc2_ >= this.games_array.length - 1 ? "" : " & ";
         _loc2_ = _loc2_ + 1;
      }
      this.gameName_s = _loc3_;
      this.owner.game_btn.addHint(_loc3_);
      var _loc6_ = this.message_cl.getMsgById("mart_" + this.storeId);
      this.owner.store_btn.addHint(_loc6_);
   }
   function onShowScreen()
   {
      this.owner = this._parent;
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
      this.initHint();
      if(this.isActive)
      {
         this.setActive(this.isActive);
      }
   }
   function showStoreBtn(Void)
   {
      this._parent.store_btn._visible = this.storeId != 0;
   }
   function loadLayout(__bgurl, __fgurl, __pdurl)
   {
      if(__bgurl != null && __bgurl != "")
      {
         if(this.bg_mc == null)
         {
            this.bg_mc = this.createEmptyMovieClip("bg_mc",this.BG_DEPTH);
         }
         if(this.bg_mc.container_mc == null)
         {
            this.bg_mc.createEmptyMovieClip("container_mc",1);
         }
         this.bg_mc.container_mc.loadMovie(this.PATH_GAME + __bgurl);
         this.loading_array.push(this.bg_mc);
         if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == true)
         {
            this.bg_mc.onEnterFrame = function()
            {
               if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
               {
                  this._parent._parent.onMapLoad();
                  delete this.onEnterFrame;
               }
            };
         }
      }
      if(__fgurl != null && __fgurl != "")
      {
         if(this.fg_mc == null)
         {
            this.fg_mc = this.createEmptyMovieClip("fg_mc",this.FG_DEPTH);
         }
         if(this.fg_mc.container_mc == null)
         {
            this.fg_mc.createEmptyMovieClip("container_mc",1);
         }
         this.fg_mc.container_mc.loadMovie(this.PATH_GAME + __fgurl);
      }
      var _loc2_;
      var _loc5_;
      if(__pdurl != null && __pdurl != "")
      {
         if(this.podium_mc == null)
         {
            this.podium_mc = this.createEmptyMovieClip("podium_mc",this.FG_DEPTH - 1);
         }
         if(this.podium_mc.container_mc == null)
         {
            this.podium_mc.createEmptyMovieClip("container_mc",1);
         }
         this.podium_mc.container_mc.loadMovie(this.PATH_GAME + __pdurl);
         this.podium_mc.container_mc._x = -250;
         this.podium_mc.container_mc._y = -73;
         _loc2_ = {x:396,y:351};
         this.localToGlobal(_loc2_);
         _loc5_ = this.grid_mc.getNodeAtCrd(_loc2_);
         this.grid_mc.moveToNode(this.podium_mc,_loc5_);
      }
   }
   function loadSeller(Void)
   {
      if(this.storeId == 0 || this.seller_mc != null)
      {
         return undefined;
      }
      var _loc5_;
      var _loc4_;
      var _loc2_;
      var _loc3_;
      if(this.sZone == "racer" || this.sZone == "rib")
      {
         _loc5_ = Math.floor(Math.random() * this.tach_array.length);
         _loc4_ = this._DataMng.getFunkeyData(this.tach_array[_loc5_]);
      }
      else
      {
         _loc2_ = 0;
         while(_loc2_ < this.access_array.length)
         {
            _loc3_ = this._DataMng.getFunkeyData(this.access_array[_loc2_]);
            if(_loc3_.rarity == "0")
            {
               _loc4_ = _loc3_;
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      if(_loc4_ != null)
      {
         this.attachMovie("bot_mc","seller_mc",this.BITTY_DEPTH + 100,{data:_loc4_});
         this.seller_mc._x = 665;
         this.seller_mc._y = 255;
         this.seller_mc.isWalker = false;
         this.seller_mc.addAction({name:"rotateTo",arg:"stop"});
         this.mask_mc = this.attachMovie("mask_mc","mask_mc",this.BITTY_DEPTH + 110);
         this.mask_mc._x = 594;
         this.mask_mc._y = 162;
         this.seller_mc.setMask(this.mask_mc);
         this.bots_array.push(this.seller_mc);
      }
   }
   function clickOnDoor(__crd)
   {
      var _loc2_ = this.bittyStartNode;
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"leaveRoom",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.leaveRoom();
      }
   }
   function clickOnStore(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openStore",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openStore();
      }
   }
   function openStore(Void)
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"right_up"});
      if(this.checkingDirtLevel() == false)
      {
         return undefined;
      }
      this.root.screenMng_mc.openStore(String(this.storeId),this._oMartData.xmlData,this._oMartData.getAccess(),this.sZone,false);
   }
   function clickOnGame(__crd)
   {
      if(!this.bitty_mc.isActive)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openGame",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openGame();
      }
   }
   function getGameByAccess(funkID)
   {
      if(funkID == null)
      {
         return undefined;
      }
      var _loc3_ = this.games_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.games_array[_loc2_].checkAccess(funkID))
         {
            return this.games_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function openGame(Void)
   {
      CLogger.trace("GameRoom::openGame: ");
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      if(this.checkingDirtLevel() == false)
      {
         return undefined;
      }
      var _loc3_ = this.getGameByAccess(this.bitty_mc.data.id);
      var _loc2_ = this.getGameByAccess(this.user_cls._Trunk._oFamiliar.funkID);
      var _loc11_;
      var _loc8_;
      if(_loc3_ != null)
      {
         this.openingGame({room:_loc3_,jammer:null,familiar:null});
      }
      else if(_loc2_ != null)
      {
         this.openingGame({room:_loc2_,jammer:null,familiar:this.user_cls._Trunk._oFamiliar.funkID});
      }
      else if(this.user_cls._Trunk.hasJammer())
      {
         _loc11_ = {owner:this,method:"activateJammer",args:[{room:this.games_array[0],owner:this,method:"openingGame"}]};
         _loc8_ = {owner:this,method:"portalClosed",args:[this.gameName_s]};
         this.popupMng_mc.openSmartPopup("jammer",{msg:this.gameName_s,okEvent:_loc11_,closeEvent:_loc8_});
      }
      else
      {
         this.portalClosed(this.gameName_s);
      }
   }
   function openingGame(oParams)
   {
      CLogger.trace("GameRoom::openingGame: " + oParams.room.as3 + " | " + this.bitty_mc.isActive);
      var _loc4_;
      var _loc3_;
      if(oParams.room.chat)
      {
         if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
         {
            oParams.id = oParams.room.id;
            oParams.zoneid = this.sZone;
            oParams.roomid = this.sId;
            this.root.screenMng_mc.openNewScreen("chat",oParams);
            this.bitty_mc.removeJammer();
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else if(oParams.room.ug == "1")
      {
         if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
         {
            if(this.popupMng_mc.getPopupByType("ug_game") == null)
            {
               oParams.id = oParams.room.id;
               oParams.zoneid = oParams.zoneid;
               oParams.roomid = this.sId;
               _loc4_ = this.popupMng_mc.openSmartPopup("ug_game",oParams);
            }
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else if(oParams.room.mp == "1")
      {
         if(this.root.ArkOne != null && this.root.ArkOne.getUser().guest == "0" && this.root.ArkOne.getUser().logged)
         {
            if(this.popupMng_mc.getPopupByType("mpgame") == null)
            {
               _loc3_ = this.popupMng_mc.openMPGamePopup(oParams.room.id,"0",null,"start",oParams);
            }
         }
         else
         {
            this.webAccessDenied(oParams);
         }
      }
      else
      {
         oParams.id = oParams.room.id;
         oParams.zoneid = this.sZone;
         oParams.mode = "0";
         this.root.screenMng_mc.openNewScreen("game",oParams);
         this.bitty_mc.removeJammer();
      }
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function initBots(__n)
   {
      if(__n == null || __n == 0)
      {
         return undefined;
      }
      var _loc9_ = {x:this.grid_mc._x,y:this.grid_mc._y};
      var _loc10_ = {x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height};
      var _loc6_ = 0;
      var _loc7_;
      var _loc8_;
      var _loc3_;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      while(_loc6_ < __n)
      {
         if(this.sZone == "racer" || this.sZone == "rib")
         {
            _loc7_ = Math.floor(Math.random() * this.tach_array.length);
            _loc8_ = this._DataMng.getFunkeyData(this.tach_array[_loc7_]);
         }
         else
         {
            _loc8_ = this.getRandomBot();
         }
         _loc3_ = this.attachMovie("bot_mc","bot" + _loc6_ + "_mc",this.BITTY_DEPTH + _loc6_ + 1,{data:_loc8_});
         _loc4_ = 0;
         while(true)
         {
            _loc2_ = this.grid_mc.getRandomNode(_loc9_,_loc10_);
            if(!(_loc2_ == null || this.bittyStartNode.x == _loc2_.x && this.bittyStartNode.y == _loc2_.y))
            {
               _loc5_ = this.grid_mc.pathFinder.getPath(_loc2_,this.bittyStartNode);
               _loc4_ = _loc4_ + 1;
               if(_loc5_.length > 0)
               {
                  this.grid_mc.moveToNode(_loc3_,_loc2_);
                  _loc3_.walking();
                  this.bots_array.push(_loc3_);
                  break;
               }
               if(_loc4_ > 30)
               {
                  break;
               }
            }
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function getRandomBot(Void)
   {
      var _loc5_ = this.access_array.slice();
      var _loc4_ = _loc5_.length;
      var _loc3_;
      var _loc2_;
      while(_loc4_ > 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc4_);
         _loc2_ = this._DataMng.getFunkeyData(_loc5_[_loc3_]);
         if(!_loc2_.mega)
         {
            if(_loc2_.special == "0")
            {
               if(!(this.sZone != "racer" && this.sZone != "rib" && Number(_loc2_.series) == 2.5))
               {
                  return _loc2_;
               }
            }
            else if(_loc2_.special == this._sSpecial)
            {
               return _loc2_;
            }
         }
         _loc5_.splice(_loc3_,1);
         _loc4_ = _loc4_ - 1;
      }
      return null;
   }
   function startAnimation(Void)
   {
      this.bg_mc.container_mc.playIt();
      this.fg_mc.container_mc.playIt();
      this.podium_mc.container_mc.playIt();
   }
   function stopAnimation(Void)
   {
      this.bg_mc.container_mc.stopIt();
      this.fg_mc.container_mc.stopIt();
      this.podium_mc.container_mc.stopIt();
   }
   function activeObject(__obj)
   {
      var _loc0_;
      if((_loc0_ = __obj.kind) === "questItem")
      {
         this.awardItem(__obj.sid);
         __obj.removeMovieClip();
      }
   }
   function onCloseScreen(Void)
   {
      _global.setTimeout(this.root.QuestMng,"checkEvents",35,"enter");
   }
}
