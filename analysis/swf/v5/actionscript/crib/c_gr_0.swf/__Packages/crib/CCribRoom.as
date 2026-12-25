class crib.CCribRoom extends crib.CCribData
{
   var ChatPluginMng;
   var DRAG_DEPTH;
   var FLOOR_DEPTH;
   var IS_CLICK;
   var ITEM_DEPTH;
   var WALL_DEPTH;
   var _DataMng;
   var _xmouse;
   var _ymouse;
   var aniItems_array;
   var attachMovie;
   var grid_mc;
   var itemCnt;
   var items_array;
   var layout_mc;
   var message_cl;
   var room_screen_id;
   var root_mc;
   var sType;
   var screen_xml;
   var toolBar_mc;
   var user_cls;
   var wrapper_mc;
   function CCribRoom()
   {
      super();
   }
   function setData(__obj)
   {
      super.setData(__obj);
   }
   function init(Void)
   {
      super.init();
   }
   function createRoom(Void)
   {
      super.createRoom();
      this.itemCnt = 0;
      this.items_array = new Array();
      this.aniItems_array = new Array();
   }
   function onCreateRoom(Void)
   {
      super.onCreateRoom();
      var _loc22_ = utils.xml.CXMLUtils.findChildByName(this.screen_xml,"items",true);
      var _loc4_ = utils.xml.CXMLUtils.findChildrenByName(_loc22_,"item",true);
      var _loc16_ = new Array();
      var _loc17_ = new Array();
      var _loc20_ = new Array();
      var _loc18_ = new Array();
      var _loc19_ = new Array();
      var _loc21_ = _loc4_.length;
      var _loc3_ = 0;
      var _loc9_;
      var _loc15_;
      var _loc14_;
      var _loc10_;
      var _loc5_;
      var _loc13_;
      var _loc8_;
      var _loc6_;
      var _loc7_;
      while(_loc3_ < _loc21_)
      {
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"id","");
         _loc15_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"x");
         _loc14_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"y");
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"scale",100);
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"loc","");
         _loc13_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"depths",null);
         _loc8_ = utils.xml.CXMLUtils.getAttributeAsString(_loc4_[_loc3_],"is_owner","");
         _loc6_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc4_[_loc3_],"l",null);
         _loc7_ = this._DataMng.getItemData(_loc9_);
         if(_loc5_ == "air")
         {
            _loc19_.push({xml:_loc4_[_loc3_],depths:_loc13_,startDepths:this.grid_mc.getHighestDepth()});
         }
         else if(_loc7_.no_busy)
         {
            _loc16_.push({xml:_loc4_[_loc3_],depths:_loc13_,startDepths:this.FLOOR_DEPTH});
         }
         else if(_loc5_ == "wall")
         {
            _loc17_.push({xml:_loc4_[_loc3_],depths:_loc13_,startDepths:this.WALL_DEPTH});
         }
         else if(_loc8_ == "" && _loc6_ == null && !_loc7_.no_busy)
         {
            _loc20_.push({xml:_loc4_[_loc3_]});
         }
         else if(_loc8_ != "" || _loc6_ != null)
         {
            _loc18_.push({xml:_loc4_[_loc3_]});
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc17_.sortOn("depths",Array.NUMERIC);
      _loc16_.sortOn("depths",Array.NUMERIC);
      this.initPutItems(_loc16_);
      this.initPutItems(_loc17_);
      this.initPutItems(_loc20_);
      this.initPutItems(_loc18_);
      this.initPutItems(_loc19_);
      this.saveXMLData();
      this.wrapper_mc.checkLoadAllRoom(this.room_screen_id);
   }
   function initPutItems(__arr)
   {
      var _loc13_ = __arr.length;
      var _loc3_ = 0;
      var _loc2_;
      var _loc6_;
      var _loc8_;
      var _loc5_;
      var _loc10_;
      var _loc9_;
      var _loc7_;
      var _loc11_;
      var _loc4_;
      while(_loc3_ < _loc13_)
      {
         _loc2_ = __arr[_loc3_].xml;
         _loc6_ = __arr[_loc3_].startDepths;
         _loc8_ = _loc6_ != null ? _loc6_ + _loc3_ : null;
         _loc5_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"id","");
         _loc10_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"x");
         _loc9_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"y");
         _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"scale",100);
         _loc11_ = utils.xml.CXMLUtils.getAttributeAsString(_loc2_,"is_owner","");
         _loc4_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc2_,"l",null);
         if(_loc11_ && _loc4_ == null)
         {
            _loc4_ = 1;
         }
         if(!this.checkItemAtProfile(_loc5_) && this.sType == "crib" && !Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
         {
            _loc2_.removeNode();
         }
         else
         {
            this.putItem(_loc5_,_loc10_,_loc9_,_loc7_,_loc2_,null,_loc8_,_loc4_);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function putItem(id, x, y, scale, __xml, __fill_mc, __depths, __level, __ord)
   {
      var _loc7_;
      var _loc2_ = this._DataMng.getItemData(id);
      if(_loc2_ == null)
      {
         return false;
      }
      var _loc11_ = {x:x,y:y};
      this.toolBar_mc.globalToLocal(_loc11_);
      var _loc6_ = this.getHittedSurface(x,y,_loc2_,scale,__level);
      if(_loc6_ == null)
      {
         return false;
      }
      var _loc3_;
      if(_loc6_.put_2)
      {
         _loc7_ = this.putItemAtItem(_loc2_,_loc6_,x,y,scale,__xml,__level != null ? __level : _loc6_.level_num + 1,__ord);
      }
      else
      {
         _loc3_ = _loc6_.hitObj;
         switch(_loc2_.loc)
         {
            case "air":
               if(_loc3_.loc == "floor" || _loc3_.loc == "wall")
               {
                  _loc7_ = this.putItemAtAir(_loc2_,x,y,scale,__depths,__ord);
               }
               break;
            case "all":
               if(_loc2_.isPaint)
               {
                  _loc6_[_loc3_.fun](_loc2_,_loc3_.id);
                  if(this.sType != "crib_chat" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
                  {
                     this.ChatPluginMng.onPutItem(_loc2_.id,x,y,null,null,this.room_screen_id);
                  }
               }
               else if(_loc3_.loc == "floor")
               {
                  _loc7_ = this.putItemAtFloor(_loc2_,x,y,scale,__fill_mc,__depths,__ord);
               }
               else if(_loc3_.loc == "wall")
               {
                  _loc7_ = this.putItemAtWall(_loc2_,x,y,scale,_loc3_.id,__depths,__ord);
               }
               break;
            case "floor":
               if(_loc3_.loc == _loc2_.loc)
               {
                  if(_loc2_.isPaint)
                  {
                     _loc6_[_loc3_.fun](_loc2_,_loc3_.id,true);
                     if(this.sType != "crib_chat" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
                     {
                        this.ChatPluginMng.onPutItem(_loc2_.id,x,y,null,null,this.room_screen_id);
                     }
                  }
                  else
                  {
                     _loc7_ = this.putItemAtFloor(_loc2_,x,y,scale,__fill_mc,__depths,__ord);
                  }
               }
               break;
            case "wall":
               if(_loc3_.loc == _loc2_.loc)
               {
                  if(_loc2_.isPaint)
                  {
                     _loc6_[_loc3_.fun](_loc2_,_loc3_.id);
                     if(this.sType != "crib_chat" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
                     {
                        this.ChatPluginMng.onPutItem(_loc2_.id,x,y,null,null,this.room_screen_id);
                     }
                  }
                  else
                  {
                     _loc7_ = this.putItemAtWall(_loc2_,x,y,scale,_loc3_.id,__depths,__ord);
                  }
               }
         }
         if(_loc7_ == null)
         {
            __xml.removeNode();
         }
         else
         {
            this.saveItem(_loc7_,__xml);
         }
      }
      if(this.sType == "crib_v" || this.sType == "crib_chat")
      {
         return true;
      }
      if(_loc7_ != null)
      {
         this.toolBar_mc.updateCounter(id,0,1);
      }
      return true;
   }
   function getHittedSurface(x, y, _item, __scale, __level)
   {
      var _loc5_ = this.getSortItemMcArr();
      var _loc6_ = _loc5_.length;
      if(__scale != null && __level == null)
      {
         return this.layout_mc.checkHitTest(x,y,_item);
      }
      var _loc3_;
      var _loc2_;
      if(!_item.put_1 && !_item.no_busy && _item.loc != "air" && _item.loc != "wall")
      {
         _loc3_ = 0;
         while(_loc3_ < _loc6_)
         {
            _loc2_ = _loc5_[_loc3_].mc;
            if(_loc2_.put_2 && _loc2_ != _item)
            {
               if(_loc2_.checkHitTest(x,y))
               {
                  if(_item.isPaint)
                  {
                     return null;
                  }
                  if(_item.item_arr.length != 0 && _item.item_arr.length != null && _loc2_.level_num == 0)
                  {
                     return null;
                  }
                  return _loc2_;
               }
            }
            _loc3_ = _loc3_ + 1;
         }
      }
      return this.layout_mc.checkHitTest(x,y,_item);
   }
   function getHittedSurfaceByMc(__mc)
   {
      return this.layout_mc.isMcHitWall(__mc);
   }
   function putItemAtItem(objItem, surface, x, y, scale, __xml, __level, __ord)
   {
      var _loc2_ = null;
      var _loc4_ = {x:x,y:y};
      var _loc3_ = surface.getNodeAtCrd(_loc4_);
      var _loc10_ = this.getLastItemCnt();
      if(__ord != null && _loc10_ != __ord)
      {
         _loc10_ = __ord;
      }
      _loc2_ = this.attachMovie("item_mc","item_" + _loc10_,this.ITEM_DEPTH + _loc10_,{data:objItem,node:{x:-1,y:-1},cnt:_loc10_,level_num:__level});
      if(scale != null && scale < 0)
      {
         _loc2_.loadRevers();
      }
      else if(!surface.isNodeFreeForObject(_loc3_,objItem))
      {
         _loc2_.removeMovieClip();
         return null;
      }
      surface.moveToNode(_loc2_,_loc3_,null,__xml,__level);
      if(_loc2_ != null)
      {
         this.items_array.push(_loc2_);
      }
      return _loc2_;
   }
   function putItemAtFloor(objItem, x, y, scale, __fill_mc, __depths, __ord)
   {
      var _loc2_ = null;
      var _loc10_ = true;
      var _loc5_ = this.grid_mc.getNodeAtCrd({x:x,y:y});
      var _loc11_ = this.getLastItemCnt();
      if(__ord != null && __ord != _loc11_)
      {
         _loc11_ = __ord;
      }
      var _loc6_ = __depths != null ? __depths : this.getNextFloorDepths();
      if(objItem.no_busy)
      {
         _loc2_ = this.attachMovie("item_mc","item_" + _loc11_,_loc6_,{data:objItem,node:{x:-1,y:-1},cnt:_loc11_});
         if(scale != null && scale < 0)
         {
            _loc2_.loadRevers();
         }
         else if(!this.grid_mc.isNodeFreeForObject(_loc5_,objItem))
         {
            _loc2_.removeMovieClip();
            return null;
         }
         _loc2_._x = x;
         _loc2_._y = y;
      }
      else
      {
         _loc2_ = this.attachMovie("item_mc","item_" + _loc11_,this.ITEM_DEPTH + _loc11_,{data:objItem,node:_loc5_,cnt:_loc11_,level_num:0});
         if(scale != null && scale < 0)
         {
            _loc2_.loadRevers();
         }
         else if(!this.grid_mc.isNodeFreeForObject(_loc5_,objItem))
         {
            _loc2_.removeMovieClip();
            return null;
         }
         this.grid_mc.moveToNode(_loc2_,_loc5_);
      }
      if(_loc2_ != null)
      {
         _loc2_.loc_pos = "floor";
         this.items_array.push(_loc2_);
      }
      return _loc2_;
   }
   function putItemAtWall(objItem, x, y, scale, __id, __depths, __ord)
   {
      var _loc4_ = __depths != null ? __depths : this.getNextWallDepths();
      var _loc9_ = this.getLastItemCnt();
      if(__ord != null && __ord != _loc9_)
      {
         _loc9_ = __ord;
      }
      var _loc2_ = this.attachMovie("item_mc","item_" + _loc9_,_loc4_,{data:objItem,cnt:_loc9_,node:{x:-1,y:-1}});
      _loc2_._x = x;
      _loc2_._y = y;
      this.items_array.push(_loc2_);
      var _loc3_;
      if(scale != null)
      {
         _loc2_.scale = _loc2_._xscale = scale;
      }
      else
      {
         _loc3_ = __id % 2 != 0 ? 100 : -100;
         if(_loc3_ != _loc2_.scale)
         {
            _loc2_.reversForWalls();
         }
      }
      _loc2_.loc_pos = "wall";
      return _loc2_;
   }
   function putItemAtAir(objItem, x, y, scale, __depths, __ord)
   {
      var _loc4_ = __depths != null ? __depths : this.getNextAirDepths();
      var _loc8_ = this.getLastItemCnt();
      if(__ord != null && __ord != _loc8_)
      {
         _loc8_ = __ord;
      }
      var _loc2_ = this.attachMovie("item_mc","item_" + _loc8_,_loc4_,{data:objItem,cnt:_loc8_,node:{x:-1,y:-1}});
      _loc2_._x = x;
      _loc2_._y = y;
      this.items_array.push(_loc2_);
      if(scale != null && scale < 0)
      {
         _loc2_.scale = _loc2_._xscale = scale;
      }
      _loc2_.loc_pos = "air";
      return _loc2_;
   }
   function putItemForChat(__id, __x, __y, __ord, __scalse)
   {
      var _loc2_ = this["item_" + __ord];
      if(_loc2_ == null)
      {
         this.putItem(__id,__x,__y,null,null,null,null,null,__ord);
      }
      else if(_loc2_._x != __x || _loc2_._y != __y)
      {
         this.onDragItem(_loc2_);
         _loc2_.stopDragItem(__x,__y);
      }
      else if(_loc2_.scale != __scalse)
      {
         _loc2_.revers();
      }
   }
   function updateRemovedItem(__id)
   {
      var _loc4_ = new Array();
      var _loc5_ = this.items_array.length;
      var _loc3_ = 0;
      while(_loc3_ < _loc5_)
      {
         if(this.items_array[_loc3_].id == __id)
         {
            _loc4_.push(this.items_array[_loc3_]);
         }
         _loc3_ = _loc3_ + 1;
      }
      if(_loc4_.length == 0)
      {
         return undefined;
      }
      var _loc8_ = this.toolBar_mc.mcMenu.getItemsNode(__id);
      var _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc8_,"total",0);
      if(_loc7_ > _loc4_.length)
      {
         return undefined;
      }
      if(_loc4_.length == _loc7_)
      {
         _loc5_ = _loc4_.length;
      }
      else
      {
         _loc5_ = _loc4_.length - _loc7_;
      }
      _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc5_)
      {
         _loc2_ = _loc4_[_loc3_];
         if(_loc2_.id == __id)
         {
            if(_loc2_.owner_mc != null)
            {
               _loc2_.owner_mc.clearObjectBusy(_loc2_);
            }
            else
            {
               this.grid_mc.clearObjectBusy(_loc2_);
            }
            this.removeItem(_loc4_[_loc3_],true);
         }
         _loc3_ = _loc3_ + 1;
      }
   }
   function removeItemForChat(__ord)
   {
      var _loc2_ = this["item_" + __ord];
      this.onDragItem(_loc2_);
      this.clearItem(_loc2_);
   }
   function onDragItem(__mc)
   {
      if(this.sType == "crib_chat")
      {
         __mc.level_num = 0;
         __mc.item_arr.splice(0);
      }
      if(__mc.owner_mc != null)
      {
         __mc.owner_mc.clearObjectBusy(__mc);
      }
      else
      {
         this.grid_mc.clearObjectBusy(__mc);
      }
   }
   function addItem(__obj)
   {
      if(this.sType == "crib_v" || this.sType == "crib_chat")
      {
         return undefined;
      }
      var _loc2_ = utils.xml.CXMLUtils.findChildByName(this.screen_xml,"items",true);
      if(_loc2_ == null)
      {
         _loc2_ = this.user_cls.addNewNode(this.screen_xml,"items");
      }
      var _loc3_ = new XML("<item />").firstChild;
      _loc2_.appendChild(_loc3_);
      return _loc3_;
   }
   function delItem(__obj)
   {
      __obj.data_xml.removeNode();
   }
   function saveItem(__obj, __xml, __noSend)
   {
      if(__xml != null && __obj != null)
      {
         __obj.data_xml = __xml;
      }
      if(this.sType == "crib_chat" || __obj == null)
      {
         return undefined;
      }
      var _loc3_ = __obj.data_xml != null ? __obj.data_xml : this.addItem(__obj);
      _loc3_.attributes.id = __obj.id;
      _loc3_.attributes.x = Math.round(__obj._x);
      _loc3_.attributes.y = Math.round(__obj._y);
      _loc3_.attributes.scale = __obj.scale;
      if(__obj.no_busy || __obj.loc_pos == "wall" || __obj.loc_pos == "air")
      {
         _loc3_.attributes.depths = __obj.getDepth();
      }
      else
      {
         delete _loc3_.attributes.depths;
      }
      if(__obj.loc_pos == "wall" || __obj.loc_pos == "air")
      {
         _loc3_.attributes.loc = __obj.loc_pos;
      }
      else
      {
         delete _loc3_.attributes.loc;
      }
      if(__obj.owner_mc != null)
      {
         _loc3_.attributes.l = __obj.level_num;
      }
      else
      {
         delete _loc3_.attributes.l;
      }
      if(__obj.level_num != null && _loc3_.attributes.is_owner != null)
      {
         delete _loc3_.attributes.is_owner;
      }
      __obj.data_xml = _loc3_;
      if(this.sType != "crib_chat" && Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")) && __noSend != "1")
      {
         this.ChatPluginMng.onPutItem(__obj.id,__obj._x,__obj._y,__obj.cnt,__obj.scale,this.room_screen_id);
      }
   }
   function removeItem(clip, __bln)
   {
      this.toolBar_mc.showMessage("");
      var _loc4_ = clip.item_arr.length;
      var _loc2_ = _loc4_ - 1;
      while(_loc2_ >= 0)
      {
         if(this.clearItem(clip.item_arr[_loc2_],__bln))
         {
            clip.item_arr.splice(_loc2_,1);
         }
         _loc2_ = _loc2_ - 1;
      }
      return this.clearItem(clip,__bln);
   }
   function clearItem(__mc, __bln)
   {
      var _loc4_ = this.items_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(__mc == this.items_array[_loc2_])
         {
            if(this.sType != "crib_chat")
            {
               if(__bln == null)
               {
                  this.toolBar_mc.updateCounter(__mc.id,0,-1);
               }
               if(Boolean(utils.storages.CStaticStorage.getData("IS_CRIB_CHAT")))
               {
                  this.ChatPluginMng.onRemoveItem(__mc.cnt,this.room_screen_id);
               }
               this.delItem(this.items_array[_loc2_]);
            }
            __mc.container_mc.removeIt();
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
      var _loc4_ = this.items_array.length != null ? this.items_array.length : 0;
      var _loc2_ = _loc4_ - 1;
      var _loc3_;
      while(_loc2_ >= 0)
      {
         _loc3_ = this.items_array[_loc2_];
         if(this.sType != "crib_chat")
         {
            this.toolBar_mc.updateCounter(_loc3_.id,0,-1);
            this.delItem(this.items_array[_loc2_]);
         }
         _loc3_.container_mc.removeIt();
         _loc3_.removePhantom();
         _loc3_.removeMovieClip();
         this.items_array.splice(_loc2_,1);
         _loc2_ = _loc2_ - 1;
      }
      this.items_array = new Array();
      utils.xml.CXMLUtils.findChildByName(this.screen_xml,"items",true).removeNode();
   }
   function getNextWallDepths(Void)
   {
      var _loc4_ = this.items_array.length;
      var _loc3_ = [this.WALL_DEPTH];
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.items_array[_loc2_].loc_pos == "wall")
         {
            _loc3_.push(this.items_array[_loc2_].getDepth());
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sortOn("",Array.NUMERIC);
      return _loc3_[_loc3_.length - 1] + 1;
   }
   function getNextAirDepths(Void)
   {
      var _loc4_ = this.items_array.length;
      var _loc3_ = [this.grid_mc.getHighestDepth() + 1000];
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.items_array[_loc2_].loc_pos == "air")
         {
            _loc3_.push(this.items_array[_loc2_].getDepth());
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sortOn("",Array.NUMERIC);
      return _loc3_[_loc3_.length - 1] + 1;
   }
   function getNextFloorDepths(Void)
   {
      var _loc4_ = this.items_array.length;
      var _loc3_ = [this.FLOOR_DEPTH];
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.items_array[_loc2_].no_busy)
         {
            _loc3_.push(this.items_array[_loc2_].getDepth());
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sortOn("",Array.NUMERIC);
      return _loc3_[_loc3_.length - 1] + 1;
   }
   function getLastItemCnt(Void)
   {
      var _loc4_ = this.items_array.length;
      var _loc3_ = [this.FLOOR_DEPTH];
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(this.items_array[_loc2_].cnt != null)
         {
            _loc3_.push(this.items_array[_loc2_].cnt);
         }
         _loc2_ = _loc2_ + 1;
      }
      _loc3_.sortOn("",Array.NUMERIC);
      return _loc3_[_loc3_.length - 1] + 1;
   }
   function getItemById(__id)
   {
      var _loc4_ = new Array();
      var _loc5_ = this.items_array.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.items_array[_loc2_];
         if(_loc3_.id == __id)
         {
            _loc4_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function getItemUnique(__id)
   {
      var _loc4_ = new Array();
      var _loc5_ = this.items_array.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.items_array[_loc2_];
         if(parseInt(_loc3_.id) == parseInt(__id))
         {
            _loc4_.push(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function getSortItemMcArr(Void)
   {
      var _loc4_ = new Array();
      var _loc5_ = new Array();
      var _loc9_ = this.items_array.length;
      var _loc3_ = 0;
      var _loc2_;
      while(_loc3_ < _loc9_)
      {
         _loc2_ = this.items_array[_loc3_];
         if(_loc2_.level_num != null)
         {
            if(_loc2_.level_num == 0)
            {
               _loc5_.push({mc:_loc2_,level_num:_loc2_.level_num,d_num:_loc2_.getDepth()});
            }
            else
            {
               _loc4_.push({mc:_loc2_,level_num:_loc2_.level_num});
            }
         }
         _loc3_ = _loc3_ + 1;
      }
      _loc5_.sortOn("d_num",Array.NUMERIC | Array.DESCENDING);
      _loc4_.sortOn("level_num",Array.NUMERIC | Array.DESCENDING);
      _loc3_ = 0;
      while(_loc3_ < _loc4_.length)
      {
         _loc5_.push(_loc4_[_loc3_]);
         _loc3_ = _loc3_ + 1;
      }
      return _loc5_;
   }
   function onReleaseFillObject(__obj)
   {
      var _loc2_ = this.root_mc.cursor_mc;
      var _loc3_ = __obj.getMcFill();
      var _loc6_ = __obj.getItem();
      _loc3_.busy = _loc6_.busy;
      this.toolBar_mc.setSecurity(false);
      var _loc4_ = this.toolBar_mc.getRBin();
      if(_loc4_.hitTest(_loc2_._x,_loc2_._y,true))
      {
         _loc4_.mcBlick.play();
         _loc4_.mcOwer.gotoAndStop(1);
         this.toolBar_mc.showMessage("");
         __obj.deleteObgect();
         return undefined;
      }
      if(this.toolBar_mc.chechHitTest(_loc2_._x,_loc2_._y) && _loc6_.isPaint)
      {
         __obj.deleteObgect();
         return undefined;
      }
      this.putItem(_loc6_.id,_loc3_._x,_loc3_._y,null,null,_loc3_);
      __obj.deleteObgect();
   }
   function dispatchRightClick(Void)
   {
      if(!this.isMovingItem() || this.IS_CLICK)
      {
         return undefined;
      }
      var _loc4_ = this.items_array.length;
      var _loc6_ = 0;
      var _loc3_;
      var _loc7_;
      while(_loc6_ < _loc4_)
      {
         _loc3_ = this.items_array[_loc6_];
         _loc7_ = _loc3_.container_mc.hit_mc == null ? _loc3_ : _loc3_.container_mc.hit_mc;
         if(_loc3_.loc_pos == "air")
         {
            if(_loc7_.hitTest(this._xmouse,this._ymouse,true))
            {
               this.reversItem(_loc3_);
               return undefined;
            }
         }
         _loc6_ = _loc6_ + 1;
      }
      _loc3_ = null;
      _loc6_ = 0;
      var _loc5_;
      var _loc8_;
      var _loc2_;
      while(_loc6_ < _loc4_)
      {
         _loc5_ = this.items_array[_loc6_];
         _loc8_ = _loc5_.item_arr.length;
         _loc2_ = 0;
         while(_loc2_ < _loc4_)
         {
            _loc3_ = _loc5_.item_arr[_loc2_];
            if(_loc3_.hitTest(this._xmouse,this._ymouse,false))
            {
               this.reversItem(_loc3_);
               return undefined;
            }
            _loc2_ = _loc2_ + 1;
         }
         _loc6_ = _loc6_ + 1;
      }
      _loc6_ = 0;
      while(_loc6_ < _loc4_)
      {
         _loc3_ = this.items_array[_loc6_];
         _loc7_ = _loc3_.container_mc.hit_mc == null ? _loc3_ : _loc3_.container_mc.hit_mc;
         if(_loc7_.hitTest(this._xmouse,this._ymouse,true))
         {
            this.reversItem(_loc3_);
            return undefined;
         }
         _loc6_ = _loc6_ + 1;
      }
   }
   function reversItem(__mc)
   {
      if(!__mc.revers())
      {
         this.toolBar_mc.showMessage(this.message_cl.getMsgById("crib_living_rev"));
      }
   }
   function reorgAniItems(drag)
   {
      var _loc5_ = this.aniItems_array.length;
      var _loc2_ = 0;
      var _loc3_;
      var _loc4_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.aniItems_array[_loc2_].container_mc._btn.getDepth();
         _loc4_ = this.aniItems_array[_loc2_].container_mc._mc.getDepth();
         if(drag)
         {
            if(_loc3_ < _loc4_)
            {
               this.aniItems_array[_loc2_].container_mc._mc.swapDepths(_loc3_);
            }
         }
         else if(_loc3_ > _loc4_)
         {
            this.aniItems_array[_loc2_].container_mc._mc.swapDepths(_loc3_);
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function onItemLoaded(__item)
   {
      var _loc3_;
      var _loc4_;
      if(__item.ani != "0")
      {
         if(__item.container_mc.rid != null && __item.id != __item.container_mc.rid)
         {
            this.removeItem(__item);
         }
         else
         {
            __item.container_mc.putIt();
            _loc3_ = __item.container_mc._btn.getDepth();
            _loc4_ = __item.container_mc._mc.getDepth();
            if(this.toolBar_mc.isShowMenu())
            {
               if(_loc3_ < _loc4_)
               {
                  __item.container_mc._mc.swapDepths(_loc3_);
               }
            }
            else if(_loc3_ > _loc4_)
            {
               __item.container_mc._mc.swapDepths(_loc3_);
            }
            this.aniItems_array.push(__item);
         }
      }
   }
   function dispatchPlayersNode(funkey)
   {
      var _loc3_ = this.aniItems_array.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc3_)
      {
         this.aniItems_array[_loc2_].container_mc.dispatchFunkeyNode(funkey);
         _loc2_ = _loc2_ + 1;
      }
   }
   function checkItemAtProfile(__id)
   {
      var _loc2_ = this.toolBar_mc.mcMenu.getItemsNode(__id);
      var _loc4_ = _loc2_.attributes.total;
      var _loc3_ = _loc2_.attributes.used;
      return _loc2_ != null && _loc3_ < _loc4_;
   }
   function clearRoom(strType)
   {
      super.clearRoom();
      this.removeAllItems();
   }
   function isMovingItem(Void)
   {
      if(!this.sType == "crib")
      {
         return false;
      }
      return this.toolBar_mc.isShowMenu();
   }
   function createPhantom(item)
   {
      return this.toolBar_mc.createPhantom(item);
   }
   function getDragDepth(Void)
   {
      return this.DRAG_DEPTH;
   }
}
