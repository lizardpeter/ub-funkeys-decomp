class rooms.CLabsRoom extends CWalkScreen
{
   var PATH_MISC;
   var _DataMng;
   var _parent;
   var awardItem;
   var bittyStartNode;
   var bitty_mc;
   var book_mc;
   var createGrid;
   var grid_mc;
   var isActive;
   var loadBittyByte;
   var loading_array;
   var localToGlobal;
   var message_cl;
   var music_mc;
   var onEnterFrame;
   var onEnterScreen;
   var podium_mc;
   var root;
   var sId;
   var sType;
   var sZone;
   var screen;
   var setAccess;
   var xmlData;
   var VERSION = "4.0.01";
   function CLabsRoom()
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
      CLogger.trace("LabsRoom::setData: " + this._parent.sZone + " " + this.sZone);
      this.xmlData = __data;
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      if(__access == null)
      {
         __access = this._DataMng.getZoneData(this.sZone)._xAccess;
      }
      this.setAccess(__access);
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
         this.onEnterScreen();
         _global.setTimeout(this._parent,"initialized",1000);
         delete this.onEnterFrame;
      }
   }
   function initHint(Void)
   {
      CLogger.trace("LabsRoom::initHint: " + this.sZone);
      var _loc3_;
      var _loc4_;
      if(this.sZone != "rib")
      {
         _loc3_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      }
      else
      {
         _loc4_ = utils.storages.CStaticStorage.setData("LOC") != null ? "" : "THE ";
         _loc3_ = this.message_cl.getMsgById("leave_room",[_loc4_ + this.message_cl.getMsgById("hall_" + this.sZone)]);
      }
      this._parent.door_btn.addHint(_loc3_);
      var _loc2_ = this.message_cl.getMsgById("dis_biobook_over");
      this._parent.book_btn.addHint(_loc2_);
      var _loc5_ = this.message_cl.getMsgById("dis_blueprints_over");
      this._parent.blueprints_btn.addHint(_loc5_);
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
   function loadLayout()
   {
      this._parent.onMapLoad();
      var _loc2_ = {x:this.podium_mc._x,y:this.podium_mc._y};
      this.localToGlobal(_loc2_);
      var _loc3_ = this.grid_mc.getNodeAtCrd(_loc2_);
      this.grid_mc.moveToNode(this.podium_mc,_loc3_);
      _loc2_ = {x:this.book_mc._x,y:this.book_mc._y};
      this.localToGlobal(_loc2_);
      _loc3_ = this.grid_mc.getNodeAtCrd(_loc2_);
      this.grid_mc.moveToNode(this.book_mc,_loc3_);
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
   function clickOnBioBook(__crd)
   {
      var _loc3_ = this.message_cl.getMsgById("dis_biobook_click");
      if(_loc3_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc3_);
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openBioBook",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openBioBook();
      }
   }
   function openBioBook()
   {
      CLogger.trace("LabsRoom::openBioBook: ");
      this.bitty_mc.addAction({name:"rotateTo",arg:"right_up"});
      this._parent.biobook_mc.loadMovie(this.PATH_MISC + "biobook.swf");
      this.root.popupMng_mc.playPopUpSFX();
   }
   function closeBioBook()
   {
      CLogger.trace("LabsRoom::closeBioBook: ");
      this._parent.biobook_mc.unloadMovie();
   }
   function clickOnBlueprints(__crd)
   {
      var _loc3_ = this.message_cl.getMsgById("dis_blueprints_click");
      if(_loc3_ != null)
      {
         this.root.toolBar_mc.showMessage(_loc3_);
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openBlueprints",arg:[]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openBlueprints();
      }
   }
   function openBlueprints()
   {
      CLogger.trace("LabsRoom::openBlueprints: ");
      this.bitty_mc.addAction({name:"rotateTo",arg:"left_up"});
      this.root.popupMng_mc.openPopup("blueprints"," ",0);
      this.root.popupMng_mc.playPopUpSFX();
   }
   function closeBlueprints()
   {
      CLogger.trace("LabsRoom::closeBlueprints: ");
      this._parent.blueprints_mc.unloadMovie();
   }
   function leaveRoom(Void)
   {
      CLogger.trace("LabsRoom::leaveRoom: ");
      this.root.screenMng_mc.closeScreen(this.screen);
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
