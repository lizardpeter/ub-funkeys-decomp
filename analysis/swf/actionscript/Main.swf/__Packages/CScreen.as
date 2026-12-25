class CScreen extends MovieClip
{
   var container;
   var dataRequests_array;
   var isActive;
   var onEnterFrame;
   var root;
   var sFromZone;
   var sId;
   var sURL;
   var sZone;
   var type;
   var xmlAccess;
   var xmlData;
   function CScreen()
   {
      super();
      this.root = this._parent._parent;
      this.init();
   }
   function init(Void)
   {
      this.root.toolBar_mc.hideMap();
      this.root.toolBar_mc.hideBtomHUD();
      this.onEnterFrame = mx.utils.Delegate.create(this,this.checkLoad);
      this.container = this.createEmptyMovieClip("container",this.getNextHighestDepth());
      this.container.loadMovie(this.sURL);
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.container.setActive(__flag);
   }
   function checkLoad(Void)
   {
      if(this.container.getBytesLoaded() >= this.container.getBytesTotal() && this.container._width > 0)
      {
         this.onContainerLoad();
         delete this.onEnterFrame;
      }
   }
   function onContainerLoad(Void)
   {
      this._visible = true;
      this.container.setXMLData();
   }
   function ready(Void)
   {
      this._visible = true;
      if(this != this._parent.mainMenu_mc && this.type != "game")
      {
         this.root.toolBar_mc.showBtomHUD();
      }
   }
   function loaded(Void)
   {
      var _loc4_ = this.dataRequests_array.length;
      var _loc3_;
      if(this.dataRequests_array != undefined && _loc4_ > 0)
      {
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            if(utils.storages.CStaticStorage.getData("DATA_REQUESTS") != null)
            {
               _root.Comm.loadData(this.dataRequests_array[_loc3_].name,this.dataRequests_array[_loc3_].section);
            }
            else
            {
               this.root.Comm.loadData(this.dataRequests_array[_loc3_].name,this.dataRequests_array[_loc3_].section);
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      this.container.sId = this.sId;
      this.container.sZone = this.sZone;
      this.container.sFromZone = this.sFromZone;
      this.container.xmlData = this.xmlData;
      this.container.xmlAccess = this.xmlAccess;
      this.setActive(true);
   }
   function showLoadMessage(__txt, __mesId, __arr)
   {
      if(__mesId == null)
      {
         return undefined;
      }
      var _loc5_;
      var _loc2_;
      var _loc3_;
      if(__arr.length > 0)
      {
         _loc5_ = new Array();
         _loc2_ = 0;
         while(_loc2_ < __arr.length)
         {
            _loc3_ = this.root.MsgMng.getMsgById(__arr[_loc2_]);
            if(_loc3_ != null)
            {
               _loc5_.push(_loc3_);
            }
            _loc2_ = _loc2_ + 1;
         }
      }
      var _loc6_ = this.root.MsgMng.getMsgById(__mesId,_loc5_);
      if(_loc6_ != null)
      {
         __txt.text = _loc6_;
      }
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
   function getRooms(Void)
   {
      return this.container.getRooms();
   }
   function onMapLoad(Void)
   {
   }
}
