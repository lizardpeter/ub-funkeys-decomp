class crib.CLivingRoom extends crib.CCribDecoration
{
   var _parent;
   var arrLayout;
   var bittyStartNode;
   var bitty_mc;
   var grid_mc;
   var layout_mc;
   var leave_mc;
   var mcSelectLayout;
   var message_cl;
   var numLayoutId;
   var numLayoutIdTmp;
   var popup_cl;
   var room_screen_id;
   var root;
   var sLayoutID;
   var sType;
   var saveXMLData;
   var screenMng_mc;
   var stage;
   var toolBar_mc;
   var user_cls;
   var xmlDoors;
   var xmlLayout;
   var xmlLivingRoom;
   var xmlProfile;
   var xmlScreen;
   var xmlUserGarage;
   var xmlUserLivingRoom;
   function CLivingRoom()
   {
      super(this._parent);
      this.room_screen_id = "l";
      this.sLayoutID = "";
   }
   function init()
   {
      super.init();
      if(this.numLayoutId != null)
      {
         this.createRoom();
      }
      else if(this.sType != "crib_chat")
      {
         this.selectLayout();
      }
      this.toolBar_mc.mcMenu.clearAllUsedItems();
   }
   function setData(Void)
   {
      super.setData();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlLivingRoom,"layout",true);
      this.xmlScreen = this.xmlUserLivingRoom;
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.numLayoutId = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlLayout,"id",null);
      this.init();
   }
   function isGarage(Void)
   {
      var _loc3_ = Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER"));
      var _loc2_ = false;
      var _loc4_;
      if(_loc3_ != null && _loc3_ == true)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(utils.xml.CXMLUtils.findChildByName(this.xmlUserGarage,"layout",true),"id",null);
         _loc2_ = _loc4_ != null;
      }
      else if(this.sType == "crib_chat")
      {
         if(this.xmlProfile.attributes.car.toString() == "1")
         {
            _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(utils.xml.CXMLUtils.findChildByName(this.xmlUserGarage,"layout",true),"id",null);
            _loc2_ = _loc4_ != null;
         }
         else
         {
            _loc2_ = false;
         }
      }
      else
      {
         _loc2_ = this.user_cls.hasCar();
      }
      return _loc2_;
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
      var _loc9_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors,"door",true);
      var _loc6_ = 0;
      var _loc4_;
      var _loc3_;
      var _loc11_;
      var _loc10_;
      var _loc7_;
      var _loc5_;
      var _loc8_;
      while(_loc6_ < _loc9_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc9_[_loc6_],"id",0);
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc9_[_loc6_],"name","");
         _loc11_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc9_[_loc6_],"x",0);
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc9_[_loc6_],"y",0);
         _loc7_ = 0;
         while(_loc7_ < 4)
         {
            if(this.layout_mc["door" + _loc4_ + "_mc"] != null)
            {
               this.layout_mc["door" + _loc4_ + "_mc"].name = _loc3_;
               this.layout_mc["door" + _loc4_ + "_mc"].node = {x:_loc11_,y:_loc10_};
               if(_loc3_ == "game")
               {
                  _loc5_ = this.message_cl.getMsgById("crib_game");
               }
               else if(_loc3_ == "trophy")
               {
                  _loc5_ = this.message_cl.getMsgById("crib_trophy");
               }
               else if(_loc3_ == "garage")
               {
                  _loc5_ = this.message_cl.getMsgById("crib_garage");
               }
               else
               {
                  _loc8_ = !(utils.storages.CStaticStorage.setData("LOC") == null && this.getPrevScreenId() == "hall_rib") ? "" : "THE ";
                  if(this.getPrevScreenId() == "crib")
                  {
                     _loc5_ = this.message_cl.getMsgById("crib_exit_crib");
                  }
                  else
                  {
                     _loc5_ = this.message_cl.getMsgById("crib_exit",[_loc8_ + this.getPrevScreenName()]);
                  }
               }
               if(_loc5_ != null)
               {
                  this.layout_mc["door" + _loc4_ + "_mc"]._btn.addHint(_loc5_);
               }
            }
            _loc7_ = _loc7_ + 1;
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function getPrevScreenName(Void)
   {
      return this.message_cl.getMsgById(this.getPrevScreenId());
   }
   function getPrevScreenId(Void)
   {
      var _loc2_ = this.screenMng_mc.getLast();
      var _loc3_ = "";
      if(_loc2_.type == "game_room" || _loc2_.type == "library" || _loc2_.type == "carmart" || _loc2_.type == "labs" || _loc2_.type == "slide")
      {
         _loc3_ = "gr_" + _loc2_.sId;
      }
      else if(_loc2_.type == "store")
      {
         _loc3_ = "mart_" + _loc2_.sId;
      }
      else if(_loc2_.type == "zone")
      {
         _loc3_ = "zn_" + _loc2_.sId;
      }
      else if(_loc2_.type == "hall")
      {
         _loc3_ = "hall_" + _loc2_.sId;
      }
      else
      {
         _loc3_ = _loc2_.type;
      }
      return _loc3_;
   }
   function onSelectNewLayout(Void)
   {
      if(this.numLayoutIdTmp == null)
      {
         return undefined;
      }
      this.numLayoutId = this.numLayoutIdTmp;
      this.user_cls.saveCribStats(1,0,0);
      var _loc3_ = this.arrLayout[this.numLayoutId];
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.xmlLayout.removeNode();
      this.xmlLayout = this.user_cls.addNewNode(this.xmlScreen,"layout");
      for(var _loc5_ in _loc3_.attributes)
      {
         this.xmlLayout.attributes[_loc5_] = _loc3_.attributes[_loc5_];
      }
      var _loc2_ = _loc3_.childNodes.length - 1;
      var _loc4_;
      while(_loc2_ >= 0)
      {
         _loc4_ = _loc3_.childNodes[_loc2_].nodeName;
         if(_loc4_ == "floor" || _loc4_ == "walls")
         {
            this.xmlLayout.appendChild(new XML(_loc3_.childNodes[_loc2_].toString()).firstChild);
         }
         _loc2_ = _loc2_ - 1;
      }
      this.createRoom();
      this.saveXMLData();
      this.numLayoutIdTmp = null;
      this.mcSelectLayout = null;
   }
   function clearRoom(strType)
   {
      super.clearRoom(strType);
      this._parent.mcGarageRoom.clearRoom();
   }
   function clearLayout(strType)
   {
      super.clearLayout(strType);
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlScreen,"layout",true);
      this.xmlLayout.removeNode();
      this.xmlLayout = this.user_cls.addNewNode(this.xmlScreen,"layout");
      this._parent.mcGarageRoom.clearLayout();
   }
   function onClearClick(Void)
   {
      this.selectLayout();
      this.clearRoom();
      this.saveXMLData();
      this.setData();
      this._parent.mcGarageRoom.setData();
   }
   function setVisible(blnFlag)
   {
      super.setVisible(blnFlag);
      utils.storages.CStaticStorage.setData("isLivingRoom",blnFlag);
      if(blnFlag)
      {
         this.showRoom();
         utils.storages.CStaticStorage.setData("livRoom_mc",this);
      }
      else
      {
         utils.storages.CStaticStorage.setData("livRoom_mc",null);
      }
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == null)
      {
         return undefined;
      }
      var _loc5_;
      var _loc4_;
      switch(door_name)
      {
         case "enter":
            if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")))
            {
               this._parent.openMenu();
            }
            else if(this.sType == "crib_chat")
            {
               _loc5_ = !(utils.storages.CStaticStorage.setData("LOC") == null && this.getPrevScreenId() == "hall_rib") ? "" : "THE ";
               if(this.getPrevScreenId() == "crib")
               {
                  _loc4_ = this.message_cl.getMsgById("crib_living_exit_crib");
               }
               else
               {
                  _loc4_ = this.message_cl.getMsgById("crib_living_exit",["\n" + _loc5_ + this.getPrevScreenName()]);
               }
               if(_loc4_ != null)
               {
                  this.leave_mc = this.root.popupMng_mc.openPopup("small",_loc4_,0,this,"onLeaveChatClick",null,"noLeaveClick");
               }
            }
            else if(this.leave_mc == null)
            {
               _loc5_ = !(utils.storages.CStaticStorage.setData("LOC") == null && this.getPrevScreenId() == "hall_rib") ? "" : "THE ";
               _loc4_ = this.message_cl.getMsgById("crib_living_exit",["\n" + _loc5_ + this.getPrevScreenName()]);
               if(_loc4_ != null)
               {
                  this.leave_mc = this.root.popupMng_mc.openPopup("small",_loc4_,0,this,"onLeaveClick",null,"noLeaveClick");
               }
            }
            break;
         case "game":
            this._parent.showRoom("mcGameRoom");
            this.bitty_mc.stopWalking();
            this.bitty_mc.rotateTo("stop");
            this.grid_mc.setNodeFree(this.bitty_mc.node);
            break;
         case "trophy":
            this._parent.showRoom("mcTrophyRoom");
            this.bitty_mc.stopWalking();
            this.bitty_mc.rotateTo("stop");
            this.grid_mc.setNodeFree(this.bitty_mc.node);
            break;
         case "garage":
            this._parent.showRoom("mcGarageRoom");
            this.bitty_mc.stopWalking();
            this.bitty_mc.rotateTo("stop");
            this.grid_mc.setNodeFree(this.bitty_mc.node);
         default:
            return;
      }
   }
   function noLeaveClick(Void)
   {
      this.leave_mc = null;
   }
   function onLeaveClick(Void)
   {
      this.screenMng_mc.closeScreen(this.stage._parent);
   }
   function onLeaveChatClick(Void)
   {
      this.setVisible(false);
      this.screenMng_mc.closeScreen(this.stage._parent);
   }
   function correctOpenCrib(__xml, __name)
   {
      super.clearRoom();
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtn(false);
      this.popup_cl.openBlock();
      this.clearLayout();
      this.removeAllItems();
      this.user_cls.setCrib(__xml);
      this.user_cls.setCribName(__name);
      this._parent.gotoAndPlay(4);
   }
}
