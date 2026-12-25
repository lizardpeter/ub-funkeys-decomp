class crib.CCrib extends MovieClip
{
   var VERSION = "4.0.2";
   var VERSION_XML = "4.0.2";
   function CCrib(owner)
   {
      super();
      this.doors_array = new Array();
      this.GRID_DEPTH = 200;
      this.BITTY_DEPTH = 500;
      this.MAX_DEPTH = 599990;
      this.stage = owner;
      this.root = <MovieClip>(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.user_cls = this.root.User;
      this.message_cl = this.root.MsgMng;
      this.popup_cl = this.root.popupMng_mc;
      this.isActive = false;
   }
   function init(Void)
   {
      this.toolBar_mc = this.root.toolBar_mc;
      this.screenMng_mc = this.root.screenMng_mc;
      this.toolBar_mc.setVisibleBtn(false);
      this.items_array = new Array();
      this.itemCnt = 0;
      this.aniItems_array = new Array();
   }
   function setVisible(blnFlag)
   {
      if(blnFlag)
      {
         this._parent.container = this;
         this.bitty_mc.updateDirtLevel(this.user_cls.getDirtLevel());
      }
   }
   function setData(Void)
   {
      this.sId = this._parent._parent.sId;
      this.sType = this._parent._parent.type;
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         this.xmlProfile = <XMLNode>(utils.storages.CStaticStorage.getData("WIEWER_CRIB_XML"));
         this.xmlUser = utils.xml.CXMLUtils.findChildByName(this.xmlProfile, "bitty-crib", true);
      }
      else if(this.sType == "crib_chat")
      {
         this.xmlProfile = <XMLNode>(utils.storages.CStaticStorage.getData("CHAT_CRIB_XML"));
         this.xmlUser = utils.xml.CXMLUtils.findChildByName(this.xmlProfile, "bitty-crib", true);
      }
      else
      {
         this.xmlProfile = this.user_cls.getData();
         this.xmlUser = this.user_cls.getCrib();
      }
      this.xmlCrib = <XMLNode>(utils.storages.CStaticStorage.getData("GAME_CRIB_XML"));
      this.VERSION_XML = utils.xml.CXMLUtils.getAttributeAsString(this.xmlCrib, "version", "");
      this._DataMng = this.root.DataMng;
      var _loc8_ = this.xmlCrib;
      var _loc7_ = utils.xml.CXMLUtils.findChildByName(_loc8_, "screens", true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc7_, "screen", true);
      for(var _loc2_ = 0; _loc2_ < _loc3_.length; _loc2_++)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_], "name", "");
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
         if(_loc4_ == "Garage")
         {
            this.xmlGarage = _loc3_[_loc2_];
         }
      }
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlUser, "screens", true);
      if(_loc5_ == null)
      {
         _loc5_ = this.addNewNode(this.xmlUser, "screens");
      }
      var _loc6_ = utils.xml.CXMLUtils.findChildrenByName(_loc5_, "screen", true);
      this.xmlUserLivingRoom = this.getNode(_loc6_, "name", "Living Room");
      if(this.xmlUserLivingRoom == null)
      {
         this.xmlUserLivingRoom = this.addNewNode(_loc5_, "screen");
         this.xmlUserLivingRoom.attributes.id = 0;
         this.xmlUserLivingRoom.attributes.name = "Living Room";
      }
      this.xmlUserGameRoom = this.getNode(_loc6_, "name", "Game Room");
      if(this.xmlUserGameRoom == null)
      {
         this.xmlUserGameRoom = this.addNewNode(_loc5_, "screen");
         this.xmlUserGameRoom.attributes.id = 1;
         this.xmlUserGameRoom.attributes.name = "Game Room";
      }
      this.xmlUserTrophyRoom = this.getNode(_loc6_, "name", "Trophy Room");
      if(this.xmlUserTrophyRoom == null)
      {
         this.xmlUserTrophyRoom = this.addNewNode(_loc5_, "screen");
         this.xmlUserTrophyRoom.attributes.id = 2;
         this.xmlUserTrophyRoom.attributes.name = "Trophy Room";
      }
      this.xmlUserGarage = this.getNode(_loc6_, "name", "Garage");
      if(this.xmlUserGarage == null)
      {
         this.xmlUserGarage = this.addNewNode(_loc5_, "screen");
         this.xmlUserGarage.attributes.id = 3;
         this.xmlUserGarage.attributes.name = "Garage";
      }
   }
   function getNode(__arr, __attr, __name) /*: 6 2 5 4 */
   {
      for(var _loc1_ = 0; _loc1_ < __arr.length; _loc1_++)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(__arr[_loc1_], __attr, "");
         if(_loc3_.toLowerCase() == __name.toLowerCase())
         {
            return __arr[_loc1_];
         }
      }
      return null;
   }
   function addNode(__xml, __name) /*: 4 3 2 */
   {
      var _loc1_ = new XML("<" + __name + "/>").firstChild;
      __xml.appendChild(_loc1_);
      return _loc1_;
   }
   function getXMLData(Void) /*: 5 0 */
   {
      var _loc2_ = {userXML: this.xmlUser, dataXML: this.xmlCrib};
      return _loc2_;
   }
   function createRoom(Void)
   {
      this.createGrid(this.xmlGrid);
      this.loadBittyByte(this.user_cls.getBittyByte());
   }
   function createGrid(__data) /*: 4 2 */
   {
      if(__data == null)
      {
         return;
      }
      if(this.grid_mc != null)
      {
         this.grid_mc.removeMovieClip();
      }
      this.grid_mc = this.attachMovie("grid_mc", "grid_mc", this.GRID_DEPTH, {xmlData: __data});
      this.grid_mc._btn.useHandCursor = false;
      this._btn.onRelease = utils.delegate.DelegateX.create(this, this.clickOnGrid);
      return this.grid_mc;
   }
   function loadBittyByte(__bb) /*: 4 3 */
   {
      if(this.bitty_mc == null)
      {
         this.attachMovie("bitty_mc", "bitty_mc", this.BITTY_DEPTH, {data: __bb});
      }
      this.setFamiliar(this.user_cls._Trunk._oFamiliar);
      this.setMood(this.user_cls._Trunk._oMood);
   }
   function setFamiliar(oFamiliar)
   {
      this.bitty_mc.setFamiliar(oFamiliar);
   }
   function setMood(oMood)
   {
      this.bitty_mc.setMood(oMood);
   }
   function fillRoom(Void)
   {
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
   function clickOnDoor(door) /*: 10 2 */
   {
      if(door == null)
      {
         return;
      }
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")) && door.name != "game")
      {
         this.openDoor(door.name);
         return;
      }
      else if(this.sType == "crib_chat" && this.room_screen_id == "l" && door.name == "enter")
      {
         this.openDoor(door.name);
         return;
      }
      var _loc3_ = this.grid_mc.getNodeAt({x: door.node.x, y: door.node.y});
      if(this.grid_mc.isNodeFree(_loc3_) == true)
      {
         this.ChatPluginMng.onPlayerMove(_loc3_, this.room_screen_id);
         this.bitty_mc.walkToNode(_loc3_);
         this.bitty_mc.addEvent({node: _loc3_, owner: this, method: "openDoor", arg: [door.name]});
      }
      else if(_loc3_.x == this.bitty_mc.node.x && _loc3_.y == this.bitty_mc.node.y)
      {
         this.openDoor(door.name);
      }
   }
   function openDoor(door_name)
   {
      if(door_name == "enter" && this.room_screen_id == "l")
      {
         return;
      }
      var _loc3_ = door_name == "game" ? "m" : door_name == "trophy" ? "t" : door_name == "garage" ? "g" : "l";
      this.ChatPluginMng.onOpenDoor(this.room_screen_id, _loc3_);
   }
   function setTestData()
   {
      utils.storages.CStaticStorage.setData("CHAT_CRIB_XML", this.user_cls.createGribXml());
   }
   function setActive(__flag)
   {
      this.isActive = __flag;
      this.stage.music_mc.setVolume(__flag ? this.user_cls.getMusicVolume() : 0);
      if(__flag)
      {
         this.stage.music_mc.startMusic();
      }
   }
   function runEvent(__ev)
   {
      if(__ev == undefined)
      {
         return;
      }
      var _loc2_ = __ev.owner[__ev.method];
      _loc2_.apply(__ev.owner, __ev.arg);
   }
   function addNewNode(__xml, __name) /*: 4 3 2 */
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")) || this.sType == "crib_chat")
      {
         return;
      }
      return this.user_cls.addNewNode(__xml, __name);
   }
   function setChatPlugin(__mng)
   {
      this.ChatPluginMng = __mng;
   }
   function clickOnGrid(Void) /*: 5 0 */
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")) || !this.bitty_mc.isGuided || !this.bitty_mc.isActive)
      {
         return;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd({x: this._xmouse, y: this._ymouse});
      if(_loc2_ != null && _loc2_.path)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.ChatPluginMng.onPlayerMove(_loc2_, this.room_screen_id);
      }
   }
   function onCloseScreen(Void)
   {
      this.stage.deleteCribChatPlugin();
      this.saveXMLData();
      var _loc2_ = this.screenMng_mc.getLast();
      if(_loc2_ != null && _loc2_.type == "crib")
      {
      }
      else
      {
         this.root.toolBar_mc.gotoAndStop(1);
         this.root.toolBar_mc.setVisibleBtn(true);
      }
      this.setVisible(false);
      utils.storages.CStaticStorage.setData("isLivingRoom", false);
      utils.storages.CStaticStorage.setData("isGarage", false);
      if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
      {
         utils.storages.CStaticStorage.setData("IS_CRIB_CHAT", false);
         if(this.sType == "crib_chat")
         {
            utils.storages.CStaticStorage.setData("CHAT_CRIB_XML", null);
         }
      }
      else
      {
         _loc3_ = this.screenMng_mc.getScreenByName("station_mc");
         if(_loc3_ != null)
         {
            _loc3_.container.station_mc.bittyLeaveCrib();
         }
      }
   }
   function saveXMLData(Void)
   {
      this.user_cls.forceSaveProfile();
   }
   function lightOn(__mc)
   {
      var mc = this[__mc.color_num.toString()];
      if(mc != null && __mc.on_bln == true)
      {
         mc.removeMovieClip();
         __mc.on_bln = false;
      }
      else if(mc == null)
      {
         mc = this.createEmptyMovieClip(__mc.color_num.toString(), this.MAX_DEPTH++);
         with(mc)
         {
            _alpha = 55;
            moveTo(0, 0);
            lineStyle(0, 0);
            beginFill(__mc.color_num);
            lineTo(800, 0);
            lineTo(800, 600);
            lineTo(0, 600);
            lineTo(0, 0);
            endFill();
         }
         __mc.on_bln = true;
      }
   }
   function checkItemAtProfile(__id)
   {
      var _loc2_ = this.toolBar_mc.mcMenu.getItemsNode(__id);
      var _loc4_ = _loc2_.attributes.total;
      var _loc3_ = _loc2_.attributes.used;
      return _loc2_ != null && _loc3_ < _loc4_;
   }
   function dispatchPlayersNode(__funkey)
   {
      var _loc3_ = this.aniItems_array.length;
      for(var _loc2_ = 0; _loc2_ < _loc3_; _loc2_++)
      {
         this.aniItems_array[_loc2_].container_mc.walking();
      }
   }
}
