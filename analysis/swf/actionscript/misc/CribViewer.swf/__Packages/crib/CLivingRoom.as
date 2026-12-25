class crib.CLivingRoom extends crib.CCrib
{
   var IS_CLICK;
   var _parent;
   var _visible;
   var _xmouse;
   var _ymouse;
   var arrLayout;
   var attachMovie;
   var bittyStartNode;
   var bitty_mc;
   var catContainer;
   var createEmptyMovieClip;
   var floor_mc;
   var grid_mc;
   var itemCnt;
   var items_array;
   var layout_mc;
   var leave_mc;
   var mcSelectLayout;
   var message_cl;
   var numLayoutId;
   var objDataSet;
   var roomInterval;
   var root;
   var sLayout;
   var screenMng_mc;
   var stage;
   var strLayoutUrl;
   var toolBar_mc;
   var user_cls;
   var xmlDoors;
   var xmlGrid;
   var xmlLayout;
   var xmlLivingRoom;
   var xmlUserLivingRoom;
   var DRAG_DEPTH = 499990;
   var LAYOUT_DEPTH = 150;
   var ITEM_DEPTH = 800;
   var FLOOR_DEPTH = 200;
   var WALL_DEPTH = 500;
   var POPUP_DEPTH = 99000;
   var blnInit = false;
   function CLivingRoom()
   {
      super(this._parent);
   }
   function init()
   {
      super.init();
      this.catContainer = this.toolBar_mc.getCatContainer();
      if(this.numLayoutId != null)
      {
         this.createRoom();
      }
      else
      {
         this.selectLayout();
      }
      this.initEvent();
      this.IS_CLICK = false;
   }
   function setData(Void)
   {
      super.setData();
      this.arrLayout = utils.xml.CXMLUtils.findChildrenByName(this.xmlLivingRoom,"layout",true);
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"layout",true);
      this.numLayoutId = utils.xml.CXMLUtils.getAttributeAsNumber(this.xmlLayout,"id",null);
      this.init();
   }
   function clearUserXml(Void)
   {
      this.xmlUserLivingRoom = null;
   }
   function initEvent(Void)
   {
      if(this.blnInit != undefined && this.blnInit == true)
      {
         return undefined;
      }
      this.blnInit = true;
   }
   function parseXML(Void)
   {
      this.xmlGrid = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"grid",true);
      this.xmlDoors = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"doors",true);
   }
   function createRoom(Void)
   {
      this.parseXML();
      super.createRoom();
      this.grid_mc.X_DEPTH *= 10;
      this.grid_mc.Y_DEPTH *= 10;
      this.sLayout = "";
      this.setLayout(this.numLayoutId);
      this.initDoors();
      this.itemCnt = 0;
      this.items_array = new Array();
      this.bitty_mc.setActive(true);
      _global.setTimeout(this,"fillRoom",300);
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(this.arrLayout[this.numLayoutId],"bitty-start",true);
      this.bittyStartNode = {x:parseInt(_loc4_.attributes.x),y:parseInt(_loc4_.attributes.y)};
      this.grid_mc.moveToNode(this.bitty_mc,this.bittyStartNode);
   }
   function setLayout(id)
   {
      this.numLayoutId = id;
      this.layout_mc.removeMovieClip();
      var _loc2_ = "layout_" + this.numLayoutId.toString() + "_mc";
      this.layout_mc = this.attachMovie(_loc2_,"layout_mc",this.LAYOUT_DEPTH);
   }
   function fillRoom(Void)
   {
      this.layout_mc.parseXML(this.xmlLayout);
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"item",true);
      CLogger.trace("itemsNode = " + _loc9_);
      var _loc2_ = 0;
      var _loc5_;
      var _loc8_;
      var _loc7_;
      var _loc6_;
      var _loc4_;
      while(_loc2_ < _loc3_.length)
      {
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"x");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"y");
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"scale",100);
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsBoolean(_loc3_[_loc2_],"is_owner",false);
         CLogger.trace("IS OWNER = " + _loc4_);
         if(!_loc4_)
         {
            this.putItem(_loc5_,_loc8_,_loc7_,_loc6_,_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      this.roomInterval = setInterval(this,"initPutItems",300);
   }
   function initPutItems(Void)
   {
      clearInterval(this.roomInterval);
      this.roomInterval = null;
      var _loc9_ = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"items",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(_loc9_,"item",true);
      var _loc2_ = 0;
      var _loc4_;
      var _loc7_;
      var _loc6_;
      var _loc5_;
      var _loc8_;
      while(_loc2_ < _loc3_.length)
      {
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsString(_loc3_[_loc2_],"id","");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"x");
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"y");
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc3_[_loc2_],"scale",100);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsBoolean(_loc3_[_loc2_],"is_owner",false);
         if(_loc8_)
         {
            this.putItem(_loc4_,_loc7_,_loc6_,_loc5_,_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function initDoors(Void)
   {
      var _loc7_ = utils.xml.CXMLUtils.findChildrenByName(this.xmlDoors,"door",true);
      var _loc5_ = 0;
      var _loc2_;
      var _loc3_;
      var _loc9_;
      var _loc8_;
      var _loc6_;
      var _loc4_;
      while(_loc5_ < _loc7_.length)
      {
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc7_[_loc5_],"id",0);
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsString(_loc7_[_loc5_],"name","");
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc7_[_loc5_],"x",0);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc7_[_loc5_],"y",0);
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            if(this.layout_mc["door" + _loc2_ + "_mc"] != undefined)
            {
               if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
               {
                  this.layout_mc["door" + _loc2_ + "_mc"]._btn.useHandCursor = false;
               }
               else
               {
                  this.layout_mc["door" + _loc2_ + "_mc"].name = _loc3_;
                  this.layout_mc["door" + _loc2_ + "_mc"].node = {x:_loc9_,y:_loc8_};
                  if(_loc3_ == "game")
                  {
                     _loc4_ = this.message_cl.getMsgById("crib_game");
                  }
                  else if(_loc3_ == "trophy")
                  {
                     _loc4_ = this.message_cl.getMsgById("crib_trophy");
                  }
                  else
                  {
                     _loc4_ = this.message_cl.getMsgById("crib_exit",[this.getPrevScreenName()]);
                  }
                  if(_loc4_ != null)
                  {
                     this.layout_mc["door" + _loc2_ + "_mc"]._btn.addHint(_loc4_);
                  }
               }
            }
            _loc6_ = _loc6_ + 1;
         }
         _loc5_ = _loc5_ + 1;
      }
   }
   function getPrevScreenName(Void)
   {
      var _loc2_ = this.screenMng_mc.getLast();
      var _loc3_ = "";
      if(_loc2_.type == "game_room" || _loc2_.type == "library")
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
      else if(_loc2_.type == "station")
      {
         _loc3_ = "station";
      }
      return this.message_cl.getMsgById(_loc3_);
   }
   function selectLayout(Void)
   {
      if(this.mcSelectLayout != null)
      {
         this.mcSelectLayout = null;
      }
      this.mcSelectLayout = this.root.popupMng_mc.openSelectLayoutPopUp(this,"onSelectNewLayout",this.arrLayout);
   }
   function onSelectNewLayout(Void)
   {
      if(this.numLayoutId == null)
      {
         return undefined;
      }
      this.user_cls.saveCribStats(1,0,0);
      var _loc3_ = this.arrLayout[this.numLayoutId];
      this.xmlLayout = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"layout",true);
      this.xmlLayout.removeNode();
      this.xmlLayout = this.user_cls.addNewNode(this.xmlUserLivingRoom,"layout");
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
      this.bitty_mc.show();
   }
   function createPhantom(item)
   {
      return this.toolBar_mc.createPhantom(item);
   }
   function getHittedSurface(x, y, _item)
   {
      var _loc3_;
      var _loc2_;
      if(_item.put_1)
      {
         _loc3_ = 0;
         while(_loc3_ < this.items_array.length)
         {
            _loc2_ = this.items_array[_loc3_];
            if(_loc2_.put_2 && _loc2_ != _item)
            {
               if(_loc2_.checkHitTest(x,y))
               {
                  return _loc2_;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      return this.layout_mc.checkHitTest(x,y,_item);
   }
   function putItem(id, x, y, scale, __xml, __fill_mc)
   {
      var _loc6_;
      var _loc2_ = this.objDataSet.getStaffData(id);
      if(_loc2_ == undefined)
      {
         return false;
      }
      var _loc9_ = {x:x,y:y};
      var _loc11_ = this.toolBar_mc.getRBin();
      this.toolBar_mc.globalToLocal(_loc9_);
      var _loc4_ = this.getHittedSurface(x,y,_loc2_);
      if(_loc4_ == null)
      {
         return false;
      }
      var _loc3_;
      if(_loc4_.put_2)
      {
         _loc6_ = this.putItemAtItem(_loc2_,_loc4_,x,y,scale,__xml);
      }
      else
      {
         _loc3_ = _loc4_.hitObj;
         switch(_loc2_.loc)
         {
            case "all":
               if(_loc2_.type_cat == "waf" || _loc2_.type_cat == "paint")
               {
                  _loc4_[_loc3_.fun](_loc2_.fill,_loc3_.id);
               }
               else if(_loc3_.loc == "floor")
               {
                  _loc6_ = this.putItemAtFloor(_loc2_,x,y,scale);
               }
               else if(_loc3_.loc == "wall")
               {
                  _loc6_ = this.putItemAtWall(_loc2_,x,y,scale,_loc3_.id);
               }
               break;
            case "floor":
               if(_loc3_.loc == _loc2_.loc)
               {
                  if(_loc2_.type_cat == "waf")
                  {
                     _loc4_[_loc3_.fun](_loc2_.fill,_loc3_.id);
                  }
                  else
                  {
                     _loc6_ = this.putItemAtFloor(_loc2_,x,y,scale,__fill_mc);
                  }
               }
               break;
            case "wall":
               if(_loc3_.loc == _loc2_.loc)
               {
                  if(_loc2_.type_cat == "waf")
                  {
                     _loc4_[_loc3_.fun](_loc2_.fill,_loc3_.id);
                  }
                  else
                  {
                     _loc6_ = this.putItemAtWall(_loc2_,x,y,scale,_loc3_.id);
                  }
               }
         }
         this.saveItem(_loc6_,__xml);
      }
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         return true;
      }
      if(_loc6_ != undefined)
      {
         if(scale == null)
         {
            this.toolBar_mc.updateCounter(id,-1);
         }
      }
      return true;
   }
   function startDragItem(Void)
   {
   }
   function isMovingItem(Void)
   {
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         return false;
      }
      return this.toolBar_mc.isShowMenu();
   }
   function putItemAtItem(objItem, surface, x, y, scale, __xml)
   {
      var _loc2_ = null;
      var _loc4_ = {x:x,y:y};
      var _loc6_ = surface.getNodeAtCrd(_loc4_);
      var _loc10_ = 1;
      var _loc7_;
      if(this.items_array.length > 0)
      {
         _loc7_ = this.items_array[this.items_array.length - 1];
         _loc10_ = _loc7_.cnt + 1;
      }
      if(scale != null && scale < 0)
      {
         _loc2_ = this.attachMovie("item_mc","item_" + _loc10_,this.ITEM_DEPTH + _loc10_,{data:objItem,node:{x:-1,y:-1},cnt:_loc10_});
         _loc2_.loadRevers();
         surface.moveToNode(_loc2_,_loc6_,null,__xml);
         this.items_array.push(_loc2_);
      }
      else if(surface.isNodeFreeForObject(_loc6_,objItem))
      {
         _loc2_ = this.attachMovie("item_mc","item_" + _loc10_,this.ITEM_DEPTH + _loc10_,{data:objItem,node:{x:-1,y:-1},cnt:_loc10_});
         surface.moveToNode(_loc2_,_loc6_,null,__xml);
         this.items_array.push(_loc2_);
      }
      return _loc2_;
   }
   function putItemAtFloor(objItem, x, y, scale, __fill_mc)
   {
      var _loc2_ = null;
      var _loc4_ = this.grid_mc.getNodeAtCrd({x:x,y:y});
      var _loc9_ = 1;
      var _loc5_;
      if(this.items_array.length > 0)
      {
         _loc5_ = this.items_array[this.items_array.length - 1];
         _loc9_ = _loc5_.cnt + 1;
      }
      if(scale != null && scale < 0)
      {
         if(objItem.no_busy)
         {
            _loc2_ = this.attachMovie("item_mc","item_" + _loc9_,this.FLOOR_DEPTH + _loc9_,{data:objItem,node:{x:-1,y:-1},cnt:_loc9_});
            _loc2_.loadRevers();
            _loc2_._x = x;
            _loc2_._y = y;
         }
         else
         {
            _loc2_ = this.attachMovie("item_mc","item_" + _loc9_,this.ITEM_DEPTH + _loc9_,{data:objItem,node:_loc4_,cnt:_loc9_});
            _loc2_.loadRevers();
            this.grid_mc.moveToNode(_loc2_,_loc4_);
         }
         this.items_array.push(_loc2_);
      }
      else if(this.grid_mc.isNodeFreeForObject(_loc4_,objItem))
      {
         if(objItem.no_busy)
         {
            _loc2_ = this.attachMovie("item_mc","item_" + _loc9_,this.FLOOR_DEPTH + _loc9_,{data:objItem,node:{x:-1,y:-1},cnt:_loc9_});
            _loc2_._x = x;
            _loc2_._y = y;
         }
         else
         {
            _loc2_ = this.attachMovie("item_mc","item_" + _loc9_,this.ITEM_DEPTH + _loc9_,{data:objItem,node:_loc4_,cnt:_loc9_});
            this.grid_mc.moveToNode(_loc2_,_loc4_);
         }
         this.items_array.push(_loc2_);
      }
      _loc2_.loc_pos = "floor";
      return _loc2_;
   }
   function putItemAtWall(objItem, x, y, scale, __id)
   {
      var _loc2_;
      var _loc8_ = 1;
      var _loc4_;
      if(this.items_array.length > 0)
      {
         _loc4_ = this.items_array[this.items_array.length - 1];
         _loc8_ = _loc4_.cnt + 1;
      }
      _loc2_ = this.attachMovie("item_mc","item_" + _loc8_,this.WALL_DEPTH + _loc8_,{data:objItem,node:{x:-1,y:-1},cnt:_loc8_});
      _loc2_._x = x;
      _loc2_._y = y;
      this.items_array.push(_loc2_);
      var _loc3_;
      if(scale != null && scale < 0)
      {
         _loc2_.loadRevers();
      }
      else
      {
         if(__id % 2 == 0)
         {
            _loc3_ = -100;
         }
         else
         {
            _loc3_ = 100;
         }
         if(_loc3_ != _loc2_.scale)
         {
            _loc2_.reversForWalls();
         }
      }
      _loc2_.loc_pos = "wall";
      return _loc2_;
   }
   function removeItem(clip)
   {
      this.toolBar_mc.showMessage("");
      var _loc4_ = clip.item_arr.length;
      var _loc2_ = _loc4_ - 1;
      while(_loc2_ >= 0)
      {
         if(this.clearItem(clip.item_arr[_loc2_]))
         {
            clip.item_arr.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
      return this.clearItem(clip);
   }
   function clearItem(__mc)
   {
      var _loc4_ = this.items_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(__mc == this.items_array[_loc2_])
         {
            if(!Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")))
            {
               this.toolBar_mc.updateCounter(__mc.id,1);
            }
            this.delItem(this.items_array[_loc2_]);
            __mc.removePhantom();
            __mc.removeMovieClip();
            this.items_array.splice(_loc2_,1);
            return true;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function removeAllItems(Void)
   {
      var _loc3_ = this.items_array.length;
      var _loc2_ = _loc3_ - 1;
      while(_loc2_ >= 0)
      {
         this.clearItem(this.items_array[_loc2_]);
         _loc2_ = _loc2_ - 1;
      }
      this.items_array = new Array();
   }
   function clearRoom(strType)
   {
      super.clearRoom(strType);
      this.toolBar_mc.showMenu();
      this.clearLayout(strType);
      this.removeAllItems();
   }
   function clearFloor(strType)
   {
      this.floor_mc.removeMovieClip();
   }
   function getLayout()
   {
      return this.sLayout;
   }
   function loadLayout(Void)
   {
      if(this.layout_mc == undefined)
      {
         this.layout_mc = this.createEmptyMovieClip("layout_mc",this.LAYOUT_DEPTH);
      }
      if(this.layout_mc.container_mc == undefined)
      {
         this.layout_mc.createEmptyMovieClip("container_mc",1);
      }
      else
      {
         this.layout_mc.container_mc.unloadMovie();
      }
      this.layout_mc.container_mc.loadMovie(this.strLayoutUrl);
   }
   function clearLayout(strType)
   {
      this.xmlLayout = null;
      this.numLayoutId = null;
      this.sLayout = "";
      this.layout_mc.removeMovieClip();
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
   function onClearClick(Void)
   {
      this.selectLayout();
      this.clearRoom();
   }
   function onSaveClick(_test)
   {
      this.saveXMLData();
   }
   function showMenu(Void)
   {
      super.showMenu();
      this.bitty_mc.stopWalking();
      this.bitty_mc.hide();
      this.bitty_mc.rotateTo("down");
      this.bitty_mc.addAction({name:"setActive",arg:false});
   }
   function hideMenu(Void)
   {
      super.hideMenu();
      this.bitty_mc.setActive(true);
      if(this.mcSelectLayout == null)
      {
         this.bitty_mc.show();
      }
      else
      {
         this.bitty_mc.hide();
      }
      this.toolBar_mc.showMessage("");
   }
   function setVisible(blnFlag)
   {
      this._visible = blnFlag;
      if(blnFlag)
      {
         this.showRoom();
      }
      utils.storages.CStaticStorage.setData("isLivingRoom",blnFlag);
      if(blnFlag)
      {
         utils.storages.CStaticStorage.setData("livRoom_mc",this);
      }
      else
      {
         utils.storages.CStaticStorage.setData("livRoom_mc",null);
      }
   }
   function showRoom(Void)
   {
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtn(false);
      this.hideMenu();
   }
   function onReleaseFillObject(objEvent)
   {
      var _loc2_ = this.toolBar_mc.getFillObject();
      var _loc3_ = this.root.cursor_mc;
      var _loc4_ = _loc2_.getMcFill();
      var _loc6_ = _loc2_.getItem();
      _loc4_.busy = _loc6_.busy;
      this.toolBar_mc.setSecurity(false);
      var _loc5_ = this.toolBar_mc.getRBin();
      if(_loc5_.hitTest(_loc3_._x,_loc3_._y,true))
      {
         _loc5_.mcBlick.play();
         _loc5_.mcOwer.gotoAndStop(1);
         this.toolBar_mc.showMessage("");
         _loc2_.deleteObgect();
         return undefined;
      }
      if(this.toolBar_mc.chechHitTest(_loc3_._x,_loc3_._y) && _loc6_.isPaint)
      {
         _loc2_.deleteObgect();
         return undefined;
      }
      if(!this.putItem(_loc6_.id,_loc4_._x,_loc4_._y,null,null,_loc4_))
      {
      }
      _loc2_.deleteObgect();
   }
   function clickOnGrid(Void)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")))
      {
         return undefined;
      }
      var _loc3_ = {x:this._xmouse,y:this._ymouse};
      var _loc2_ = this.grid_mc.getNodeAtCrd(_loc3_);
      if(this.grid_mc.isNodeFree(_loc2_) == true)
      {
         this.bitty_mc.walkToNode(_loc2_);
      }
   }
   function openDoor(door_name)
   {
      super.openDoor(door_name);
      if(door_name == undefined)
      {
         return undefined;
      }
      var _loc4_;
      switch(door_name)
      {
         case "enter":
            if(this.leave_mc == null)
            {
               _loc4_ = this.message_cl.getMsgById("crib_living_exit",["\n" + this.getPrevScreenName()]);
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
            break;
         case "trophy":
            this._parent.showRoom("mcTrophyRoom");
            this.bitty_mc.stopWalking();
            this.bitty_mc.rotateTo("stop");
         default:
            return;
      }
   }
   function dispatchRightClick(Void)
   {
      if(!this.isMovingItem())
      {
         return undefined;
      }
      if(this.IS_CLICK)
      {
         return undefined;
      }
      var _loc6_ = null;
      var _loc5_ = this.items_array.length;
      var _loc4_ = 0;
      var _loc3_;
      var _loc7_;
      var _loc2_;
      while(_loc4_ < _loc5_)
      {
         _loc3_ = this.items_array[_loc4_];
         _loc7_ = _loc3_.item_arr.length;
         _loc2_ = 0;
         while(_loc2_ < _loc5_)
         {
            _loc6_ = _loc3_.item_arr[_loc2_];
            if(_loc6_.hitTest(this._xmouse,this._ymouse,false))
            {
               this.reversItem(_loc6_);
               return undefined;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc4_ = _loc4_ + 1;
      }
      _loc4_ = 0;
      while(_loc4_ < _loc5_)
      {
         _loc6_ = this.items_array[_loc4_];
         if(_loc6_.hitTest(this._xmouse,this._ymouse,false))
         {
            this.reversItem(_loc6_);
            return undefined;
         }
         _loc4_ = _loc4_ + 1;
      }
   }
   function reversItem(__mc)
   {
      if(!__mc.revers())
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_living_rev"));
      }
      else
      {
         this.saveItem(__mc);
      }
   }
   function noLeaveClick(Void)
   {
      this.leave_mc = null;
   }
   function onLeaveClick(Void)
   {
      this.saveXMLData();
      this.toolBar_mc.gotoAndStop(1);
      this.toolBar_mc.setVisibleBtn(true);
      utils.storages.CStaticStorage.setData("isLivingRoom",false);
      var _loc2_ = this.screenMng_mc.getScreenByName("station_mc");
      if(_loc2_ != null)
      {
         _loc2_.container.station_mc.bittyLeaveCrib();
      }
      this.screenMng_mc.closeScreen(this.stage._parent);
   }
   function onDragItem(__mc)
   {
      if(__mc.owner_mc != null)
      {
         __mc.owner_mc.clearObjectBusy(__mc);
      }
      else
      {
         this.grid_mc.clearObjectBusy(__mc);
      }
   }
   function getDragDepth(Void)
   {
      return this.DRAG_DEPTH;
   }
   function saveItem(__obj, __xml)
   {
      if(__obj == null)
      {
         return undefined;
      }
      if(__xml != null)
      {
         __obj.data_xml = __xml;
      }
      var _loc3_ = __obj.data_xml != null ? __obj.data_xml : this.addItem(__obj);
      _loc3_.attributes.id = __obj.id;
      _loc3_.attributes.x = Math.round(__obj._x);
      _loc3_.attributes.y = Math.round(__obj._y);
      _loc3_.attributes.scale = __obj.scale;
      if(__obj.owner_mc != null)
      {
         _loc3_.attributes.is_owner = true;
      }
      else
      {
         delete _loc3_.attributes.is_owner;
      }
      __obj.data_xml = _loc3_;
      CLogger.trace("XML = " + __obj.data_xml);
      CLogger.trace("XML ALL =" + this.user_cls.getCrib());
      var _loc5_ = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"items",true);
   }
   function addItem(__obj)
   {
      if(Boolean(utils.storages.CStaticStorage.getData("IS_VIEWER")))
      {
         return undefined;
      }
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"items",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.user_cls.addNewNode(this.xmlUserLivingRoom,"items");
      }
      var _loc4_ = new XML("<item />");
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc4_,"item",true);
      _loc2_.appendChild(_loc3_);
      return _loc3_;
   }
   function delItem(__obj)
   {
      var _loc2_ = __obj.data_xml;
      _loc2_.removeNode();
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(this.xmlUserLivingRoom,"items",true);
   }
   function saveXMLData(Void)
   {
      this.root.Comm.saveData(this.user_cls.getName(),"profile",this.user_cls.getData());
   }
   function updateXML(xml, type)
   {
      var _loc4_ = utils.xml.CXMLUtils.findChildByName(xml,"commands",true);
      if(_loc4_ != null)
      {
         return xml.toString();
      }
      var _loc2_ = new XML("<commands><load name=\"\" result=\"0\" reason=\"\">" + xml + "</load></commands>");
      _loc4_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"commands",true);
      var _loc3_ = utils.xml.CXMLUtils.findChildByName(_loc2_,"load",true);
      _loc3_.attributes.name = type;
      _loc3_.appendChild(xml);
      return xml.toString();
   }
}
