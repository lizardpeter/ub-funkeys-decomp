class user.CUserItemDataProvider
{
   var data_xml;
   var itemDP_arr;
   var items_node;
   var owner_mc;
   var user_cls;
   function CUserItemDataProvider(__xml, __owner)
   {
      this.user_cls = __owner;
      this.owner_mc = this.user_cls.owner;
      this.data_xml = __xml;
      this.items_node = utils.xml.CXMLUtils.findChildByName(this.data_xml,"items",true);
      this.itemDP_arr = new Array();
      if(!this.fixItemsS1())
      {
         this.itemTotalPatch();
      }
      this.createItemDP();
   }
   function createItemDP(Void)
   {
      this.itemDP_arr.removeAll();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         this.addItemDp(_loc3_[_loc2_]);
         _loc2_ = _loc2_ + 1;
      }
   }
   function addItemDp(__xml)
   {
      var _loc2_ = __xml.attributes.id;
      var _loc3_ = this.user_cls._DataMng.getItemData(_loc2_);
      this.getDPArrByCategory(_loc2_).addItem({id:_loc2_,item:_loc3_,xml:__xml});
   }
   function findAndReplaceItemDP(__newItem)
   {
      var _loc5_ = this.getDPArrByCategory(__newItem.id);
      var _loc6_ = _loc5_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc6_)
      {
         _loc3_ = _loc5_.getItemAt(_loc2_);
         if(_loc3_.id == __newItem.id)
         {
            this.replaceItemDP(__newItem,_loc3_,_loc2_);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function replaceItemDP(__newItem, __item, __i)
   {
      var _loc4_ = new Object();
      for(var _loc5_ in __item)
      {
         _loc4_[_loc5_] = __newItem[_loc5_] == null ? __item[_loc5_] : __newItem[_loc5_];
      }
      this.getDPArrByCategory(__newItem.id).replaceItemAt(__i,_loc4_);
   }
   function removeItemDP(__id)
   {
      var _loc3_ = this.getDPArrByCategory(__id);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc3_.getItemAt(_loc2_).id == __id)
         {
            _loc3_.removeItemAt(_loc2_);
            break;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function getItemDPByCategory(__id)
   {
      return this.itemDP_arr[__id];
   }
   function getItemDPAll(Void)
   {
      return this.itemDP_arr;
   }
   function getDPArrByCategory(__id)
   {
      var _loc3_ = this.user_cls._DataMng.getItemData(__id);
      var _loc2_ = _loc3_.type;
      if(this.itemDP_arr[_loc2_] == null)
      {
         this.itemDP_arr[_loc2_] = new Array();
      }
      return this.itemDP_arr[_loc2_];
   }
   function addAllItem(__cnt)
   {
      var _loc6_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc2_;
      var _loc3_;
      var _loc4_;
      for(var _loc7_ in this.user_cls._DataMng.getItemsAll())
      {
         _loc2_ = _loc6_[_loc7_];
         if(_loc2_ == null)
         {
            _loc2_ = this.user_cls.addNewNode(this.items_node,"item");
            _loc2_.attributes.id = _loc7_;
            _loc2_.attributes.total = 1;
            _loc2_.attributes.used = 0;
            this.addItemDp(_loc2_);
         }
         else
         {
            _loc3_ = parseInt(_loc2_.attributes.total);
            _loc4_ = _loc3_ + __cnt <= 99 ? _loc3_ + __cnt : 99;
            _loc2_.attributes.total = _loc4_;
         }
      }
   }
   function addItem(__id, __cnt)
   {
      var _loc2_ = this.findItem(__id);
      var _loc3_;
      var _loc4_;
      if(_loc2_ == null)
      {
         _loc2_ = this.user_cls.addNewNode(this.items_node,"item");
         _loc2_.attributes.id = __id;
         _loc2_.attributes.total = 1;
         _loc2_.attributes.used = 0;
         this.addItemDp(_loc2_);
      }
      else
      {
         _loc3_ = parseInt(_loc2_.attributes.total);
         _loc4_ = _loc3_ + __cnt <= 99 ? _loc3_ + __cnt : 99;
         _loc2_.attributes.total = _loc4_;
      }
      this.owner_mc.QuestMng.checkEvents("getitem",__id);
   }
   function removeItem(__id, __cnt)
   {
      CLogger.trace("User::removeItem: " + __id + " cnt = " + __cnt);
      var _loc2_ = this.findItem(__id);
      if(_loc2_ == null)
      {
         return undefined;
      }
      var _loc5_ = parseInt(_loc2_.attributes.total);
      var _loc3_ = _loc5_ - __cnt >= 0 ? _loc5_ - __cnt : 0;
      CLogger.trace("User::removeItem: oldCnt = " + _loc5_);
      CLogger.trace("User::removeItem: newCnt = " + _loc3_);
      if(_loc3_ == 0)
      {
         this.removeItemDP(__id);
         _loc2_.removeNode();
      }
      else
      {
         _loc2_.attributes.total = _loc3_;
         if(parseInt(_loc2_.attributes.used) > _loc3_)
         {
            _loc2_.attributes.used = _loc3_;
         }
         this.findAndReplaceItemDP({id:__id,count:_loc2_.attributes.total,used:_loc2_.attributes.used});
      }
      var _loc6_ = this.owner_mc.screenMng_mc.getTop();
      if(_loc6_.type == "crib")
      {
         _loc6_.container.container.updateRemovedItem(__id);
      }
   }
   function findItem(__id)
   {
      var _loc4_ = this.getDPArrByCategory(__id);
      var _loc5_ = _loc4_.length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = _loc4_.getItemAt(_loc2_);
         if(_loc3_.id == __id)
         {
            return _loc3_.xml;
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function findItemByUniqueId(__id)
   {
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc4_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(parseInt(_loc3_[_loc2_].attributes.id) == __id)
         {
            return _loc3_[_loc2_];
         }
         _loc2_ = _loc2_ + 1;
      }
   }
   function findAllItemsByUniqueId(__id)
   {
      var _loc4_ = new Array();
      var _loc3_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         if(parseInt(_loc3_[_loc2_].attributes.id) == __id)
         {
            _loc4_.push(_loc3_[_loc2_]);
         }
         _loc2_ = _loc2_ + 1;
      }
      return _loc4_;
   }
   function buyItem(__id, __cnt, __curr)
   {
      this.addItem(__id,__cnt);
      var _loc3_ = this.user_cls.getStats("item",{id:__id});
      if(_loc3_ == null)
      {
         this.user_cls.addStats("item",{id:__id,count:__cnt});
      }
      else
      {
         this.user_cls.updateStats("item",{id:__id,count:parseInt(_loc3_.attributes.count) + __cnt});
      }
   }
   function getItems(Void)
   {
      var _loc2_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      return _loc2_;
   }
   function fixItemsS1(Void)
   {
      if(this.items_node.attributes.fixed != null && this.items_node.attributes.fixed == 1)
      {
         return false;
      }
      this.items_node.attributes.fixed = 1;
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc6_ = new Array();
      var _loc14_ = utils.xml.CXMLUtils.findChildByName(this.user_cls.getCrib(),"screens",true);
      var _loc11_ = utils.xml.CXMLUtils.findChildrenByName(_loc14_,"screen",true);
      var _loc4_ = 0;
      var _loc12_;
      var _loc10_;
      var _loc3_;
      var _loc9_;
      while(_loc4_ < _loc11_.length)
      {
         if(utils.xml.CXMLUtils.getAttributeAsString(_loc11_[_loc4_],"name","") == "Living Room")
         {
            _loc12_ = utils.xml.CXMLUtils.findChildByName(_loc11_[_loc4_],"items",true);
            _loc10_ = _loc5_.length;
            _loc3_ = 0;
            while(_loc3_ < _loc10_)
            {
               _loc9_ = String(_loc5_[_loc3_].attributes.id);
               if(_loc9_ != null)
               {
                  if(_loc6_[_loc9_] == null)
                  {
                     _loc6_[_loc9_] = 1;
                  }
                  else
                  {
                     _loc6_[_loc9_] = _loc6_[_loc9_] + 1;
                  }
               }
               _loc3_ = _loc3_ + 1;
            }
            break;
         }
         _loc4_ = _loc4_ + 1;
      }
      var _loc13_ = _loc5_.length;
      _loc4_ = 0;
      var _loc7_;
      var _loc2_;
      var _loc8_;
      while(_loc4_ < _loc13_)
      {
         if(_loc5_[_loc4_].attributes.total == null)
         {
            _loc9_ = utils.xml.CXMLUtils.getAttributeAsString(_loc5_[_loc4_],"id","");
            _loc7_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"count",0);
            _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"used",0);
            _loc8_ = 0;
            _loc7_ = _loc7_ >= 0 ? _loc7_ : 0;
            _loc2_ = _loc2_ >= 0 ? _loc2_ : 0;
            if(_loc6_[_loc9_] != null && _loc2_ < _loc6_[_loc9_])
            {
               _loc2_ = _loc6_[_loc9_];
            }
            if(_loc7_ == 0 && _loc2_ == 0)
            {
               _loc8_ = 1;
            }
            else
            {
               _loc8_ = _loc7_ + _loc2_;
            }
            _loc5_[_loc4_].attributes.total = _loc8_ <= 99 ? _loc8_ : 99;
            _loc5_[_loc4_].attributes.used = _loc2_;
         }
         _loc4_ = _loc4_ + 1;
      }
      return true;
   }
   function itemTotalPatch(Void)
   {
      var _loc5_ = utils.xml.CXMLUtils.findChildrenByName(this.items_node,"item",true);
      var _loc6_ = _loc5_.length;
      var _loc4_ = 0;
      var _loc3_;
      var _loc2_;
      while(_loc4_ < _loc6_)
      {
         _loc3_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"used",0);
         _loc2_ = utils.xml.CXMLUtils.getAttributeAsNumber(_loc5_[_loc4_],"total",0);
         _loc3_ = _loc3_ >= 0 ? _loc3_ : 0;
         _loc2_ = _loc2_ >= 0 ? _loc2_ : 0;
         if(_loc2_ < _loc3_)
         {
            _loc2_ = _loc3_;
         }
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         _loc2_ = _loc2_ <= 99 ? _loc2_ : 99;
         _loc3_ = _loc3_ <= 99 ? _loc3_ : 99;
         _loc5_[_loc4_].attributes.total = _loc2_;
         _loc5_[_loc4_].attributes.used = _loc3_;
         _loc4_ = _loc4_ + 1;
      }
   }
}
