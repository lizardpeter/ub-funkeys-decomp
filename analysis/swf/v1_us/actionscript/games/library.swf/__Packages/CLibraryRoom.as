class CLibraryRoom extends MovieClip
{
   var PATH_GAME;
   var bittyStartNode;
   var bitty_mc;
   var book_mc;
   var grid_mc;
   var isActive;
   var message_cl;
   var music_mc;
   var objDataSet;
   var podium_mc;
   var root;
   var sId;
   var sZone;
   var screen;
   var xmlAccess;
   var xmlData;
   var sType = "game_room";
   var name = "Library";
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var access_array = new Array();
   var GRID_DEPTH = 200;
   var nBotsQnt = 0;
   var bots_array = new Array();
   var BITTY_DEPTH = 500;
   var soundsFX_array = new Array();
   function CLibraryRoom()
   {
      super();
      this.screen = this._parent._parent;
      this.root = this.screen._parent._parent;
      this.message_cl = this.root.MsgMng;
      if(utils.storages.CStaticStorage == undefined)
      {
         this.PATH_GAME = "";
      }
      else
      {
         this.PATH_GAME = String(utils.storages.CStaticStorage.getData("PATH_GAME",""));
      }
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
      this.setAccess(__access);
      this.name = this.xmlData.attributes.name;
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"grid",true);
      this.createGrid(_loc5_);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.loadLayout();
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      var _loc2_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         _loc2_ = this.objDataSet.getMusicData("game_room");
         if(_loc2_ != undefined)
         {
            this.music_mc.init(_loc2_.url);
         }
         this.nBotsQnt = this.randRange(5,8);
         this.initBots(this.nBotsQnt);
      }
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this._parent.initialized();
   }
   function initHint(Void)
   {
      var _loc3_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      this._parent.door_btn.addHint(_loc3_);
      var _loc2_ = this.message_cl.getMsgById("lb_book");
      this._parent.book_btn.addHint(_loc2_);
   }
   function onShowRoom(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
      this.initHint();
   }
   function getData(Void)
   {
      return this.xmlData;
   }
   function getGrid(Void)
   {
      return this.grid_mc;
   }
   function loadLayout()
   {
      this._parent.onMapLoad();
      var _loc4_ = {x:this.podium_mc._x,y:this.podium_mc._y};
      this.localToGlobal(_loc4_);
      var _loc5_ = this.grid_mc.getNodeAtCrd(_loc4_);
      this.grid_mc.moveToNode(this.podium_mc,_loc5_);
      _loc4_ = {x:this.book_mc._x,y:this.book_mc._y};
      this.localToGlobal(_loc4_);
      _loc5_ = this.grid_mc.getNodeAtCrd(_loc4_);
      this.grid_mc.moveToNode(this.book_mc,_loc5_);
      var _loc2_;
      var _loc3_ = 1;
      while(_loc3_ < 4)
      {
         _loc2_ = this["lamp" + _loc3_ + "_mc"];
         if(_loc2_ != undefined)
         {
            _loc4_ = {x:_loc2_._x,y:_loc2_._y};
            this.localToGlobal(_loc4_);
            _loc5_ = this.grid_mc.getNodeAtCrd(_loc4_);
            this.grid_mc.moveToNode(_loc2_,_loc5_);
         }
         _loc3_ = _loc3_ + 1;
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
   function clickOnBook(__crd)
   {
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openBook",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openBook();
      }
   }
   function openBook()
   {
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
      this._parent.info_mc.showWindow();
      this.root.popupMng_mc.playPopUpSFX();
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function runEvent(__ev)
   {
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
      var _loc3_;
      var _loc2_;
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
                  this.bots_array.push(_loc3_);
                  _loc3_.walking();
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
         if(__flag == true)
         {
            this.bots_array[_loc2_].walking();
         }
         else
         {
            this.bots_array[_loc2_].stopWalking();
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function randRange(min, max)
   {
      var _loc1_ = Math.floor(Math.random() * (max - min + 1)) + min;
      return _loc1_;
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
