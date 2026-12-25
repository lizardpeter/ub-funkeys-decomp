class CScreen extends MovieClip
{
   function CScreen()
   {
      super();
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.type = this.type == null ? "" : this.type;
      this.init();
   }
   function init(Void)
   {
      CLogger.trace("Screen:init: " + this.sURL);
      this.isReady = false;
      this.root.toolBar_mc.hideMap();
      this.root.toolBar_mc.hideBtomHUD();
      this.root.toolBar_mc.chatMng_mc._visible = false;
      this.onEnterFrame = mx.utils.Delegate.create(this, this.checkLoad);
      var _loc2_ = this.getNextHighestDepth() <= 0 ? 100 : this.getNextHighestDepth();
      this.container = this.createEmptyMovieClip("container", _loc2_);
      this.container.loadMovie(this.sURL);
   }
   function setActive(__flag)
   {
      CLogger.trace("Screen:setActive: " + this + " > " + __flag);
      this.isActive = __flag;
      this.container.setActive(__flag);
      if(__flag)
      {
         this.root.toolBar_mc.initChatBtn();
      }
   }
   function setAnimationActiv(__flag)
   {
      this.container.setAnimationActiv(__flag);
   }
   function setVisible(__flag)
   {
      CLogger.trace("Screen:setVisible: " + this + " > " + __flag);
      if(this.isVisible == __flag)
      {
         return;
      }
      this.isVisible = __flag;
      this.container.setVisible(__flag);
      this._visible = __flag;
   }
   function checkLoad(Void)
   {
      CLogger.trace("checkLoad: " + this.container.getBytesTotal());
      if(this.container.getBytesLoaded() >= this.container.getBytesTotal() && this.container._width > 0)
      {
         CLogger.trace("checkLoad: onContainerLoad");
         this.onContainerLoad();
         delete this.onEnterFrame;
      }
   }
   function onContainerLoad(Void)
   {
      CLogger.trace("Screen:onContainerLoad: ");
      this.setVisible(true);
      this.container.setXMLData();
   }
   function ready(Void)
   {
      this.isReady = true;
      this.setVisible(true);
      if(this.type != "main_menu" && this.type != "game" && this.type != "crib_v")
      {
         this.root.toolBar_mc.showBtomHUD();
      }
      this.root.toolBar_mc.chatMng_mc.buddiesList_mc.updateButtons();
   }
   function loaded(Void)
   {
      var _loc4_ = this.dataRequests_array.length;
      if(this.dataRequests_array != null && _loc4_ > 0)
      {
         for(_loc3_ = 0; _loc3_ < _loc4_; _loc3_++)
         {
            if(utils.storages.CStaticStorage.getData("DATA_REQUESTS") != null)
            {
               _root.Comm.loadData(this.dataRequests_array[_loc3_].name, this.dataRequests_array[_loc3_].section);
            }
            else
            {
               this.root.Comm.loadData(this.dataRequests_array[_loc3_].name, this.dataRequests_array[_loc3_].section);
            }
         }
      }
      this.container.sId = this.sId;
      this.container.sZone = this.sZone;
      this.container.sRoom = this.sRoom;
      this.container.sType = this.type;
      this.container.sGameType = this.sGameType;
      this.container.sFromZone = this.sFromZone;
      this.container.sPartZone = this.sPartZone;
      this.container.xmlData = this.xmlData;
      this.container.xmlAccess = this.xmlAccess;
      this.container.oParams = this.oParams;
      this.setActive(true);
   }
   function showLoadMessage(__txt, __mesId, __arr) /*: 9 8 7 4 */
   {
      if(__mesId == null)
      {
         return;
      }
      if(__arr.length > 0)
      {
         _loc6_ = new Array();
         for(_loc2_ = 0; _loc2_ < __arr.length; _loc2_++)
         {
            _loc3_ = this.root.MsgMng.getMsgById(__arr[_loc2_]);
            if(_loc3_ != null)
            {
               _loc6_.push(_loc3_);
            }
         }
      }
      var _loc5_ = this.root.MsgMng.getMsgById(__mesId, _loc6_);
      if(_loc5_ != null && __mesId == "play_game")
      {
         _loc5_ = _loc5_.indexOf("!") == -1 ? _loc5_ + "!" : _loc5_;
      }
      if(_loc5_ != null)
      {
         __txt.text = _loc5_;
      }
   }
   function onCloseScreen(Void)
   {
      this.container.onCloseScreen();
   }
   function showMenu(Void)
   {
      this.getActiveRoom().showMenu();
   }
   function hideMenu(Void)
   {
      this.getActiveRoom().hideMenu();
   }
   function getActiveRoom(Void)
   {
      return this.container.getActiveRoom();
   }
   function onMapLoad(Void)
   {
   }
}
