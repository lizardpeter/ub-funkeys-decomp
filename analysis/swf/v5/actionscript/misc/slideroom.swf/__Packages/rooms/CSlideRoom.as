class rooms.CSlideRoom extends MovieClip
{
   var PATH_ZONE;
   var bittyStartNode;
   var bitty_mc;
   var game_bln;
   var game_num;
   var grid_mc;
   var message_cl;
   var music_mc;
   var onEnterFrame;
   var owner;
   var popup_cl;
   var preview_mc;
   var root;
   var sId;
   var sZone;
   var screen;
   var slide_arr;
   var toolBar_mc;
   var user_cls;
   var xmlAccess;
   var xmlData;
   var VERSION = "4.0.01";
   var sType = "slide_room";
   var name = "Slide Room";
   var screenWidth = 800;
   var screenHeight = 600;
   var MUSIC_DEPTH = 100;
   var access_array = new Array();
   var loading_array = new Array();
   var GRID_DEPTH = 200;
   var nBotsQnt = 0;
   var bots_array = new Array();
   var BITTY_DEPTH = 500;
   var isActive = true;
   var soundsFX_array = new Array();
   function CSlideRoom()
   {
      super();
      this.screen = this._parent._parent;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.message_cl = this.root.MsgMng;
      this.toolBar_mc = this.root.toolBar_mc;
      this.popup_cl = this.root.popupMng_mc;
      this.user_cls = this.root.User;
      this.game_num = 1;
      this.game_bln = false;
      this.slide_arr = new Array();
      var _loc3_ = 1;
      var _loc4_;
      var _loc5_;
      while(_loc3_ < 4)
      {
         _loc4_ = 19 + _loc3_;
         _loc5_ = this.user_cls.findMilestone(String(_loc4_));
         if(_loc5_ != null)
         {
            this.slide_arr.push({id:_loc4_,frame:_loc3_,mes:this.message_cl.getMsgById("rib_slide_play_" + _loc3_.toString())});
         }
         _loc3_ = _loc3_ + 1;
      }
      this.PATH_ZONE = utils.storages.CStaticStorage != null ? String(utils.storages.CStaticStorage.getData("PATH_ZONE","")) : "";
      this.attachMovie("music_mc","music_mc",this.MUSIC_DEPTH);
   }
   function setActive(__flag)
   {
      CLogger.trace("SlideRoom::setActive:" + __flag);
      this.isActive = __flag;
      this.bitty_mc.stopWalking();
      this.bitty_mc.addAction({name:"rotateTo",arg:"stop"});
      this.bitty_mc.setActive(this.isActive);
      var _loc2_;
      if(this.isActive == true)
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
   }
   function setData(__data, __access)
   {
      CLogger.trace("SlideRoom::setData:" + this.root);
      this.xmlData = __data;
      this.loading_array = new Array();
      this.sId = this._parent.sId;
      this.sZone = this._parent.sZone;
      this.name = this.xmlData.attributes.name;
      this.setAccess(__access);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"layout",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"grid",true);
      this.createGrid(_loc5_);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlData,"bitty-start",true);
      this.loadBittyByte(this.root.User.getBittyByte());
      this.bittyStartNode = {x:parseInt(_loc3_.attributes.x),y:parseInt(_loc3_.attributes.y)};
      var _loc2_;
      if(Boolean(utils.storages.CStaticStorage.getData("IS_EDITOR")) == false)
      {
         _loc2_ = this.root.DataMng.getMusicData(this.sType);
         if(_loc2_ != null)
         {
            this.music_mc.init(_loc2_.url);
         }
      }
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this.onEnterFrame = this.checkLoading;
   }
   function checkLoading(Void)
   {
      var _loc4_ = this.loading_array.length;
      var _loc2_ = _loc4_ - 1;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.loading_array[_loc2_];
         if(_loc3_.container_mc.getBytesLoaded() == _loc3_.container_mc.getBytesTotal())
         {
            this.loading_array.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
      if(this.loading_array.length == 0)
      {
         this._parent.initialized();
         delete this.onEnterFrame;
      }
   }
   function initHint(Void)
   {
      CLogger.trace("SlideRoom::initHint: ");
      var _loc3_;
      var _loc2_;
      if(this.sZone != "rib")
      {
         _loc3_ = this.message_cl.getMsgById("leave_room",[this.message_cl.getMsgById("zn_" + this.sZone)]);
      }
      else
      {
         _loc2_ = utils.storages.CStaticStorage.setData("LOC") != null ? "" : "THE ";
         _loc3_ = this.message_cl.getMsgById("leave_room",[_loc2_ + this.message_cl.getMsgById("hall_" + this.sZone)]);
      }
      this.owner.door_btn.addHint(_loc3_);
   }
   function onShowRoom(__owner)
   {
      CLogger.trace("SlideRoom::onShowRoom: ");
      this.owner = __owner;
      this.toolBar_mc.showMessage(this.message_cl.getMsgById("welcome",[this.message_cl.getMsgById("gr_" + this.sId)]));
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
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == null)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
         this.bitty_mc._x = this.bitty_mc._y = 100;
         this.loading_array.push(this.bitty_mc);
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
      this.initOnGridPress();
      return this.grid_mc;
   }
   function initOnGridPress(Void)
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
      if(__id == null || __id == "")
      {
         return false;
      }
      var _loc3_ = this.access_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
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
      CLogger.trace("clickOnGame:");
      var _loc2_ = this.grid_mc.getNodeAtCrd(__crd);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:"openSlide",arg:[true]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.openSlide(true);
      }
   }
   function leaveRoom(Void)
   {
      CLogger.trace("GameRoom::leaveRoom: " + this + " " + this.root + " " + this.screen);
      this.root.screenMng_mc.closeScreen(this.screen);
   }
   function runEvent(__ev)
   {
      if(__ev == null)
      {
         return undefined;
      }
      var _loc2_ = __ev.owner[__ev.method];
      _loc2_.apply(__ev.owner,__ev.arg);
   }
   function loadGamePreview(_num)
   {
      CLogger.trace("loadGamePreview = " + this.game_bln);
      if(!this.game_bln)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("rib_slide_podium"));
         return undefined;
      }
      this.bitty_mc.addAction({name:"rotateTo",arg:"up"});
      var _loc2_ = this.game_num + _num;
      if(_loc2_ < 0 && _num == -1)
      {
         _loc2_ = this.slide_arr.length - 1;
      }
      else if(_loc2_ > this.slide_arr.length - 1 && _num == 1)
      {
         _loc2_ = 0;
      }
      this.game_num = _loc2_;
      this.preview_mc._visible = true;
      this.preview_mc.gotoAndStop(this.slide_arr[this.game_num].frame);
      this._parent.play_btn.addHint(this.slide_arr[this.game_num].mes);
   }
   function openSlide(__bln)
   {
      if(this.preview_mc == null)
      {
         this.preview_mc = this._parent.preview_mc;
      }
      this.game_num = 0;
      this.game_bln = __bln;
      this.loadGamePreview(0);
      this.preview_mc._visible = __bln;
   }
   function onLeftPress(Void)
   {
      this.loadGamePreview(-1);
      this.popup_cl.playClickSFX();
   }
   function onRightPress(Void)
   {
      this.loadGamePreview(1);
      this.popup_cl.playClickSFX();
   }
   function onPlayPress(Void)
   {
      this.popup_cl.playClickSFX();
      if(!this.game_bln)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("rib_slide_podium"));
         return undefined;
      }
      var _loc2_ = this.slide_arr[this.game_num].id;
      var _loc3_ = _loc2_ != "22" ? null : "racer";
      this.popup_cl.showMilestonePopup(_loc2_,_loc3_);
   }
   function startAnimation(Void)
   {
   }
   function stopAnimation(Void)
   {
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
