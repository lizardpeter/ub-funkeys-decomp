class crib.CGameRoom extends crib.CCrib
{
   var numLayoutId = 0;
   var LAYOUT_DEPTH = 150;
   var WALL_DEPTH = 300;
   var BIGSCREEN_DEPTH = 500;
   function CGameRoom()
   {
      super(this._parent);
      this.owner = this._parent;
   }
   function setData(Void) /*: 14 0 */
   {
      super.setData();
      this.game_arr = new Array();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlGameRoom, "layout", true);
      this.xmlGrid = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "grid", true);
      this.xmlDoors = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "doors", true);
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "bitty-start", true);
      this.bittyStartNode = {x: parseInt(_loc10_.attributes.x), y: parseInt(_loc10_.attributes.y)};
      var _loc11_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile, "games", true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc11_, "game", true);
      var _loc9_ = _loc4_.length;
      for(var _loc3_ = 0; _loc3_ < _loc9_; _loc3_++)
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_], "id", "");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_], "zone", "");
         if(utils.xml.CXMLUtils.getAttributeAsBoolean(_loc4_[_loc3_], "is_free", false))
         {
            _loc5_ = {game_xml: this.objDataSet.getGameData(_loc6_), id: _loc6_, zone: _loc7_};
            this.game_arr.push(_loc5_);
         }
      }
      this.init();
   }
   function init(__a)
   {
      super.init();
      this.createRoom();
      this.play_btn.swapDepths(this.BIGSCREEN_DEPTH + 1);
      this.left_btn.swapDepths(this.BIGSCREEN_DEPTH + 2);
      this.right_btn.swapDepths(this.BIGSCREEN_DEPTH + 3);
      this.setLayout(this.numLayoutId);
      this.initDoors();
      this.initPreviewScreen();
      this.grid_mc.moveToNode(this.bitty_mc, this.bittyStartNode);
      this.game_btn.onRelease = mx.utils.Delegate.create(this, this.clickOnGame);
      this.left_btn.onRelease = mx.utils.Delegate.create(this, this.onLeftPress);
      this.right_btn.onRelease = mx.utils.Delegate.create(this, this.onRightPress);
      this.play_btn.onRelease = mx.utils.Delegate.create(this, this.onPlayPress);
   }
   function createRoom(Void)
   {
      super.createRoom();
   }
   function onGridClick(Void)
   {
      this.onStartGameRoom(false);
   }
   function setLayout(id)
   {
      if(this.sLayout == id.toString())
      {
         return;
      }
      var _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(this.arrLayout[id], "url", "");
      this.strLayoutUrl = utils.storages.CStaticStorage.getData("PATH_LAYOUT") + _loc3_;
      this.sLayout = id.toString();
      this.loadLayout();
   }
   function getLayout()
   {
      return this.sLayout;
   }
   function loadLayout(Void)
   {
      if(this.layout_mc == undefined)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc", this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == undefined)
      {
         this.layout_mc.createEmptyMovieClip("container_mc", 100);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(this.strLayoutUrl);
   }
   function initDoors(Void)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors, "door", true);
      for(var _loc3_ = 0; _loc3_ < _loc4_.length; _loc3_++)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_], "id", 0);
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_], "name", "");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_], "x", 0);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_], "y", 0);
         if(_loc5_ == "enter")
         {
            this.bittyStartNode = {x: _loc7_, y: _loc6_};
         }
         if(this["door" + _loc2_ + "_mc"] != undefined)
         {
            this["door" + _loc2_ + "_mc"].name = _loc5_;
            this["door" + _loc2_ + "_mc"].node = {x: _loc7_, y: _loc6_};
            this["door" + _loc2_ + "_mc"].swapDepths(this.WALL_DEPTH + _loc2_);
            this["door" + _loc2_ + "_mc"]._btn.addHint(this.message_cl.getMsgById("crib_living"));
         }
      }
   }
   function initPreviewScreen(Void)
   {
      this.game_num = 0;
      this.game_bln = false;
      if(this.preview_mc.container_mc == undefined)
      {
         this.preview_mc.createEmptyMovieClip("container_mc", 100);
      }
      this.preview_mc.container_mc.unloadMovie();
   }
   function loadGamePreview(_num) /*: 7 3 */
   {
      if(!this.game_bln)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium"));
         return;
      }
      this.bitty_mc.addAction({name: "rotateTo", arg: "up"});
      var _loc2_ = this.game_num + _num;
      if(_loc2_ < 0 && _num == -1)
      {
         _loc2_ = this.game_arr.length - 1;
      }
      else if(_loc2_ == this.game_arr.length && _num == 1)
      {
         _loc2_ = 0;
      }
      this.game_num = _loc2_;
      this.preview_mc.container_mc.unloadMovie();
      var _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(this.game_arr[_loc2_].game_xml, "iconurl", "");
      this.preview_mc.container_mc.loadMovie(utils.storages.CStaticStorage.getData("PATH_GAME") + _loc4_);
   }
   function onPreviewLoad(Void) /*: 4 0 */
   {
      clearInterval(this.roomInterval);
      this.roomInterval = null;
      this.bitty_mc.addAction({name: "rotateTo", arg: "up"});
   }
   function setVisible(blnFlag)
   {
      this._visible = blnFlag;
   }
   function clickOnDoor(door)
   {
      this.onStartGameRoom(false);
      super.clickOnDoor(door);
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == undefined)
      {
         return;
      }
      switch(door_name)
      {
         case "enter":
            this._parent.showRoom("mcLivingRoom");
            this.bitty_mc.stopWalking();
            this.bitty_mc.rotateTo("stop");
            break;
      }
   }
   function clickOnGame(Void) /*: 10 0 */
   {
      var _loc3_ = {x: this.game_btn._x, y: this.game_btn._y};
      var _loc2_ = this.grid_mc.getNodeAtCrd(_loc3_);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node: _loc2_, owner: this, method: "onStartGameRoom", arg: [true]});
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this.onStartGameRoom(true);
      }
   }
   function onStartGameRoom(_bln)
   {
      this.initPreviewScreen();
      this.game_bln = _bln;
      if(!_bln)
      {
         return;
      }
      this.loadGamePreview(0);
      this.roomInterval = setInterval(this, "onPreviewLoad", 50);
   }
   function onLeftPress(Void)
   {
      this.loadGamePreview(-1);
   }
   function onRightPress(Void)
   {
      this.loadGamePreview(1);
   }
   function onPlayPress(Void)
   {
      if(!this.game_bln)
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_game_podium"));
         return;
      }
      var _loc3_ = this.game_arr[this.game_num].game_xml;
      var _loc2_ = this.game_arr[this.game_num].id;
      var _loc4_ = this.game_arr[this.game_num].zone;
      if(_loc3_ != null && _loc2_ != "")
      {
         this.screenMng_mc.openGame(_loc2_, _loc3_, null, _loc4_);
      }
   }
}
