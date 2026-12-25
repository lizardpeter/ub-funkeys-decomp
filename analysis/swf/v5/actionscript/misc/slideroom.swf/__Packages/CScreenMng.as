class CScreenMng extends MovieClip
{
   var root;
   var screen_array;
   function CScreenMng()
   {
      super();
      this.root = this._parent;
      this.screen_array = new Array();
   }
   function openScreen(__name, __url, __data)
   {
      CLogger.trace("ScreenMng::openScreen: " + __name + "  " + __url);
      var _loc4_ = this.getTop();
      if(_loc4_ != null && _loc4_.type == "crib_chat")
      {
         return null;
      }
      if(this[__name] != null)
      {
         return this[__name];
      }
      var _loc5_ = this.screen_array.length != 0 ? this.getNextHighestDepth() : 100;
      var _loc2_ = this.attachMovie("screen_mc",__name,_loc5_,{_x:0,_y:0,_visible:false,clipName:__name,sURL:__url,dataRequests_array:__data});
      this.addScreen(_loc2_);
      this.hideOthers(_loc2_);
      this.root.cursor_mc.setCursor("passive");
      return _loc2_;
   }
   function showScreen(__scr)
   {
   }
   function closeScreen(__scr)
   {
      CLogger.trace("ScreenMng::closeScreen: " + __scr);
      if(__scr == null)
      {
         return undefined;
      }
      if(__scr.type == "crib_v")
      {
         this.root.toolBar_mc._visible = true;
      }
      __scr.container.container.onCloseScreen();
      this.removeScreen(__scr);
      this.root.cursor_mc.setCursor("passive");
      this.showLast();
      if(this.root.toolBar_mc.chatMng_mc._visible)
      {
         this.root.toolBar_mc.setChatVisible(false);
      }
      else
      {
         this.root.toolBar_mc.setBtnVisible(true);
      }
   }
   function closeAll(Void)
   {
      CLogger.trace("ScreenMng::closeAll: " + this.screen_array.length);
      var _loc3_ = this.screen_array.length;
      var _loc2_ = _loc3_ - 1;
      while(_loc2_ >= 0)
      {
         if(this.screen_array[_loc2_] != null)
         {
            this.screen_array[_loc2_].container.container.onCloseScreen();
            this.removeScreen(this.screen_array[_loc2_]);
         }
         _loc2_ = _loc2_ - 1;
      }
      this.screen_array = new Array();
      this.root.toolBar_mc._visible = false;
   }
   function showLast(Void)
   {
      CLogger.trace("ScreenMng::showLast: ");
      var _loc3_;
      var _loc2_ = this.screen_array.length;
      if(_loc2_ > 0)
      {
         if(this.screen_array[_loc2_ - 1].isVisible == false)
         {
            this.screen_array[_loc2_ - 1].setVisible(true);
            this.screen_array[_loc2_ - 1].setActive(true);
         }
      }
      return _loc3_;
   }
   function getLast(Void)
   {
      var _loc3_;
      var _loc2_ = this.screen_array.length;
      if(_loc2_ > 0)
      {
         return this.screen_array[_loc2_ - 2];
      }
      return null;
   }
   function getTop(Void)
   {
      var _loc2_ = this.screen_array.length;
      if(_loc2_ > 0)
      {
         return this.screen_array[_loc2_ - 1];
      }
      return null;
   }
   function getScreenByName(__name)
   {
      CLogger.trace("screenMng::getScreenByName: " + __name + " length=" + this.screen_array.length);
      return this[__name];
   }
   function getScreenByType(__type)
   {
      CLogger.trace("screenMng::getScreenByType: " + __type);
      if(__type == null)
      {
         return null;
      }
      var _loc4_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.screen_array[_loc2_].type != null && this.screen_array[_loc2_].type == __type)
         {
            return this.screen_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function hideOthers(__scr)
   {
      CLogger.trace("screenMng::hideOthers: " + __scr);
      if(__scr == null)
      {
         return undefined;
      }
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.screen_array[_loc2_] != __scr)
         {
            if(this.screen_array[_loc2_].isVisible == true)
            {
               this.screen_array[_loc2_].setVisible(false);
               this.screen_array[_loc2_].setActive(false);
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addScreen(__scr)
   {
      if(__scr == null)
      {
         return undefined;
      }
      this.screen_array.push(__scr);
   }
   function removeScreen(__scr)
   {
      CLogger.trace("ScreenMng::removeScreen: " + __scr);
      if(__scr == null)
      {
         return undefined;
      }
      var _loc4_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.screen_array[_loc2_] == __scr)
         {
            __scr.setActive(false);
            __scr._visible = false;
            __scr.container.unloadMovie();
            __scr.removeMovieClip();
            this.screen_array.splice(_loc2_,1);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getOpenScreen(Void)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.screen_array[_loc2_]._visible == true)
         {
            return this.screen_array[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      return null;
   }
   function openNewScreen(sID, oParams)
   {
      CLogger.trace("ScreenMng::openNewScreen: " + sID);
      var _loc4_ = sID + "_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      var _loc5_;
      if(_loc2_ == null)
      {
         _loc5_ = this.root.DataMng.getScreenByID(sID);
         if(_loc5_ != null)
         {
            _loc2_ = this.openScreen(_loc4_,_loc5_._sURL);
            _loc2_._visible = false;
            _loc2_.type = sID;
            _loc2_.oParams = oParams;
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
      return _loc2_;
   }
   function openZone(__to, __from, __path)
   {
      CLogger.trace("ScreenMng::openZone: " + __from + " -> " + __to + "---- p " + __path);
      if(__to == null || __to == "")
      {
         return undefined;
      }
      var _loc4_ = __to != "stand" ? __to : "racer";
      var _loc5_ = _loc4_ + "_mc";
      var _loc2_ = this.getScreenByName(_loc5_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc5_,String(utils.storages.CStaticStorage.getData("PATH_ZONE")) + "Zone.swf",[{name:"system",section:_loc4_}]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __to;
            _loc2_.sFromZone = __from;
            _loc2_.sPartZone = __path != null ? __path : "";
            _loc2_.type = "zone";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openHall(__zone, __kind)
   {
      CLogger.trace("open hall = " + __zone + "---" + __kind);
      var _loc4_ = __kind + "_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_ZONE")) + "Hall.swf",[{name:"system",section:__kind}]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __kind;
            _loc2_.sZone = __zone;
            _loc2_.type = "hall";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openGameRoom(__name, __data, __access, __zone, __game_type)
   {
      CLogger.trace("screenMng::openGameRoom: __game_type = " + __game_type);
      if(__name == null || __name == "")
      {
         return undefined;
      }
      var _loc5_ = __name + "_gameroom_mc";
      var _loc2_ = this.getScreenByName(_loc5_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc5_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "game_room.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __name;
            _loc2_.sZone = __zone;
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.type = "game_room";
            _loc2_.sGameType = !(__game_type == null || __game_type == "") ? __game_type : "game";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openGame(__name, __data, __access, __zone, __mode, __plugin, __opponent)
   {
      CLogger.trace("screenMng::openGame: " + __name + " \n" + __data);
      if(__name == null || __name == "")
      {
         return undefined;
      }
      var _loc5_ = !(__mode == null || __mode == "") ? __mode : "0";
      var _loc3_ = this.getTop();
      var _loc6_ = __name + "_" + _loc5_ + "_game_mc";
      var _loc2_ = this.getScreenByName(_loc6_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc6_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "game.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __name;
            _loc2_.sZone = __zone;
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sGameMode = _loc5_;
            _loc2_.GamePlugin = __plugin;
            _loc2_.oOpponent = __opponent;
            _loc2_.type = "game";
            if(_loc3_ != null && (_loc3_.type == "game" || _loc3_.type == "chat" || _loc3_.type == "crib_chat" || _loc3_.type == "crib" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT"))))
            {
               _loc3_.container.container.onCloseScreen();
               this.removeScreen(_loc3_);
            }
            this.root.toolBar_mc._visible = false;
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
      utils.storages.CStaticStorage.setData("playing_game",true);
   }
   function openChat(__name, __data, __access, __zone, __room)
   {
      CLogger.trace("screenMng::openChat: " + __name + " \n" + __data);
      if(__name == null || __name == "")
      {
         return undefined;
      }
      if(!Boolean(utils.storages.CStaticStorage.getData("server_online")))
      {
         this.root.popupMng_mc.openPopup("small","You are offline!",0);
         return undefined;
      }
      var _loc4_ = __name + "_chat_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "chat_room.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __name;
            _loc2_.sZone = __zone;
            _loc2_.sRoom = __room;
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.type = "chat";
            this.root.toolBar_mc._visible = false;
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
      utils.storages.CStaticStorage.setData("playing_chat",true);
   }
   function openStore(__name, __data, __access, __zone, __isMega)
   {
      CLogger.trace("screenMng::openStore: name=" + __name + " isMega=" + __isMega);
      if(__name == null || __name == "")
      {
         return undefined;
      }
      var _loc4_ = __name + "_store_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_STORE")) + "store.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __name;
            _loc2_.sZone = __zone;
            _loc2_.isMega = __isMega;
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.type = "store";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openCrib(Void)
   {
      var _loc3_ = "crib_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML",""));
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + "crib.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = null;
            _loc2_.xmlData = _loc4_;
            _loc2_.type = "crib";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openCribViewer(Void)
   {
      var _loc3_ = "cribViewer_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      _loc2_.removeMovieClip();
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML",""));
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + "CribViewer.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = null;
            _loc2_.xmlData = _loc4_;
            _loc2_.type = "crib_v";
            this.root.toolBar_mc._visible = false;
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openCribChat(__id)
   {
      CLogger.trace("screenMng::openCribChat: ");
      var _loc3_ = this.getTop();
      var _loc4_ = "cribChat_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      var _loc5_;
      if(_loc2_ == null)
      {
         _loc5_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML",""));
         _loc2_ = this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + "crib.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __id;
            _loc2_.xmlData = _loc5_;
            _loc2_.type = "crib_chat";
            if(_loc3_ != null && (_loc3_.type == "chat" || _loc3_.type == "crib_chat" || _loc3_.type == "crib" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT"))))
            {
               _loc3_.container.container.onCloseScreen();
               this.removeScreen(_loc3_);
            }
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openStation(__data, __access, __zone)
   {
      var _loc3_ = "station_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_STATION")) + "station.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sId = "station";
            _loc2_.sZone = __zone;
            _loc2_.type = "station";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openLibrary(__data, __access, __zone)
   {
      var _loc3_ = "library_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "library.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sId = "library";
            _loc2_.sZone = __zone;
            _loc2_.type = "library";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openLabs(__data, __access, __zone)
   {
      CLogger.trace("screenMng::openLabs: " + __access);
      var _loc3_ = "labs_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "labs.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sId = "labs";
            _loc2_.sZone = __zone;
            _loc2_.type = "labs";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openSlideRoom(__data, __access, __zone)
   {
      CLogger.trace("screenMng::openSlideRoom: " + __access);
      var _loc3_ = "slide_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_MISC")) + "slideroom.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sId = "slide";
            _loc2_.sZone = __zone;
            _loc2_.type = "slide";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openCarMart(__name, __data, __access, __zone)
   {
      CLogger.trace("screenMng::openCarMart: " + __name);
      if(__name == null || __name == "")
      {
         return undefined;
      }
      var _loc4_ = __name + "_carmart_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == null)
      {
         _loc2_ = this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_STORE")) + "carmart.swf",[]);
         if(_loc2_ != null)
         {
            _loc2_.sId = __name;
            _loc2_.xmlData = __data;
            _loc2_.xmlAccess = __access;
            _loc2_.sZone = __zone;
            _loc2_.type = "carmart";
         }
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function updateBittyByte(__bb)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.screen_array[_loc2_].container.updateBittyByte(__bb);
         _loc2_ = _loc2_ + 1;
      }
   }
   function updateDirtLevel(__oldLevel, __newLevel)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.screen_array[_loc2_].container.container.bitty_mc.updateDirtLevel(__newLevel);
         _loc2_ = _loc2_ + 1;
      }
   }
   function dispatchRightClick(__p)
   {
      this.getOpenScreen().container.dispatchRightClick();
   }
   function setMusicVolume(__n)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.screen_array[_loc2_]._visible == true)
         {
            this.screen_array[_loc2_].container.setMusicVolume(__n);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function setSoundFXVolume(__n)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         if(this.screen_array[_loc2_]._visible == true)
         {
            this.screen_array[_loc2_].container.setSoundFXVolume(__n);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
}
