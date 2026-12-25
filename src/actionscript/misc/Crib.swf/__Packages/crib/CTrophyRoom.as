class crib.CTrophyRoom extends crib.CCrib
{
   var numLayoutId = 0;
   var LAYOUT_DEPTH = 150;
   var WALL_DEPTH = 300;
   function CTrophyRoom()
   {
      super(this._parent);
      this.owner = this._parent;
   }
   function setData(Void) /*: 6 0 */
   {
      super.setData();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlTrophyRoom, "layout", true);
      this.xmlGrid = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "grid", true);
      this.xmlDoors = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "doors", true);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId], "bitty-start", true);
      this.bittyStartNode = {x: parseInt(_loc3_.attributes.x), y: parseInt(_loc3_.attributes.y)};
      this.init();
   }
   function init(__a)
   {
      super.init();
      this.createRoom();
      this.setLayout(this.numLayoutId);
      this.initDoors();
      this.initTrophies();
      this.initGems();
      this.grid_mc.moveToNode(this.bitty_mc, this.bittyStartNode);
   }
   function createRoom(Void)
   {
      super.createRoom();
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
   function initTrophies(Void)
   {
      var _loc3_ = undefined;
      var _loc10_ = utils.xml.CXMLUtils.findChildByName(this.xmlProfile, "trophies", true);
      var _loc8_ = utils.xml.CXMLUtils.findChildrenByName(_loc10_, "trophy", true);
      this.trophy_arr = new Array();
      var _loc9_ = _loc8_.length;
      for(_loc3_ = 0; _loc3_ < _loc9_; _loc3_++)
      {
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc8_[_loc3_], "id", "");
         this.trophy_arr.push(this.objDataSet.getTrophyData(_loc6_));
      }
      for(_loc3_ = 0; _loc3_ < 15; _loc3_++)
      {
         this["trophy_" + _loc3_.toString()].container_mc.removeMovieClip();
      }
      for(_loc3_ = 0; _loc3_ < this.trophy_arr.length; _loc3_++)
      {
         _loc5_ = this["trophy_" + this.trophy_arr[_loc3_].id];
         _loc4_ = _loc5_.createEmptyMovieClip("container_mc", 10);
         _loc4_.loadMovie(utils.storages.CStaticStorage.getData("PATH_MISC") + this.trophy_arr[_loc3_].url);
         _loc7_ = this.message_cl.getMsgById("game_" + String(Number(this.trophy_arr[_loc3_].id) + 1));
         _global.setTimeout(_loc4_, "addHint", 1000, _loc7_);
      }
   }
   function initGems(Void)
   {
      this.gemCity_mc.gotoAndStop(this.user_cls.getShardCount("city") + 1);
      this.gemLava_mc.gotoAndStop(this.user_cls.getShardCount("lava") + 1);
      this.gemSpace_mc.gotoAndStop(this.user_cls.getShardCount("space") + 1);
      this.gemWater_mc.gotoAndStop(this.user_cls.getShardCount("underwater") + 1);
   }
   function setVisible(blnFlag)
   {
      this.initGems();
      this.initTrophies();
      this._visible = blnFlag;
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
}
