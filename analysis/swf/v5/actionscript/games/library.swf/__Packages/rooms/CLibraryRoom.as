class rooms.CLibraryRoom extends CWalkScreen
{
   var BITTY_DEPTH;
   var PATH_GAME;
   var _DataMng;
   var _parent;
   var access_array;
   var attachMovie;
   var awardItem;
   var bittyStartNode;
   var bitty_mc;
   var book_mc;
   var bots_array;
   var createGrid;
   var grid_mc;
   var isActive;
   var loadBittyByte;
   var loading_array;
   var localToGlobal;
   var message_cl;
   var music_mc;
   var nBotsQnt;
   var oParams;
   var onEnterFrame;
   var onEnterScreen;
   var podium_mc;
   var randRange;
   var root;
   var sId;
   var sType;
   var sZone;
   var screen;
   var setAccess;
   var xmlData;
   var VERSION = "4.0.01";
   function CLibraryRoom()
   {
      super();
      this.sType = "game_room";
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      this.activateBots(this.isActive);
      if(this.isActive)
      {
         this.music_mc.startMusic();
      }
      else
      {
         this.music_mc.setVolume(0);
      }
   }
   function setData(__data)
   {
      CLogger.trace("LibraryRoom::setData: " + this.oParams.oData._xAccess);
      this.xmlData = __data;
      this.sId = this.oParams.id;
      this.sZone = this.oParams.zoneid;
      this.setAccess(this.oParams.oData._xAccess != null ? this.oParams.oData._xAccess : this._DataMng.getZoneData(this.sZone)._xAccess);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"grid",true);
      this.createGrid(_loc5_);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.loadLayout();
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      this.grid_mc.startTracePaths(new Array(this.bittyStartNode));
      var _loc2_;
      if(!Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
      {
         _loc2_ = this._DataMng.getMusicData("game_room");
         if(_loc2_ != null)
         {
            this.music_mc.init(_loc2_.url);
         }
         this.nBotsQnt = this.randRange(4,6);
      }
      this.onEnterFrame = this.checkLoading;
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
         this.onEnterScreen();
         _global.setTimeout(this._parent,"initialized",1000);
         delete this.onEnterFrame;
      }
   }
   function initHint(Void)
   {
      var _loc3_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      this._parent.door_btn.addHint(_loc3_);
      var _loc2_ = this.message_cl.getMsgById("lb_book");
      this._parent.book_btn.addHint(_loc2_);
   }
   function onShowScreen(Void)
   {
      var _loc2_ = this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]);
      if(_loc2_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc2_);
      }
      this.initHint();
   }
   function loadLayout(Void)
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
      var _loc3_ = 1;
      var _loc2_;
      while(_loc3_ < 4)
      {
         _loc2_ = this["lamp" + _loc3_ + "_mc"];
         if(_loc2_ != null)
         {
            _loc4_ = {x:_loc2_._x,y:_loc2_._y};
            this.localToGlobal(_loc4_);
            _loc5_ = this.grid_mc.getNodeAtCrd(_loc4_);
            this.grid_mc.moveToNode(_loc2_,_loc5_);
         }
         _loc3_ = _loc3_ + 1;
      }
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
      this._parent.codex_mc.loadMovie(this.PATH_GAME + "codex.swf");
      this.root.popupMng_mc.playPopUpSFX();
   }
   function closeBook()
   {
      this._parent.codex_mc.unloadMovie();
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
      CLogger.trace("LibraryRoom::getRandomBot: " + this.access_array.length);
      var _loc4_ = this.access_array.slice();
      var _loc5_ = _loc4_.length;
      var _loc3_;
      var _loc2_;
      while(_loc5_ > 0)
      {
         _loc3_ = Math.floor(Math.random() * _loc5_);
         _loc2_ = this._DataMng.getFunkeyData(_loc4_[_loc3_]);
         if(!_loc2_.mega && Number(_loc2_.series) != 2.5 && _loc2_.special == "0")
         {
            return _loc2_;
         }
         _loc4_.splice(_loc3_,1);
         _loc5_ = _loc4_.length;
      }
      return null;
   }
   function activateBots(__flag)
   {
      var _loc4_ = this.bots_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.bots_array[_loc2_].setActive(__flag);
         this.bots_array[_loc2_].isVisible = __flag;
         if(__flag)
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
