class crib.CGarageRoom extends crib.CCribDecoration
{
   var WALL_DEPTH;
   var _parent;
   var arrLayout;
   var bittyStartNode;
   var bitty_mc;
   var grid_mc;
   var layout_mc;
   var mcSelectLayout;
   var message_cl;
   var numLayoutId;
   var numLayoutIdTmp;
   var room_screen_id;
   var sLayoutID;
   var saveXMLData;
   var toolBar_mc;
   var user_cls;
   var xmlDoors;
   var xmlGarage;
   var xmlLayout;
   var xmlScreen;
   var xmlUserGarage;
   function CGarageRoom()
   {
      super(this._parent);
      this.room_screen_id = "g";
      this.sLayoutID = "G";
   }
   function init()
   {
      super.init();
      CLogger.trace("Garage::init: ");
      if(this.numLayoutId != null)
      {
         this.createRoom();
      }
      else
      {
         this._parent.checkLoadAllRoom();
      }
   }
   function setData(Void)
   {
      super.setData();
      CLogger.trace("Garage::setData: " + this.xmlUserGarage);
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlGarage,"layout",true);
      this.xmlScreen = this.xmlUserGarage;
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.numLayoutId = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlLayout,"id",null);
      this.init();
   }
   function setVisible(blnFlag)
   {
      super.setVisible(blnFlag);
      utils.storages.CStaticStorage.setData("isGarage",blnFlag);
      if(blnFlag)
      {
         if(this.numLayoutId != null)
         {
            this.showRoom();
         }
         else
         {
            this.bitty_mc.hide();
            this.selectLayout();
         }
         utils.storages.CStaticStorage.setData("garage_mc",this);
      }
      else
      {
         utils.storages.CStaticStorage.setData("garage_mc",null);
      }
   }
   function onSelectNewLayout(Void)
   {
      CLogger.trace("Garage:: onSelectNewLayout");
      if(this.numLayoutIdTmp == null)
      {
         return undefined;
      }
      this.numLayoutId = this.numLayoutIdTmp;
      var _loc3_ = this.arrLayout[this.numLayoutId];
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.xmlLayout.removeNode();
      this.xmlLayout = this.user_cls.addNewNode(this.xmlScreen,"layout");
      for(var _loc6_ in _loc3_.attributes)
      {
         this.xmlLayout.attributes[_loc6_] = _loc3_.attributes[_loc6_];
      }
      var _loc2_ = _loc3_.childNodes.length - 1;
      var _loc4_;
      var _loc5_;
      while(_loc2_ >= 0)
      {
         _loc4_ = _loc3_.childNodes[_loc2_].nodeName;
         if(_loc4_ == "floor" || _loc4_ == "walls")
         {
            _loc5_ = new XML(_loc3_.childNodes[_loc2_].toString()).firstChild;
            this.xmlLayout.appendChild(_loc5_);
         }
         _loc2_ = _loc2_ - 1;
      }
      this.createRoom();
      this.saveXMLData();
      this.mcSelectLayout = null;
      this.numLayoutIdTmp = null;
   }
   function createRoom(Void)
   {
      super.createRoom();
      this.grid_mc.onTracePathCompleted = utils.delegate.DelegateX.create(this,this.fillRoom);
      this.grid_mc.startTracePaths([this.bittyStartNode]);
   }
   function fillRoom(Void)
   {
      super.fillRoom();
   }
   function initDoors(Void)
   {
      super.initDoors();
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors,"door",true);
      var _loc3_ = 0;
      var _loc7_;
      var _loc6_;
      var _loc9_;
      var _loc8_;
      var _loc4_;
      while(_loc3_ < _loc5_.length)
      {
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc3_],"id",0);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc3_],"name","");
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc3_],"x",0);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc3_],"y",0);
         if(_loc6_ == "enter")
         {
            this.bittyStartNode = {x:_loc9_,y:_loc8_};
         }
         _loc4_ = this.layout_mc["door" + _loc7_ + "_mc"];
         if(_loc4_ != null)
         {
            _loc4_.name = _loc6_;
            _loc4_.node = {x:_loc9_,y:_loc8_};
            _loc4_.swapDepths(this.WALL_DEPTH + _loc7_);
            _loc4_._btn.addHint(this.message_cl.getMsgById("crib_living"));
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == null)
      {
         return undefined;
      }
      var _loc0_;
      if((_loc0_ = door_name) === "enter")
      {
         this._parent.showRoom("mcLivingRoom");
         this.bitty_mc.stopWalking();
         this.bitty_mc.rotateTo("stop");
         this.grid_mc.setNodeFree(this.bitty_mc.node);
      }
   }
   function onClearClick(Void)
   {
      this.selectLayout();
      this.clearCurRoom();
      this.setData();
      this._parent.mcGarageRoom.saveXMLData();
   }
   function clearCurRoom()
   {
      super.clearRoom();
      CLogger.trace("Garage:: clearCurRoom");
      this.toolBar_mc.showMenu();
      this.removeAllItems();
      this.clearLayout();
   }
   function clearLayout(strType)
   {
      super.clearLayout(strType);
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.xmlLayout.removeNode();
      this.xmlLayout = this.user_cls.addNewNode(this.xmlScreen,"layout");
   }
}
