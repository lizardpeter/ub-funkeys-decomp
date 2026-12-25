class CItem extends MovieClip
{
   var ani;
   var busy;
   var cnt;
   var container;
   var container_mc;
   var cursor_mc;
   var data;
   var dragOSX;
   var dragOSY;
   var fill;
   var frame;
   var iconurl;
   var id;
   var item;
   var item_arr;
   var level_num;
   var loc;
   var loc_pos;
   var m_x;
   var m_y;
   var name;
   var no_busy;
   var node;
   var nodeHeight;
   var nodeWidth;
   var offsetx;
   var offsety;
   var oldCrd;
   var oldDepth;
   var onEnterFrame;
   var onMouseMove;
   var onMouseUp;
   var owner;
   var owner_mc;
   var phantom_mc;
   var put_1;
   var put_2;
   var put_area;
   var put_busy;
   var putarea_mc;
   var rarity;
   var root;
   var scale;
   var tmp_owner_mc;
   var toolBar_mc;
   var type;
   var type_cat;
   function CItem()
   {
      super();
      this.scale = 100;
      this.offsetx = 0;
      this.offsety = 0;
      this.init();
   }
   function init()
   {
      this.owner = this._parent;
      this.root = MovieClip(utils.storages.CStaticStorage.getData("APP_ROOT"));
      this.toolBar_mc = this.owner.toolBar_mc;
      this.cursor_mc = this.root.cursor_mc;
      if(this.data != null)
      {
         this.id = this.data.id;
         this.type = this.data.type;
         this.loc = this.data.loc;
         this.name = this.data.name;
         this.frame = this.data.frame;
         this.type_cat = this.data.type_cat;
         this.fill = this.data.fill;
         this.rarity = this.data.rarity;
         this.iconurl = this.data.iconurl;
         this.offsetx = this.data.offsetx;
         this.offsety = this.data.offsety;
         this.put_1 = this.data.put_1;
         this.put_2 = this.data.put_2;
         this.no_busy = this.data.no_busy;
         this.put_area = this.data.put_area;
         this.busy = this.data.busy;
         this.scale = this.data.scale;
         this.m_x = this.data.m_x;
         this.m_y = this.data.m_y;
         this.ani = this.data.ani;
         this.item_arr = new Array();
         this.createEmptyMovieClip("container_mc",50);
         this.container_mc._x = this.offsetx;
         this.container_mc._y = this.offsety;
         this.loadItemImage();
         if(!this.put_2)
         {
            return undefined;
         }
         this.initPutArea();
      }
   }
   function loadItemImage(Void)
   {
      this._visible = false;
      this.container_mc.loadMovie(String(utils.storages.CStaticStorage.getData("PATH_ITEMS")) + this.fill);
      this.onEnterFrame = function()
      {
         if(this.container_mc.getBytesLoaded() >= this.container_mc.getBytesTotal() && this.container_mc._width > 0)
         {
            this.onLoadItemImage();
            delete this.onEnterFrame;
         }
      };
   }
   function onLoadItemImage(Void)
   {
      this.container_mc.gotoAndStop(this.frame);
      this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
      this._visible = true;
      this.container_mc._btn.onPress = utils.delegate.DelegateX.create(this,this.startDragItem);
      if(this.container_mc._mc != null || this.container_mc.color_num != null)
      {
         this.container_mc._btn.onRelease = utils.delegate.DelegateX.create(this,this.itemRelease,this.container_mc);
      }
      this.container_mc._btn.addHint(this.data.name);
      this.container_mc._btn.addHintViewer(this.data.name);
      this._parent.onItemLoaded(this);
   }
   function initPutArea(Void)
   {
      this.put_busy = new Array();
      this.putarea_mc.removeMovieClip();
      this.nodeWidth = this.owner.grid_mc.nodeWidth;
      this.nodeHeight = this.owner.grid_mc.nodeHeight;
      var _loc2_ = 0;
      while(_loc2_ < this.put_area.length)
      {
         this.fillArea(this.put_area[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.calculateItemsDepths();
   }
   function checkHitTest(__x, __y)
   {
      return this.putarea_mc.hitTest(__x,__y,true);
   }
   function itemRelease(__mc)
   {
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         return undefined;
      }
      if(this.owner.isMovingItem() && this.owner.isMovingItem() != null)
      {
         return undefined;
      }
      if(__mc.color_num != null)
      {
         this.owner.lightOn(__mc);
      }
      else
      {
         this.owner.ChatPluginMng.onItemActivate(this.cnt.toString(),this.owner.room_screen_id);
         if(this.container_mc.clickOnIt == null)
         {
            this.container_mc._mc.play();
         }
         else
         {
            this.container_mc.clickOnIt();
         }
      }
   }
   function itemRollOut(Void)
   {
      this.toolBar_mc.showMessage("");
   }
   function itemRollOver(Void)
   {
      this.toolBar_mc.showMessage(this.data.name);
   }
   function startDragItem(Void)
   {
      if(utils.storages.CStaticStorage.getData("IS_VIEWER"))
      {
         return undefined;
      }
      if(!this.owner.isMovingItem())
      {
         if(this.container_mc._mc == null)
         {
            this.owner.clickOnGrid();
         }
         return undefined;
      }
      if(this._parent.sType == "crib_chat")
      {
         return undefined;
      }
      this.owner.IS_CLICK = true;
      this.createPhantom();
      this.oldDepth = this.getDepth();
      this.oldCrd = {x:this._x,y:this._y};
      this.startDrag();
      this.owner.onDragItem(this);
      this.onMouseMove = this.dragItems;
      var _loc2_ = 0;
      while(_loc2_ < this.item_arr.length)
      {
         this.item_arr[_loc2_].startDragChildItem(_loc2_);
         _loc2_ = _loc2_ + 1;
      }
   }
   function createPhantom(__type, __dep)
   {
      this.removePhantom();
      this.phantom_mc = this.owner.toolBar_mc.createPhantom(this,__dep != null ? __dep : 1);
      this.phantom_mc._x = this._x;
      this.phantom_mc._y = this._y;
      if(__type != "child")
      {
         this.onMouseUp = function()
         {
            this.stopDragItem();
            delete this.onMouseUp;
         };
      }
      this.phantom_mc.onEnterFrame = function()
      {
         if(this.container.getBytesTotal() == this.container.getBytesLoaded() && this.container._width > 0)
         {
            this.item.onPhantomLoad();
            delete this.onEnterFrame;
         }
      };
   }
   function onPhantomLoad(Void)
   {
      this.phantom_mc.container.gotoAndStop(this.frame);
      this.phantom_mc.container.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
      this.phantom_mc.container._btn.enabled = false;
      this.onEnterFrame = function()
      {
         this.phantom_mc._x = this._x;
         this.phantom_mc._y = this._y;
      };
      this.phantom_mc._visible = true;
   }
   function removePhantom(Void)
   {
      delete this.onEnterFrame;
      this.phantom_mc.swapDepths(0);
      this.phantom_mc._visible = false;
      this.phantom_mc.removeMovieClip();
      this.phantom_mc = null;
   }
   function startDragChildItem(__i)
   {
      var _loc2_ = this.owner_mc.put_busy[this.node.x + ":" + this.node.y].depths;
      this.createPhantom("child",10 + _loc2_);
      this.oldDepth = this.getDepth();
      this.oldCrd = {x:this._x,y:this._y};
      this.dragOSX = this._x - this.owner_mc._x;
      this.dragOSY = this._y - this.owner_mc._y;
   }
   function dragItems(Void)
   {
      var _loc5_ = this.item_arr.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = this.item_arr[_loc3_];
         _loc4_ = _loc2_.owner_mc;
         _loc2_._x = _loc4_._x + _loc2_.dragOSX;
         _loc2_._y = _loc4_._y + _loc2_.dragOSY;
         _loc2_.container_mc.dragIt();
         _loc3_ = _loc3_ + 1;
      }
      this.checkHitBin();
   }
   function checkHitBin(Void)
   {
      var _loc2_ = this.owner.toolBar_mc.getRBin();
      var _loc3_;
      if(_loc2_.hitTest(this.cursor_mc._x,this.cursor_mc._y,true))
      {
         _loc2_.mcOwer.gotoAndStop(2);
         _loc3_ = this.owner.toolBar_mc.MsgMng.getMsgById("btn_res");
         this.owner.toolBar_mc.showMessage(_loc3_);
      }
      else
      {
         _loc2_.mcOwer.gotoAndStop(1);
         this.owner.toolBar_mc.showMessage("");
      }
   }
   function stopDragChildItems(Void)
   {
      var _loc9_ = this.item_arr.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc4_;
      var _loc5_;
      var _loc6_;
      while(_loc3_ < _loc9_)
      {
         _loc2_ = this.item_arr[_loc3_];
         _loc4_ = _loc2_.owner_mc;
         _loc2_._x = _loc4_._x + _loc2_.dragOSX;
         _loc2_._y = _loc4_._y + _loc2_.dragOSY;
         _loc5_ = {x:_loc2_._x,y:_loc2_._y};
         _loc6_ = this.getNodeAtCrd(_loc5_);
         this.moveToNode(this.item_arr[_loc3_],_loc6_,null,null,this.item_arr[_loc3_].level_num);
         this.removePhantom();
         _loc2_.removePhantom();
         _loc3_ = _loc3_ + 1;
      }
   }
   function resetChildItems(Void)
   {
      var _loc4_ = this.item_arr.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc4_)
      {
         _loc2_ = this.item_arr[_loc3_];
         _loc2_.removePhantom();
         this.moveToNode(_loc2_,_loc2_.node,null,null,_loc2_.level_num);
         _loc3_ = _loc3_ + 1;
      }
   }
   function stopDragItem(__x, __y)
   {
      if(__x != null && __y != null)
      {
         this._x = __x;
         this._y = __y;
      }
      this.stopDrag();
      delete this.onMouseMove;
      this.owner.IS_CLICK = false;
      this.removePhantom();
      var _loc6_ = {x:this._x,y:this._y};
      var _loc4_ = this.owner.toolBar_mc.getRBin();
      this.owner.toolBar_mc.globalToLocal(_loc6_);
      if(_loc4_.hitTest(this.cursor_mc._x,this.cursor_mc._y,true))
      {
         this.owner.removeItem(this);
         _loc4_.mcBlick.play();
         _loc4_.mcOwer.gotoAndStop(1);
         this.owner.toolBar_mc.showMessage("");
         return undefined;
      }
      var _loc3_ = this.owner.getHittedSurface(this._x,this._y,this);
      var _loc2_;
      if(_loc3_ != undefined)
      {
         _loc2_ = _loc3_.hitObj;
         switch(this.loc)
         {
            case "air":
               if(_loc2_.loc == "floor" || _loc2_.loc == "wall")
               {
                  this.putItemAtAir();
                  return undefined;
               }
               break;
            case "all":
               if(_loc2_.loc == "floor")
               {
                  if(this.putItemAtFloor())
                  {
                     return undefined;
                  }
               }
               else if(_loc2_.loc == "wall")
               {
                  this.putItemAtWall(_loc2_.id);
                  return undefined;
               }
               break;
            case "floor":
               if(_loc2_.loc == this.loc)
               {
                  if(this.putItemAtFloor())
                  {
                     return undefined;
                  }
               }
               break;
            case "wall":
               if(_loc2_.loc == this.loc)
               {
                  this.putItemAtWall(_loc2_.id);
                  return undefined;
               }
         }
      }
      var _loc5_;
      if(_loc3_.put_2)
      {
         _loc6_ = {x:this._x,y:this._y};
         _loc5_ = _loc3_.getNodeAtCrd(_loc6_);
         if(_loc3_.isNodeFreeForObject(_loc5_,this))
         {
            _loc3_.moveToNode(this,_loc5_,null,null,_loc3_.level_num + 1);
            return undefined;
         }
      }
      if(this.tmp_owner_mc != null)
      {
         this.tmp_owner_mc.moveToNode(this,this.node,null,null,this.level_num);
         return undefined;
      }
      if(this.loc == "air" || this.loc_pos == "air")
      {
         this.returnItemAtAir();
         return undefined;
      }
      if(this.loc == "floor" || this.loc_pos == "floor")
      {
         this.returnItemAtFloor();
         return undefined;
      }
      if(this.loc == "wall" || this.loc_pos == "wall")
      {
         this.returnItemAtWall();
         return undefined;
      }
   }
   function putItemAtFloor(Void)
   {
      var _loc3_ = {x:this._x,y:this._y};
      var _loc2_ = this.owner.grid_mc.getNodeAtCrd({x:_loc3_.x,y:_loc3_.y});
      var _loc4_;
      if(this.owner.grid_mc.isNodeFreeForObject(_loc2_,this) == true)
      {
         this.owner_mc = null;
         this.tmp_owner_mc = null;
         if(this.no_busy)
         {
            _loc4_ = this.owner.toolBar_mc.mcBtn;
            if(_loc4_.hitTest(this.cursor_mc._x,this.cursor_mc._y,true) || this.owner.getHittedSurfaceByMc(this))
            {
               return undefined;
            }
            this.oldDepth = this.owner.getNextFloorDepths();
            this.swapDepths(this.oldDepth);
            this.level_num = null;
         }
         else
         {
            this.owner.grid_mc.moveToNode(this,_loc2_);
            this.level_num = 0;
         }
         this.loc_pos = "floor";
         if(this._parent.sType == "crib_chat")
         {
            return true;
         }
         this.owner.saveItem(this);
         this.stopDragChildItems();
         return true;
      }
   }
   function putItemAtWall(__id)
   {
      this.oldDepth = this.owner.getNextWallDepths();
      this.swapDepths(this.oldDepth);
      this.owner_mc = null;
      this.tmp_owner_mc = null;
      this.level_num = null;
      this.owner.grid_mc.clearObjectBusy(this);
      this.loc_pos = "wall";
      var _loc2_;
      if(__id % 2 == 0)
      {
         _loc2_ = -100;
      }
      else
      {
         _loc2_ = 100;
      }
      if(_loc2_ != this.scale)
      {
         this.owner.reversItem(this);
      }
      this.owner.saveItem(this);
      return true;
   }
   function putItemAtAir(Void)
   {
      this.oldDepth = this.owner.getNextAirDepths();
      this.swapDepths(this.oldDepth);
      this.loc_pos = "air";
      this.owner.saveItem(this);
      return true;
   }
   function returnItemAtFloor(Void)
   {
      CLogger.trace("returnItemAtFloor = " + this.loc_pos + "  " + this.name + " old = " + this.oldDepth + " cur = " + this.getDepth());
      if(this.no_busy)
      {
         if(this.oldCrd != undefined)
         {
            this._x = this.oldCrd.x;
            this._y = this.oldCrd.y;
         }
      }
      else
      {
         this.owner.grid_mc.moveToNode(this,this.node);
      }
      this.resetChildItems();
   }
   function returnItemAtWall(Void)
   {
      CLogger.trace("returnItemAtWall = " + this.loc_pos + "  " + this.name + " old = " + this.oldDepth + " cur = " + this.getDepth());
      this.swapDepths(this.oldDepth);
      if(this.oldCrd != undefined)
      {
         this._x = this.oldCrd.x;
         this._y = this.oldCrd.y;
      }
   }
   function returnItemAtAir(Void)
   {
      CLogger.trace("returnItemAtAir = " + this.loc_pos + "  " + this.name + " old = " + this.oldDepth + " cur = " + this.getDepth());
      this.swapDepths(this.oldDepth);
      if(this.oldCrd != undefined)
      {
         this._x = this.oldCrd.x;
         this._y = this.oldCrd.y;
      }
   }
   function revers(Void)
   {
      if(this.owner_mc != null)
      {
         return this.reversForItem();
      }
      if(this.loc == "floor")
      {
         return this.reversForFloor();
      }
      if(this.loc == "wall" || this.loc == "air")
      {
         return this.reversForWalls();
      }
      if(this.loc == "all")
      {
         if(this.loc_pos == "floor")
         {
            return this.reversForFloor();
         }
         if(this.loc_pos == "wall")
         {
            return this.reversForWalls();
         }
         return false;
      }
   }
   function loadRevers(Void)
   {
      this.busy = this.repleaseArray(this.busy);
      this.put_area = this.repleaseArray(this.put_area);
      this.scale = this._xscale = - this.scale;
      this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
      this.repleaseItemsBusy("load");
   }
   function reversForItem(__type)
   {
      var _loc4_ = this.owner_mc;
      this.owner_mc.clearObjectBusy(this);
      this.busy = this.repleaseArray(this.busy);
      var _loc3_ = _loc4_.isNodeFreeForObject(this.node,this);
      if(_loc3_)
      {
         this.scale = this._xscale = - this.scale;
      }
      else
      {
         this.busy = this.repleaseArray(this.busy);
      }
      this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
      _loc4_.moveToNode(this,this.node,null,null,this.level_num,__type);
      var _loc2_;
      if(this.put_area != null && this.put_area.length > 0 && __type == null)
      {
         this.put_area = this.repleaseArray(this.put_area);
         this.put_busy = new Array();
         _loc2_ = 0;
         while(_loc2_ < this.put_area.length)
         {
            this.fillAreaArray(this.put_area[_loc2_]);
            _loc2_ = _loc2_ + 1;
         }
         this.calculateItemsDepths();
      }
      this.itemRollOver();
      return _loc3_;
   }
   function reversForFloor(Void)
   {
      var _loc3_;
      if(this.no_busy)
      {
         this.itemRollOver();
         this._xscale = - this.scale;
         _loc3_ = this.owner.getHittedSurfaceByMc(this);
         if(_loc3_)
         {
            this._xscale = this.scale;
            return false;
         }
         this.scale = this._xscale;
         this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
         return true;
      }
      this.owner.grid_mc.clearObjectBusy(this);
      this.busy = this.repleaseArray(this.busy);
      this.put_area = this.repleaseArray(this.put_area);
      var _loc2_ = this.owner.grid_mc.isNodeFreeForObject(this.node,this);
      if(_loc2_)
      {
         this.scale = this._xscale = - this.scale;
         this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
         this._parent.saveItem(this);
      }
      else
      {
         this.busy = this.repleaseArray(this.busy);
         this.put_area = this.repleaseArray(this.put_area);
      }
      this.owner.grid_mc.moveToNode(this,this.node);
      if(_loc2_)
      {
         this.repleaseItemsBusy("no");
         this.resetChildItems();
      }
      this.itemRollOver();
      return _loc2_;
   }
   function reversForWalls(Void)
   {
      this.scale = this._xscale = - this.scale;
      this.container_mc.flip_mc.gotoAndStop(this.scale != 100 ? 2 : 1);
      this._parent.saveItem(this);
      this.itemRollOver();
      return true;
   }
   function repleaseArray(__arr)
   {
      var _loc6_ = new Array();
      var _loc1_ = 0;
      var _loc3_;
      while(_loc1_ < __arr.length)
      {
         _loc3_ = {x:__arr[_loc1_].y,y:__arr[_loc1_].x};
         _loc6_.push(_loc3_);
         _loc1_ = _loc1_ + 1;
      }
      return _loc6_;
   }
   function repleaseItemsBusy(__type)
   {
      this.put_busy = new Array();
      var _loc2_ = 0;
      while(_loc2_ < this.put_area.length)
      {
         this.fillAreaArray(this.put_area[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
      this.calculateItemsDepths();
      if(this._parent.sType == "crib_chat")
      {
         return undefined;
      }
      _loc2_ = this.item_arr.length;
      var _loc4_;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc4_ = this.item_arr[_loc2_].node.x;
         _loc3_ = this.item_arr[_loc2_].node.y;
         this.item_arr[_loc2_].node.x = _loc3_;
         this.item_arr[_loc2_].node.y = _loc4_;
         this.item_arr[_loc2_].reversForItem(__type);
         _loc2_ = _loc2_ - 1;
      }
   }
   function getNodeAtCrd(__crd)
   {
      var _loc2_ = new Object({x:0,y:0});
      var _loc3_ = {x:this.node.x,y:this.node.y};
      _loc2_.x = this.owner.grid_mc.getNodeAtCrd(__crd).x - _loc3_.x;
      _loc2_.y = this.owner.grid_mc.getNodeAtCrd(__crd).y - _loc3_.y;
      return _loc2_;
   }
   function getCrdForNode(__node)
   {
      var _loc2_ = new Object({x:0,y:0});
      if(__node == undefined)
      {
         return _loc2_;
      }
      _loc2_.x = (__node.x - __node.y) * this.nodeWidth / 2;
      _loc2_.y = (__node.x + __node.y) * this.nodeHeight / 2;
      return _loc2_;
   }
   function getCrdForGridNode(__node)
   {
      var _loc2_ = {x:__node.x,y:__node.y};
      _loc2_.x = __node.x + this.node.x;
      _loc2_.y = __node.y + this.node.y;
      return this.owner.grid_mc.getCrdForNode(_loc2_);
   }
   function isNodeFree(__n)
   {
      if(__n == null)
      {
         return false;
      }
      if(this.put_busy[__n.x + ":" + __n.y] == null)
      {
         return false;
      }
      return !this.put_busy[__n.x + ":" + __n.y].busy;
   }
   function isNodeFreeForObject(__n, __mc)
   {
      if(__n == null)
      {
         return false;
      }
      var _loc7_ = __mc.busy.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc7_)
      {
         if(this.isNodeFree({x:Number(__n.x + __mc.busy[_loc2_].x),y:Number(__n.y + __mc.busy[_loc2_].y)}) == false)
         {
            return false;
         }
         _loc2_ = _loc2_ + 1;
      }
      return true;
   }
   function moveToNode(__mc, __n, _obj, __xml, __level, __saveType)
   {
      if(__mc == null || __n == null)
      {
         return undefined;
      }
      var _loc10_ = this.getCrdForGridNode(__n);
      var _loc8_;
      var _loc3_;
      var _loc4_;
      if(_loc10_ != undefined)
      {
         __mc._x = _loc10_.x;
         __mc._y = _loc10_.y;
         if(__mc.busy != undefined)
         {
            _loc8_ = __mc.busy.length;
            _loc3_ = 0;
            while(_loc3_ < _loc8_)
            {
               _loc4_ = {x:__n.x + __mc.busy[_loc3_].x,y:__n.y + __mc.busy[_loc3_].y};
               this.setNodeBusy(_loc4_,__mc,_obj);
               _loc3_ = _loc3_ + 1;
            }
         }
         __mc.node = __n;
         __mc.owner_mc = this;
         __mc.tmp_owner_mc = null;
         __mc.level_num = __level;
         __mc.loc_pos = null;
         this.changeDepth(__mc,__n);
         if(__saveType != "no")
         {
            this.owner.saveItem(__mc,__xml);
         }
         _loc3_ = 0;
         while(_loc3_ < this.item_arr.length)
         {
            if(__mc == this.item_arr[_loc3_])
            {
               return undefined;
            }
            _loc3_ = _loc3_ + 1;
         }
         this.item_arr.push(__mc);
      }
   }
   function setNodeFree(__n, __clip)
   {
      if(__n == null)
      {
         return undefined;
      }
      this.put_busy[__n.x + ":" + __n.y].busy = false;
   }
   function setNodeBusy(__n, __clip, __obj)
   {
      if(__n == null)
      {
         return undefined;
      }
      var _loc2_ = this.put_busy[__n.x + ":" + __n.y];
      _loc2_.busy = true;
      _loc2_.mc = __clip;
   }
   function clearObjectBusy(__mc)
   {
      var _loc7_;
      var _loc3_;
      var _loc4_;
      if(__mc.busy != null)
      {
         _loc7_ = __mc.busy.length;
         _loc3_ = 0;
         while(_loc3_ < _loc7_)
         {
            if(__mc.node != undefined)
            {
               _loc4_ = {x:__mc.node.x + __mc.busy[_loc3_].x,y:__mc.node.y + __mc.busy[_loc3_].y};
               this.setNodeFree(_loc4_,__mc);
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      __mc.tmp_owner_mc = __mc.owner_mc;
      __mc.owner_mc = null;
      _loc3_ = 0;
      while(_loc3_ < this.item_arr.length)
      {
         if(__mc == this.item_arr[_loc3_])
         {
            this.item_arr.splice(_loc3_,1);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function fillArea(__node)
   {
      if(this.putarea_mc == null)
      {
         this.createEmptyMovieClip("putarea_mc",100);
      }
      var __c = 16711680;
      var crd = this.getCrdForNode(__node);
      var nodeWidth = this.nodeWidth;
      var nodeHeight = this.nodeHeight;
      with(this.putarea_mc)
      {
         lineStyle(0,__c,0);
         beginFill(__c,0);
         moveTo(crd.x - nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y - nodeHeight / 2);
         lineTo(crd.x + nodeWidth / 2,crd.y);
         lineTo(crd.x,crd.y + nodeHeight / 2);
         lineTo(crd.x - nodeWidth / 2,crd.y);
         endFill();
      }
      this.fillAreaArray(__node);
   }
   function fillAreaArray(__node)
   {
      this.put_busy[__node.x + ":" + __node.y] = new grid.CNode(__node.x,__node.y);
      this.put_busy[__node.x + ":" + __node.y].depths = this.getGlobalDepths(__node);
   }
   function calculateItemsDepths(Void)
   {
      var _loc3_ = new Array();
      for(var _loc4_ in this.put_busy)
      {
         _loc3_.push(this.put_busy[_loc4_].depths);
      }
      _loc3_.sort(Array.NUMERIC);
      var _loc2_ = 0;
      while(_loc2_ < _loc3_.length)
      {
         for(_loc4_ in this.put_busy)
         {
            if(_loc3_[_loc2_] == this.put_busy[_loc4_].depths)
            {
               this.put_busy[_loc4_].depths = _loc2_ + 1;
            }
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getGlobalDepths(__node)
   {
      var _loc5_ = {x:__node.x,y:__node.y};
      var _loc4_ = __node.x + this.node.x;
      var _loc3_ = __node.y + this.node.y;
      return this.owner.grid_mc.getDepthForNode({x:_loc4_,y:_loc3_});
   }
   function changeDepth(__mc, __node)
   {
      var _loc3_ = this.put_busy[__node.x + ":" + __node.y].depths;
      __mc.oldDepth = this.getThisDepth() + _loc3_;
      __mc.swapDepths(__mc.oldDepth);
   }
   function getThisDepth(Void)
   {
      return this.owner.grid_mc.getDepthForNode(this.node);
   }
   function getDragDepth(__mc)
   {
      var _loc2_ = this.put_busy[__mc.node.x + ":" + __mc.node.y].depths;
      return this.owner.getDragDepth() + _loc2_;
   }
}
