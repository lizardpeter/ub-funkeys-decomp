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
      if(this[__name] != undefined)
      {
         return this[__name];
      }
      var _loc4_ = this.screen_array.length != 0 ? this.getNextHighestDepth() : 1;
      var _loc2_ = this.attachMovie("screen_mc",__name,_loc4_,{_x:0,_y:0,_visible:false,sURL:__url,dataRequests_array:__data});
      this.addScreen(_loc2_);
      this.hideOthers(_loc2_);
      this.root.cursor_mc.setCursor("passive");
      return _loc2_;
   }
   function showScreen(__screen)
   {
   }
   function closeScreen(__scr)
   {
      if(__scr == undefined)
      {
         return undefined;
      }
      if(__scr.type == "crib_v")
      {
         this.root.toolBar_mc._visible = true;
      }
      else if(__scr.type == "game")
      {
         this.root.toolBar_mc._visible = true;
         this.root.toolBar_mc.showBtomHUD();
         utils.storages.CStaticStorage.setData("playing_game",false);
         this.root.checkNewBitty();
      }
      this.removeScreen(__scr);
      this.root.cursor_mc.setCursor("passive");
      this.showLast();
   }
   function closeAll(Void)
   {
      var _loc3_ = this.screen_array.length;
      var _loc2_ = _loc3_ - 1;
      while(_loc2_ >= 0)
      {
         this.removeScreen(this.screen_array[_loc2_]);
         _loc2_ = _loc2_ - 1;
      }
      this.root.toolBar_mc._visible = false;
      this.screen_array = new Array();
   }
   function showLast(Void)
   {
      var _loc3_;
      var _loc2_ = this.screen_array.length;
      if(_loc2_ > 0)
      {
         this.screen_array[_loc2_ - 1].setActive(true);
         this.screen_array[_loc2_ - 1]._visible = true;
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
      var _loc3_;
      var _loc2_ = this.screen_array.length;
      if(_loc2_ > 0)
      {
         return this.screen_array[_loc2_ - 1];
      }
      return null;
   }
   function getScreenByName(__name)
   {
      if(__name == undefined || __name == "" || this[__name] == undefined)
      {
         return null;
      }
      return this[__name];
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
            if(this.screen_array[_loc2_]._visible == true)
            {
               this.screen_array[_loc2_]._visible = false;
               this.screen_array[_loc2_].setActive(false);
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function addScreen(__scr)
   {
      if(__scr == undefined)
      {
         return undefined;
      }
      this.screen_array.push(__scr);
   }
   function removeScreen(__scr)
   {
      if(__scr == undefined)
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
            __scr.removeMovieClip();
            this.screen_array.splice(_loc2_,1);
            return undefined;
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
   function openZone(__to, __from)
   {
      if(__to == undefined || __to == "")
      {
         return undefined;
      }
      var _loc4_ = __to + "_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_ZONE")) + "Zone.swf",[{name:"system",section:__to}]);
         _loc2_ = this.getScreenByName(_loc4_);
         _loc2_.sId = __to;
         _loc2_.sFromZone = __from;
         _loc2_.type = "zone";
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openGameRoom(__name, __data, __access, __zone)
   {
      if(__name == undefined || __name == "")
      {
         return undefined;
      }
      var _loc4_ = __name + "_gameroom_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "game_room.swf",[]);
         _loc2_ = this.getScreenByName(_loc4_);
         _loc2_.sId = __name;
         _loc2_.sZone = __zone;
         _loc2_.xmlData = __data;
         _loc2_.xmlAccess = __access;
         _loc2_.type = "game_room";
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openGame(__name, __data, __access, __zone)
   {
      if(__name == undefined || __name == "")
      {
         return undefined;
      }
      var _loc4_ = __name + "_game_mc";
      var _loc2_ = this.getScreenByName(_loc4_);
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc4_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "game.swf",[]);
         _loc2_ = this.getScreenByName(_loc4_);
         _loc2_.sId = __name;
         _loc2_.sZone = __zone;
         _loc2_.xmlData = __data;
         _loc2_.xmlAccess = __access;
         _loc2_.type = "game";
         this.root.toolBar_mc._visible = false;
      }
      else
      {
         this.showScreen(_loc2_);
      }
      utils.storages.CStaticStorage.setData("playing_game",true);
   }
   function openStore(__name, __data, __access, __zone, __isMega)
   {
      if(__name == undefined || __name == "")
      {
         return undefined;
      }
      var _loc3_ = __name + "_store_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_STORE")) + "store.swf",[]);
         _loc2_ = this.getScreenByName(_loc3_);
         _loc2_.sId = __name;
         _loc2_.sZone = __zone;
         _loc2_.isMega = __isMega;
         _loc2_.xmlData = __data;
         _loc2_.xmlAccess = __access;
         _loc2_.type = "store";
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
      if(_loc2_ == undefined)
      {
         _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML",""));
         this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + "crib.swf",[]);
         _loc2_ = this.getScreenByName(_loc3_);
         _loc2_.sId = "crib";
         _loc2_.xmlData = _loc4_;
         _loc2_.type = "crib";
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
      if(_loc2_ == undefined)
      {
         _loc4_ = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML",""));
         this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_CRIB")) + "CribViewer.swf",[]);
         _loc2_ = this.getScreenByName(_loc3_);
         _loc2_.sId = "cribv_v";
         _loc2_.xmlData = _loc4_;
         _loc2_.type = "crib_v";
         this.root.toolBar_mc._visible = false;
      }
      else
      {
         this.showScreen(_loc2_);
      }
   }
   function openStation(__access, __zone)
   {
      var _loc3_ = "station_mc";
      var _loc2_ = this.getScreenByName(_loc3_);
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_STATION")) + "station.swf",[{name:"system",section:"station"}]);
         _loc2_ = this.getScreenByName(_loc3_);
         _loc2_.xmlAccess = __access;
         _loc2_.sId = "station";
         _loc2_.sZone = __zone;
         _loc2_.type = "station";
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
      if(_loc2_ == undefined)
      {
         this.openScreen(_loc3_,String(utils.storages.CStaticStorage.getData("PATH_GAME")) + "library.swf",[{name:"system",section:"station"}]);
         _loc2_ = this.getScreenByName(_loc3_);
         _loc2_.xmlData = __data;
         _loc2_.xmlAccess = __access;
         _loc2_.sId = "library";
         _loc2_.sZone = __zone;
         _loc2_.type = "library";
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
