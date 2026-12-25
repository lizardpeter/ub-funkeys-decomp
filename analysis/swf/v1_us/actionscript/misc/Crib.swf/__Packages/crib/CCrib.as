class crib.CCrib extends MovieClip
{
   var bitty_mc;
   var grid_mc;
   var isActive;
   var message_cl;
   var objDataSet;
   var root;
   var screenMng_mc;
   var stage;
   var toolBar_mc;
   var user_cls;
   var xmlCrib;
   var xmlGameRoom;
   var xmlGrid;
   var xmlLivingRoom;
   var xmlProfile;
   var xmlTrophyRoom;
   var xmlUser;
   var xmlUserGameRoom;
   var xmlUserLivingRoom;
   var xmlUserTrophyRoom;
   var doors_array = new Array();
   var GRID_DEPTH = 200;
   var BITTY_DEPTH = 500;
   function CCrib(owner)
   {
      super();
      this.stage = owner;
      this.root = this.stage._parent._parent._parent;
      this.user_cls = this.root.User;
      this.message_cl = this.root.MsgMng;
   }
   function init(Void)
   {
      this.toolBar_mc = this.root.toolBar_mc;
      this.screenMng_mc = this.root.screenMng_mc;
      this.toolBar_mc.setVisibleBtn(false);
   }
   function setData(Void)
   {
      this.xmlProfile = this.user_cls.getData();
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.xmlUser = utils.xml.CXMLUtils.findChildByName(XMLNode(utils.storages.CStaticStorage.getData("WIEWER_CRIB_XML")),"bitty-crib",true);
      }
      else
      {
         this.xmlUser = this.user_cls.getCrib();
      }
      this.xmlCrib = XMLNode(utils.storages.CStaticStorage.getData("GAME_CRIB_XML"));
      this.objDataSet = utils.storages.dataSet.CDataSet(utils.storages.CStaticStorage.getData("GAME_DATA"));
      var _loc8_ = this.xmlCrib;
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc8_,"screens",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_,"screen",true);
      var _loc2_ = 0;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"name","");
         if(_loc4_ == "Living Room")
         {
            this.xmlLivingRoom = _loc3_[_loc2_];
         }
         if(_loc4_ == "Game Room")
         {
            this.xmlGameRoom = _loc3_[_loc2_];
         }
         if(_loc4_ == "Trophy Room")
         {
            this.xmlTrophyRoom = _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlUser,"screens",true);
      if(_loc5_ == null)
      {
         this.addNewNode(this.xmlUser,"screens");
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_,"screen",true);
      this.xmlUserLivingRoom = this.getNode(_loc6_,"name","Living Room");
      if(this.xmlUserLivingRoom == null)
      {
         this.xmlUserLivingRoom = this.addNewNode(_loc5_,"screen");
         this.xmlUserLivingRoom.attributes.id = 0;
         this.xmlUserLivingRoom.attributes.name = "Living Room";
      }
      this.xmlUserGameRoom = this.getNode(_loc6_,"name","Game Room");
      if(this.xmlUserGameRoom == null)
      {
         this.xmlUserGameRoom = this.addNewNode(_loc5_,"screen");
         this.xmlUserGameRoom.attributes.id = 1;
         this.xmlUserGameRoom.attributes.name = "Game Room";
      }
      this.xmlUserTrophyRoom = this.getNode(_loc6_,"name","Trophy Room");
      if(this.xmlUserTrophyRoom == null)
      {
         this.xmlUserTrophyRoom = this.addNewNode(_loc5_,"screen");
         this.xmlUserTrophyRoom.attributes.id = 2;
         this.xmlUserTrophyRoom.attributes.name = "Trophy Room";
      }
   }
   function getNode(__arr, __attr, __name)
   {
      var _loc1_ = 0;
      var _loc3_;
      while(_loc1_ < __arr.length)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__arr[_loc1_],__attr,"");
         if(_loc3_.toLowerCase() == __name.toLowerCase())
         {
            return __arr[_loc1_];
         }
         _loc1_ = _loc1_ + 1;
      }
      return null;
   }
   function addNode(__xml, __name)
   {
      var _loc2_ = new XML("<" + __name + "/>");
      var _loc1_ = utils.xml.CXMLUtils.findChildByName(_loc2_,__name,true);
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function getXMLData(Void)
   {
      var _loc2_ = {userXML:this.xmlUser,dataXML:this.xmlCrib};
      return _loc2_;
   }
   function createRoom(Void)
   {
      this.createGrid(this.xmlGrid);
      this.loadBittyByte(this.user_cls.getBittyByte());
   }
   function createGrid(__data)
   {
      if(__data == null)
      {
         return undefined;
      }
      if(this.grid_mc != null)
      {
         this.grid_mc.removeMovieClip();
      }
      this.grid_mc = this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:__data});
      this.grid_mc._btn.useHandCursor = false;
      return this.grid_mc;
   }
   function onGridClick(Void)
   {
      var _loc3_ = {x:this._xmouse,y:this._ymouse};
      var _loc2_ = this.grid_mc.getNodeAtCrd(_loc3_);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
      }
   }
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == undefined)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
      }
   }
   function clearRoom(strType)
   {
      this.grid_mc.removeMovieClip();
   }
   function showMenu(Void)
   {
   }
   function hideMenu(Void)
   {
   }
   function clickOnDoor(door)
   {
      if(door == undefined)
      {
         return undefined;
      }
      var _loc3_ = this.grid_mc.getNodeAt({x:door.node.x,y:door.node.y});
      if(this.grid_mc.isNodeFree(_loc3_) == true)
      {
         this.bitty_mc.walkToNode(_loc3_);
         this.bitty_mc.addEvent({node:_loc3_,owner:this,method:"openDoor",arg:[door.name]});
      }
      else if(_loc3_.x == this.bitty_mc.node.x && _loc3_.y == this.bitty_mc.node.y)
      {
         this.openDoor(door.name);
      }
   }
   function openDoor(door_name)
   {
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.stage.music_mc.setVolume(__flag != true ? 0 : this.user_cls.getMusicVolume());
      if(__flag == true)
      {
         this.stage.music_mc.startMusic();
      }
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
   function addNewNode(__xml, __name)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")))
      {
         return undefined;
      }
      return this.user_cls.addNewNode(__xml,__name);
   }
}
