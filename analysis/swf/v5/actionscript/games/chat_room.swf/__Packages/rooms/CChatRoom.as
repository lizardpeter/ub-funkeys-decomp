class rooms.CChatRoom extends CWalkScreen
{
   var BG_DEPTH;
   var ChatPluginMng;
   var FG_DEPTH;
   var ITEM_DEPTH;
   var MUSIC_DEPTH;
   var PATH_GAME;
   var _DataMng;
   var _parent;
   var attachMovie;
   var bg_mc;
   var bittyStartNode;
   var chatStatus;
   var createEmptyMovieClip;
   var createGrid;
   var fg_mc;
   var grid_mc;
   var helpTimeout;
   var hit_mc;
   var initSounds;
   var isActive;
   var loading_array;
   var message_cl;
   var music_mc;
   var oParams;
   var onEnterFrame;
   var onEnterScreen;
   var ready4chat;
   var room_screen_id;
   var room_type;
   var root;
   var sId;
   var sRoom;
   var sZone;
   var screen;
   var user_cls;
   var xmlData;
   var VERSION = "4.0.02";
   var CHATROOM_VERSION = "";
   function CChatRoom()
   {
      super();
      this.isActive = true;
      this.ready4chat = false;
      this.BG_DEPTH = 100;
      this.FG_DEPTH = 500000;
      this.ITEM_DEPTH = 800;
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
      this.chatStatus = this.root.toolBar_mc.chatMng_mc.getStatus();
      this.root.toolBar_mc.chatMng_mc.setStatus(3);
   }
   function setData(__data)
   {
      CLogger.trace("_CChatRoom::setData: " + __data);
      this.xmlData = __data;
      this.sId = this.oParams.id;
      this.sZone = this.oParams.zoneid;
      this.sRoom = this.oParams.roomid;
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"bgurl","");
      var _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"fgurl","");
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"pdurl","");
      var _loc6_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"grid",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc4_.attributes.x),y:parseInt(_loc4_.attributes.y)};
      this.createGrid(_loc6_);
      this.loadLayout(_loc8_,_loc5_,_loc7_);
      var _loc3_ = this._DataMng.getMusicData("chat");
      if(_loc3_ != null)
      {
         this.music_mc.init(_loc3_.url);
      }
      this.initSounds();
      this.room_type = this.xmlData.attributes.id.toString();
      this.room_screen_id = "c";
      this.grid_mc.startTracePaths([this.bittyStartNode]);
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
      var _loc6_;
      if(this.loading_array.length == 0 && this.grid_mc._bPathTraced)
      {
         this.fillRoom(utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true));
         _loc6_ = new Array();
         _loc6_[this.room_screen_id] = this;
         this.ready4chat = true;
         if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")))
         {
            _global.setTimeout(this,"initialized",1000);
         }
         else
         {
            this.ChatPluginMng = new CChatPluginMng(this,this.room_type,null,_loc6_);
         }
         delete this.onEnterFrame;
      }
   }
   function initialized(Void)
   {
      this._parent.initialized();
      var _loc3_ = this.user_cls.getChatRooms();
      if(_loc3_ == null || _loc3_.childNodes.length == 0)
      {
         this.helpTimeout = _global.setTimeout(this.root.popupMng_mc,"openChatHelpPopup",5000);
      }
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
   function fillRoom(__xml)
   {
      var _loc18_ = utils.xml.CXMLUtils.findChildByName(__xml,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc18_,"item",true);
      var _loc2_ = 0;
      var _loc4_;
      var _loc17_;
      var _loc16_;
      var _loc5_;
      var _loc7_;
      var _loc9_;
      var _loc8_;
      var _loc6_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         _loc17_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"x");
         _loc16_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"y");
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"scale",100);
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"ord",100);
         _loc9_ = this._DataMng.getItemData(_loc4_);
         _loc8_ = this.attachMovie("item_mc","item_" + _loc2_,this.ITEM_DEPTH + _loc2_,{data:_loc9_,cnt:_loc2_,node:{x:-1,y:-1},_x:_loc17_,_y:_loc16_,_xscale:_loc5_,ord_str:_loc7_});
         if(!this.hit_mc.hitTest(_loc17_,_loc16_,true))
         {
            _loc6_ = this.grid_mc.getNodeAtCrd({x:_loc17_,y:_loc16_});
            this.grid_mc.moveToNode(_loc8_,_loc6_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onShowScreen(Void)
   {
      CLogger.trace("GameRoom::onShowScreen: ");
      this.onEnterScreen();
      this.root.toolBar_mc.showMessage(this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("chat_" + this.sId)]));
      this.root.toolBar_mc.setChatVisible(true);
      this.initHint();
      if(this.isActive)
      {
         this.setActive(this.isActive);
      }
   }
   function clickOnDoor(__crd)
   {
      this.root.popupMng_mc.openPopup("small",this.message_cl.getMsgById("leave_chat"),0,this,"leaveRoom",null,null);
   }
   function leaveRoom(Void)
   {
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function initHint(Void)
   {
      var _loc2_;
      if(this.sRoom == "crib")
      {
         _loc2_ = this.message_cl.getMsgById("chat_exit_crib");
      }
      else
      {
         _loc2_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("gr_" + this.sRoom)]);
      }
      this._parent.door_btn.addHint(_loc2_);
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
   }
   function getSFXVolume(Void)
   {
      return this.user_cls.getSoundFXVolume();
   }
   function onUpdateAvatar(Void)
   {
      this.ChatPluginMng.onUpdateAvatar();
   }
   function onMouseRelease(nX, nY)
   {
      super.onMouseRelease(nX,nY);
      var _loc3_ = this.grid_mc.getNodeAtCrd(new Object({x:nX,y:nY}));
      if(_loc3_ != null && _loc3_.path)
      {
         this.ChatPluginMng.onPlayerMove(_loc3_,this.room_screen_id);
      }
   }
   function onCloseScreen(Void)
   {
      CLogger.trace("GameRoom::onCloseScreen: ");
      utils.storages.CStaticStorage.setData("playing_chat",false);
      this.root.popupMng_mc.closePopup(this.root.popupMng_mc.getPopupByType("chathelp"));
      if(this.helpTimeout != null)
      {
         _global.clearTimeout(this.helpTimeout);
      }
      this.ChatPluginMng.onLeaveRoom();
      this.ChatPluginMng.removePlugin();
      delete this.ChatPluginMng;
      this.root.toolBar_mc.chatMng_mc.setStatus(this.chatStatus);
      _global.setTimeout(this.root.QuestMng,"checkEvents",35,"enter");
   }
   function getActiveRoom(Void)
   {
      return this;
   }
}
