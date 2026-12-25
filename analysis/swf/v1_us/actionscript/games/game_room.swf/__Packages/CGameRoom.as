class CGameRoom extends MovieClip
{
   var PATH_GAME;
   var PATH_ZONE;
   var bg_mc;
   var bittyStartNode;
   var bitty_mc;
   var container_mc;
   var fg_mc;
   var gameId;
   var grid_mc;
   var mask_mc;
   var message_cl;
   var music_mc;
   var objDataSet;
   var onEnterFrame;
   var owner;
   var podium_mc;
   var root;
   var sId;
   var sZone;
   var screen;
   var seller_mc;
   var storeId;
   var xmlAccess;
   var xmlData;
   var xmlGame;
   var xmlStore;
   var sType = "game_room";
   var name = "Game Room";
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var access_array = new Array();
   var BG_DEPTH = 150;
   var FG_DEPTH = 500000;
   var GRID_DEPTH = 200;
   var nBotsQnt = 0;
   var bots_array = new Array();
   var BITTY_DEPTH = 500;
   var isActive = true;
   var soundsFX_array = new Array();
   function CGameRoom()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.message_cl = this.root.MsgMng;
      this.PATH_ZONE = utils.storages.CStaticStorage != undefined ? String(utils.storages.CStaticStorage.getData("PATH_ZONE","")) : "";
      this.PATH_GAME = utils.storages.CStaticStorage != undefined ? String(utils.storages.CStaticStorage.getData("PATH_GAME","")) : "";
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.bitty_mc.isVisible = this.isActive;
      this.activateBots(this.isActive);
      if(this.isActive == true)
      {
         this.music_mc.startMusic();
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function setData(__data, __access)
   {
      this.xmlData = __data;
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      this.name = this.xmlData.attributes.name;
      this.setAccess(__access);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_,"bgurl","");
      var _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_,"fgurl","");
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_,"pdurl","");
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"grid",true);
      this.createGrid(_loc7_);
      this.loadLayout(_loc9_,_loc6_,_loc8_);
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"game",true);
      this.gameId = utils.xml.CXMLUtils.getAttributeAsNumber(_loc10_,"id",0);
      if(this.gameId > 0)
      {
         this.xmlGame = this.objDataSet.getGameData(String(this.gameId));
      }
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"store",true);
      this.storeId = utils.xml.CXMLUtils.getAttributeAsNumber(_loc11_,"id",0);
      if(this.storeId > 0)
      {
         this.xmlStore = this.objDataSet.getStoreData(String(this.storeId));
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc5_.attributes.x),y:parseInt(_loc5_.attributes.y)};
      var _loc4_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         _loc4_ = this.objDataSet.getMusicData(this.sType);
         if(_loc4_ != undefined)
         {
            this.music_mc.init(_loc4_.url);
         }
         this.nBotsQnt = 3 + Math.floor(Math.random() * 2);
         this.initBots(this.nBotsQnt);
      }
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this.loadSeller();
      this._parent.initialized();
      _global.setTimeout(this,"showStoreBtn",1000);
   }
   function initHint(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      this.owner.door_btn.addHint(_loc2_);
      var _loc3_ = this.message_cl.getMsgById("game_" + this.gameId);
      this.owner.game_btn.addHint(_loc3_);
      var _loc4_ = this.message_cl.getMsgById("mart_" + this.storeId);
      this.owner.store_btn.addHint(_loc4_);
   }
   function onShowRoom(__owner)
   {
      this.owner = __owner;
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
      this.initHint();
   }
   function showStoreBtn(Void)
   {
      this._parent.store_btn._visible = this.storeId != 0;
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return this.grid_mc;
   }
   function loadLayout(__bgurl, __fgurl, __pdurl)
   {
      if(__bgurl != undefined && __bgurl != "")
      {
         if(this.bg_mc == undefined)
         {
            this.bg_mc = this.createEmptyMovieClip("bg_mc",this.BG_DEPTH);
         }
         if(this.bg_mc.container_mc == undefined)
         {
            this.bg_mc.createEmptyMovieClip("container_mc",1);
         }
         else
         {
            this.bg_mc.container_mc.unloadMovie();
         }
         this.bg_mc.container_mc.loadMovie(this.PATH_GAME + __bgurl);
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
      if(__fgurl != undefined && __fgurl != "")
      {
         if(this.fg_mc == undefined)
         {
            this.fg_mc = this.createEmptyMovieClip("fg_mc",this.FG_DEPTH);
         }
         if(this.fg_mc.container_mc == undefined)
         {
            this.fg_mc.createEmptyMovieClip("container_mc",1);
         }
         else
         {
            this.fg_mc.container_mc.unloadMovie();
         }
         this.fg_mc.container_mc.loadMovie(this.PATH_GAME + __fgurl);
      }
      var _loc2_;
      var _loc6_;
      if(__pdurl != undefined && __pdurl != "")
      {
         if(this.podium_mc == undefined)
         {
            this.podium_mc = this.createEmptyMovieClip("podium_mc",this.FG_DEPTH - 1);
         }
         if(this.podium_mc.container_mc == undefined)
         {
            this.podium_mc.createEmptyMovieClip("container_mc",1);
         }
         else
         {
            this.podium_mc.container_mc.unloadMovie();
         }
         this.podium_mc.container_mc.loadMovie(this.PATH_GAME + __pdurl);
         this.podium_mc.container_mc._x = -250;
         this.podium_mc.container_mc._y = -73;
         _loc2_ = {x:396,y:351};
         this.localToGlobal(_loc2_);
         _loc6_ = this.grid_mc.getNodeAtCrd(_loc2_);
         this.grid_mc.moveToNode(this.podium_mc,_loc6_);
      }
   }
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == undefined)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
         this.bitty_mc._x = this.bitty_mc._y = 100;
      }
   }
   function loadSeller(Void)
   {
      if(this.sId == "city_museum")
      {
         return undefined;
      }
      var _loc2_;
      var _loc3_;
      var _loc4_;
      if(this.seller_mc == null)
      {
         _loc2_ = 0;
         while(_loc2_ < this.access_array.length)
         {
            _loc3_ = this.objDataSet.getBittyData(this.access_array[_loc2_]);
            if(_loc3_.rarity == "0")
            {
               _loc4_ = _loc3_;
               break;
            }
            _loc2_ = _loc2_ + 1;
         }
         if(_loc4_ == null)
         {
            return undefined;
         }
         this.attachMovie("bot_mc","seller_mc",this.BITTY_DEPTH + 100,{data:_loc4_});
         this.seller_mc._x = 665;
         this.seller_mc._y = 255;
         this.seller_mc.isWalker = false;
         this.seller_mc.addAction({name:"rotateTo",arg:"stop"});
         this.mask_mc = this.attachMovie("mask_mc","mask_mc",this.BITTY_DEPTH + 110);
         this.mask_mc._x = 594;
         this.mask_mc._y = 162;
         this.seller_mc.setMask(this.mask_mc);
      }
   }
   function createGrid(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.grid_mc.removeMovieClip();
      this.grid_mc = this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:__data});
      this.grid_mc._btn.useHandCursor = false;
      this.setPressGridFuntion();
      return this.grid_mc;
   }
   function setPressGridFuntion(Void)
   {
      this.grid_mc._btn.onRelease = function()
      {
         var _loc2_ = {x:this._xmouse,y:this._ymouse};
         this.localToGlobal(_loc2_);
         var _loc3_ = this._parent.getNodeAtCrd(_loc2_);
         if(this._parent.isNodeFree(_loc3_) == true)
         {
            this._parent._parent.bitty_mc.walkToNode(_loc3_);
         }
      };
   }
   function setAccess(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      this.xmlAccess = __data;
      this.access_array = new Array();
      var _loc4_ = __data.childNodes.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.access_array.push(__data.childNodes[_loc2_].attributes.type);
         _loc2_ = _loc2_ + 1;
      }
   }
   function getAccess(Void)
   {
      return this.xmlAccess;
   }
   function checkAccess(__id)
   {
      if(__id == undefined || __id == "")
      {
         return false;
      }
      var _loc4_ = this.access_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.access_array[_loc2_] == __id)
         {
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
      return false;
   }
   function clickOnDoor(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"leaveRoom",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.leaveRoom();
      }
   }
   function clickOnGame(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openGame",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openGame();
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
      CLogger.trace("GameRoom::openStore: ");
      this.bitty_mc.addAction({name:"rotateTo",arg:"right_up"});
      this.root.screenMng_mc.openStore(String(this.storeId),this.xmlStore,this.xmlAccess,this.sZone,false);
   }
   function openGame(Void)
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.root.screenMng_mc.openGame(String(this.gameId),this.xmlGame,this.xmlAccess,this.sZone);
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function runEvent(__ev)
   {
      CLogger.trace("GameRoom::runEvent: " + __ev);
      if(__ev == undefined)
      {
         return undefined;
      }
      var _loc2_ = __ev.owner[__ev.method];
      _loc2_.apply(__ev.owner,__ev.arg);
   }
   function initBots(__n)
   {
      if(__n == undefined || __n == 0)
      {
         return undefined;
      }
      var _loc8_ = {x:this.grid_mc._x,y:this.grid_mc._y};
      var _loc9_ = {x:this.grid_mc._x + this.grid_mc.width,y:this.grid_mc._y + this.grid_mc.height};
      var _loc6_ = 0;
      var _loc7_;
      var _loc2_;
      var _loc3_;
      var _loc4_;
      var _loc5_;
      while(_loc6_ < __n)
      {
         _loc7_ = this.getRandomBot();
         _loc3_ = this.attachMovie("bot_mc","bot" + _loc6_ + "_mc",this.BITTY_DEPTH + _loc6_ + 1,{data:_loc7_});
         _loc4_ = 0;
         while(true)
         {
            _loc2_ = this.grid_mc.getRandomNode(_loc8_,_loc9_);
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
      var _loc4_ = this.access_array.length;
      var _loc3_;
      var _loc2_;
      if(_loc4_ <= 1)
      {
         _loc3_ = this.objDataSet.getBittyData(this.access_array[_loc4_ - 1]);
      }
      else
      {
         while(true)
         {
            _loc2_ = Math.floor(Math.random() * _loc4_);
            _loc3_ = this.objDataSet.getBittyData(this.access_array[_loc2_]);
            if(_loc3_.mega == false)
            {
               break;
            }
         }
      }
      return _loc3_;
   }
   function activateBots(__flag)
   {
      var _loc4_ = this.bots_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.bots_array[_loc2_].setActive(__flag);
         this.bots_array[_loc2_].isVisible = __flag;
         _loc2_ = _loc2_ + 1;
      }
      if(this.seller_mc != null)
      {
         this.seller_mc.setActive(__flag);
         this.seller_mc.isVisible = __flag;
      }
   }
   function addSFXSound(__snd)
   {
      this.soundsFX_array.push(__snd);
   }
   function setSoundFXVolume(__n)
   {
      var _loc3_ = this.soundsFX_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.soundsFX_array[_loc2_] != null)
         {
            this.soundsFX_array[_loc2_].setVolume(__n);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
