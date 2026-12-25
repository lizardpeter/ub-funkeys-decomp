class crib.CCribData extends MovieClip
{
   var BITTY_DEPTH;
   var ChatPluginMng;
   var DRAG_DEPTH;
   var FLOOR_DEPTH;
   var GRID_DEPTH;
   var ITEM_DEPTH;
   var LAYOUT_DEPTH;
   var MAX_DEPTH;
   var WALL_DEPTH;
   var _DataMng;
   var _btn;
   var bittyStartNode;
   var bitty_mc;
   var cribName_str;
   var defLayouts_arr;
   var defScreen_xml;
   var grid_mc;
   var isDecor_bln;
   var layoutCnt_mc;
   var layoutId_str;
   var layout_mc;
   var layout_xml;
   var leave_mc;
   var message_cl;
   var popup_cl;
   var profile_xml;
   var reorgAniItems;
   var room_screen_id;
   var root;
   var root_mc;
   var sId;
   var sType;
   var screenMng_mc;
   var screen_xml;
   var selectLayout_mc;
   var toolBar_mc;
   var user_cls;
   var wrapper_mc;
   function CCribData()
   {
      super();
      this.wrapper_mc = crib.CCribWrapper(this._parent);
      this.root_mc = this.root = this.wrapper_mc.root_mc;
      this.user_cls = this.root_mc.User;
      this.popup_cl = this.root_mc.popupMng_mc;
      this.message_cl = this.root_mc.MsgMng;
      this.toolBar_mc = this.wrapper_mc.toolBar_mc;
      this._DataMng = this.root_mc.DataMng;
      this.screenMng_mc = this.root_mc.screenMng_mc;
      this.LAYOUT_DEPTH = 150;
      this.FLOOR_DEPTH = 300;
      this.GRID_DEPTH = 200;
      this.BITTY_DEPTH = 500;
      this.WALL_DEPTH = 1000;
      this.ITEM_DEPTH = 2000;
      this.DRAG_DEPTH = 499990;
      this.MAX_DEPTH = 599990;
      this.sId = this.wrapper_mc.id_str;
      this.sType = this.wrapper_mc.sType;
      this._visible = false;
   }
   function setData(__obj)
   {
      this.cribName_str = "";
      this.room_screen_id = __obj.rid;
      this.isDecor_bln = this.room_screen_id != "m" && this.room_screen_id != "t";
      this.screen_xml = __obj.xml;
      this.profile_xml = __obj.prof_xml;
      this.defScreen_xml = __obj.def_xml;
      this.defLayouts_arr = new Array();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.defScreen_xml,"layout",true);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         this.defLayouts_arr[_loc3_[_loc2_].attributes.id] = _loc3_[_loc2_];
         _loc2_ = _loc2_ + 1;
      }
      this.setRoomData();
   }
   function setRoomData(Void)
   {
      this.layout_xml = utils.xml.CXMLUtils.findChildByName(this.screen_xml,"layout",true);
      this.layoutId_str = "";
      this.init();
   }
   function init(Void)
   {
      if(this.layout_xml != null)
      {
         this.layoutId_str = utils.xml.CXMLUtils.getAttributeAsString(this.layout_xml,"id","");
      }
      if(this.layoutId_str == "" && this.defLayouts_arr.length == 1)
      {
         this.layoutId_str = "0";
      }
      this.layoutId_str = this.root_mc.Format.noSpacesByStr(this.layoutId_str);
      if(this.layoutId_str != "")
      {
         if(this.layout_xml == null)
         {
            this.createLayoutData();
         }
         this.setLayout(this.layoutId_str);
      }
      else
      {
         this.wrapper_mc.checkLoadAllRoom(this.room_screen_id);
      }
      this.ChatPluginMng = this.wrapper_mc.ChatPluginMng;
   }
   function createRoom(Void)
   {
      var _loc3_ = this.defLayouts_arr[this.layoutId_str];
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(_loc3_,"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc2_.attributes.x),y:parseInt(_loc2_.attributes.y)};
      this.createGrid(this.getDefLayoutData());
      if(this.sType != "crib_v")
      {
         this.loadBittyByte(this.user_cls.getBittyByte());
      }
   }
   function onCreateRoom(Void)
   {
      this.initDoors(this.getDefLayoutData());
      this.layout_mc.parseXML(this.screen_xml,this.profile_xml);
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
      this.bitty_mc.updateDirtLevel(this.user_cls.getDirtLevel());
      this.bitty_mc.setActive(true);
      this.bitty_mc.show();
   }
   function selectLayout(Void)
   {
      this.selectLayout_mc = null;
      this.bitty_mc.hide();
      this.selectLayout_mc = this.popup_cl.openSmartPopup("crib_select",{rid:this.room_screen_id,preview_arr:this.defLayouts_arr,mc:this,setFun:this.setLayout,okFun:this.onSelectNewLayout});
   }
   function onSelectNewLayout(Void)
   {
      if(this.layoutId_str == "" || this.layout_mc == null)
      {
         return undefined;
      }
      this.user_cls.saveCribStats(1,0,0);
      this.createLayoutData();
      this.createRoom();
      this.saveXMLData();
      this.selectLayout_mc = null;
      this.wrapper_mc.showRoom(this.room_screen_id);
   }
   function setLayout(__id)
   {
      if(__id == null || __id == "")
      {
         return undefined;
      }
      this.layoutId_str = __id;
      this.clearLayout();
      this.layoutCnt_mc = this.createEmptyMovieClip("layoutCnt_mc",this.LAYOUT_DEPTH);
      this.layoutCnt_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_CRIB_LAYOUT")) + this.defLayouts_arr[__id].attributes.url);
      CLogger.trace("URL = " + (String(utils.storages.CStaticStorage.getData("PATH_CRIB_LAYOUT")) + this.defLayouts_arr[__id].attributes.url));
   }
   function freeMemory(Void)
   {
      var _loc2_ = new XML();
      var _loc3_ = _loc2_.createElement("freememory");
      _loc2_.appendChild(_loc3_);
      this.root_mc.Comm.sendMsg(_loc2_);
   }
   function getDefLayoutData(Void)
   {
      return XMLNode(this.defLayouts_arr[this.layoutId_str]);
   }
   function onLayoutLoad(__mc)
   {
      this.layout_mc = __mc;
      CLogger.trace("CCribRoom:: onLayoutLoad: layout_mc = " + this.layout_mc);
      if(this.selectLayout_mc != null)
      {
         return undefined;
      }
      this.createRoom();
   }
   function createLayoutData(Void)
   {
      if(this.layoutId_str == "")
      {
         return undefined;
      }
      this.layout_xml.removeNode();
      if(this.screen_xml.attributes.id == 1 || this.screen_xml.attributes.id == 2)
      {
         this.layout_xml = new XML("<layout/>").firstChild;
      }
      else
      {
         this.layout_xml = this.user_cls.addNewNode(this.screen_xml,"layout");
      }
      var _loc4_ = this.defLayouts_arr[this.layoutId_str];
      this.layout_xml.attributes.id = _loc4_.attributes.id;
      var _loc2_ = _loc4_.childNodes.length - 1;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc3_ = _loc4_.childNodes[_loc2_].nodeName;
         if(_loc3_ == "floor" || _loc3_ == "walls" || _loc3_ == "trim")
         {
            this.layout_xml.appendChild(new XML(_loc4_.childNodes[_loc2_].toString()).firstChild);
         }
         _loc2_ = _loc2_ - 1;
      }
   }
   function createGrid(__xml)
   {
      if(__xml == null)
      {
         return undefined;
      }
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(__xml,"grid",true);
      if(this.grid_mc != null)
      {
         this.grid_mc.removeMovieClip();
      }
      this.grid_mc = grid.CGrid(this.attachMovie("grid_mc","grid_mc",this.GRID_DEPTH,{xmlData:_loc2_}));
      this.grid_mc._btn.useHandCursor = false;
      this._btn.onRelease = utils.delegate.DelegateX.create(this,this.clickOnGrid);
      this.grid_mc.onTracePathCompleted = utils.delegate.DelegateX.create(this,this.onCreateRoom);
      this.grid_mc.startTracePaths([this.bittyStartNode]);
      return this.grid_mc;
   }
   function initDoors(__xml)
   {
      if(__xml == null)
      {
         return undefined;
      }
      var _loc16_ = utils.xml.CXMLUtils.findChildByName(__xml,"doors",true);
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(_loc16_,"door",true);
      var _loc4_ = 0;
      var _loc10_;
      var _loc6_;
      var _loc15_;
      var _loc14_;
      var _loc2_;
      var _loc7_;
      var _loc3_;
      var _loc9_;
      var _loc8_;
      var _loc11_;
      while(_loc4_ < _loc5_.length)
      {
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"id",0);
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc4_],"name","");
         _loc15_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"x",0);
         _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"y",0);
         _loc2_ = this.layout_mc["door" + _loc10_ + "_mc"];
         _loc7_ = "openDoor";
         _loc3_ = this.clickOnDoor;
         if(_loc2_ != null)
         {
            _loc2_.node = {x:_loc15_,y:_loc14_};
            if(_loc6_ == "game")
            {
               _loc2_.rid = "m";
               _loc9_ = this.message_cl.getMsgById("crib_game");
               if(this.sType == "crib_v")
               {
                  _loc3_ = null;
               }
            }
            else if(_loc6_ == "trophy")
            {
               _loc2_.rid = "t";
               _loc9_ = this.message_cl.getMsgById("crib_trophy");
               if(this.sType == "crib_v")
               {
                  _loc3_ = this.openDoor;
               }
            }
            else if(_loc6_ == "garage")
            {
               _loc2_.rid = "g";
               _loc9_ = this.message_cl.getMsgById("crib_garage");
               if(this.sType == "crib_v")
               {
                  _loc3_ = this.openDoor;
               }
            }
            else if(this.room_screen_id == "l")
            {
               _loc8_ = this.getPrevScreenId();
               _loc11_ = !(utils.storages.CStaticStorage.setData("LOC") == null && _loc8_ == "hall_rib") ? "" : "THE ";
               _loc9_ = _loc8_ != "crib" ? this.message_cl.getMsgById("crib_exit",[_loc11_ + this.getPrevScreenName()]) : this.message_cl.getMsgById("crib_exit_crib");
               _loc7_ = "exitCrib";
               if(this.sType == "crib_chat" || this.sType == "crib_v")
               {
                  _loc3_ = this.exitCrib;
               }
            }
            else
            {
               _loc2_.rid = "l";
               _loc9_ = this.message_cl.getMsgById("crib_living");
               if(this.sType == "crib_v")
               {
                  _loc3_ = this.openDoor;
               }
            }
            if(_loc9_ != null)
            {
               _loc2_._btn.addHint(_loc9_,this.toolBar_mc);
            }
            _loc2_._btn.onRelease = utils.delegate.DelegateX.create(this,_loc3_,{mc:_loc2_,fun:_loc7_});
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function getCribName(Void)
   {
      if(this.cribName_str == "")
      {
         if(this.profile_xml.attributes.crib_name == null)
         {
            if(this.profile_xml.attributes.name != null)
            {
               this.cribName_str = this.profile_xml.attributes.name;
            }
         }
         else
         {
            this.cribName_str = this.profile_xml.attributes.crib_name;
         }
      }
      return this.cribName_str;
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
   function clickOnGrid(Void)
   {
      if(this.sType == "crib_v" || !this.bitty_mc.isGuided || !this.bitty_mc.isActive)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAtCrd({x:this._xmouse,y:this._ymouse});
      if(_loc2_ != null && _loc2_.path)
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.layout_mc.clickOnGrid();
         this.ChatPluginMng.onPlayerMove(_loc2_,this.room_screen_id);
      }
   }
   function clickOnDoor(__obj)
   {
      var _loc3_ = __obj.mc;
      var _loc5_ = __obj.fun;
      if(_loc3_ == null)
      {
         return undefined;
      }
      var _loc2_ = this.grid_mc.getNodeAt({x:_loc3_.node.x,y:_loc3_.node.y});
      if(this.grid_mc.isNodeFree(_loc2_))
      {
         this.bitty_mc.walkToNode(_loc2_);
         this.bitty_mc.addEvent({node:_loc2_,owner:this,method:_loc5_,arg:[__obj]});
         this.ChatPluginMng.onPlayerMove(_loc2_,this.room_screen_id);
      }
      else if(_loc2_.x == this.bitty_mc.node.x && _loc2_.y == this.bitty_mc.node.y)
      {
         this[_loc5_](__obj);
      }
   }
   function openDoor(__obj)
   {
      var _loc4_ = __obj.mc.id;
      var _loc2_ = __obj.mc.rid;
      this.bitty_mc.stopWalking();
      this.bitty_mc.rotateTo("stop");
      this.grid_mc.setNodeFree(this.bitty_mc.node);
      this.wrapper_mc.showRoom(_loc2_);
      this.ChatPluginMng.onOpenDoor(this.room_screen_id,_loc2_);
   }
   function exitCrib(Void)
   {
      if(this.sType == "crib_v")
      {
         this.toolBar_mc.onMenuBtnClick();
         return undefined;
      }
      this.tbFun();
      var _loc4_ = !(utils.storages.CStaticStorage.setData("LOC") == null && this.getPrevScreenId() == "hall_rib") ? "" : "THE ";
      var _loc2_ = "";
      var _loc3_ = "";
      if(this.sType == "crib_chat")
      {
         _loc3_ = "onLeaveChatClick";
         _loc2_ = this.getPrevScreenId() != "crib" ? this.message_cl.getMsgById("crib_living_exit",["\n" + _loc4_ + this.getPrevScreenName()]) : this.message_cl.getMsgById("crib_living_exit_crib");
      }
      else
      {
         _loc3_ = "onLeaveClick";
         _loc2_ = this.message_cl.getMsgById("crib_living_exit",["\n" + _loc4_ + this.getPrevScreenName()]);
      }
      if(this.leave_mc == null && _loc2_ != null && _loc2_ != "")
      {
         this.leave_mc = this.root_mc.popupMng_mc.openPopup("small",_loc2_,0,this,_loc3_,null,"noLeaveClick");
      }
   }
   function loadBittyByte(__bb)
   {
      if(this.bitty_mc == null)
      {
         this.attachMovie("bitty_mc","bitty_mc",this.BITTY_DEPTH,{data:__bb});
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
   function showRoom(__bln)
   {
      CLogger.trace("CCribData:: showScreen: layoutId_str = " + this.layoutId_str);
      this._visible = __bln;
      if(__bln)
      {
         this.wrapper_mc.room_mc = this;
         this.layout_mc.updateScreen();
         if(this.layoutId_str == "")
         {
            this.selectLayout();
            return undefined;
         }
         this.bitty_mc.setActive(true);
         this.bitty_mc.rotateTo("stop");
         this.bitty_mc.updateDirtLevel(this.user_cls.getDirtLevel());
         this.tbFun();
         this.popup_cl.closeBlock();
         this.grid_mc.setNodeBusy(this.bitty_mc.node);
      }
      else
      {
         this.bitty_mc.rotateTo("stop");
         this.bitty_mc.stopWalking();
      }
      this.reorgAniItems(false);
   }
   function tbFun(Void)
   {
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtn(false);
      this.toolBar_mc.initChatBtn();
      this.toolBar_mc.showMessage("");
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
   function saveXMLData(Void)
   {
      this.wrapper_mc.saveXMLData();
   }
   function onMenuClick(Void)
   {
      if(utils.storages.CStaticStorage.getData("blnAction"))
      {
         utils.storages.CStaticStorage.setData("blnAction",false);
      }
      else
      {
         utils.storages.CStaticStorage.setData("blnAction",true);
      }
   }
   function showMenu(Void)
   {
      super.showMenu();
      this.bitty_mc.stopWalking();
      this.reorgAniItems(true);
   }
   function hideMenu(Void)
   {
      super.hideMenu();
      this.bitty_mc.setActive(true);
      this.reorgAniItems(false);
      this.toolBar_mc.showMessage("");
   }
   function clearRoom(strType)
   {
      this.toolBar_mc.showMenu();
      this.grid_mc.removeMovieClip();
      this.layoutId_str = "";
      this.clearLayout();
      this.layout_xml.removeNode();
      this.layout_xml = null;
   }
   function clearLayout(Void)
   {
      this.layoutCnt_mc._visible = false;
      this.layoutCnt_mc.container.removeMovieClip();
      this.layout_mc.clearLayout();
      this.layout_mc.removeMovieClip();
      this.layout_mc = null;
      delete crib.layouts.CLayout;
      delete crib.layouts.CLayout2WallG0;
      delete crib.layouts.CLayout2WallG1;
      delete crib.layouts.CLayout2WallG2;
      delete crib.layouts.CLayout2WallL0;
      delete crib.layouts.CLayout2WallL3;
      delete crib.layouts.CLayout4WallL1;
      delete crib.layouts.CLayout4WallL4;
      delete crib.layouts.CLayout6WallL2;
      delete crib.layouts.CLayout6WallL5;
      this.layoutCnt_mc.removeMovieClip();
      this.layoutCnt_mc = null;
   }
   function onClearClick(Void)
   {
      this.clearRoom();
      this.saveXMLData();
      this.setRoomData();
      this.selectLayout();
   }
   function onLoadClick(Void)
   {
      this.tbFun();
      this.wrapper_mc._parent.openLoadCrib("wait");
      this.toolBar_mc.setVisibleBtnAll(false);
   }
   function noLeaveClick(Void)
   {
      this.leave_mc = null;
   }
   function onLeaveClick(Void)
   {
      if(this.screenMng_mc.getLast().type == "station")
      {
         this.screenMng_mc.getLast().container.station_mc.bittyLeaveCrib();
      }
      this.screenMng_mc.closeScreen(this.wrapper_mc._parent._parent);
   }
   function onLeaveChatClick(Void)
   {
      this.screenMng_mc.closeScreen(this.wrapper_mc._parent._parent);
   }
   function setChatPlugin(__mng)
   {
      this.ChatPluginMng = __mng;
   }
}
