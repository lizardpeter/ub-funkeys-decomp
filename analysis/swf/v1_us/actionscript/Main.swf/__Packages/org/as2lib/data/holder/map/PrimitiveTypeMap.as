class org.as2lib.data.holder.map.PrimitiveTypeMap extends org.as2lib.core.BasicClass implements org.as2lib.data.holder.Map
{
   var indexMap;
   var keys;
   var map;
   var values;
   function PrimitiveTypeMap(Void)
   {
      super();
      this.map = new Object();
      this.indexMap = new Object();
      this.indexMap.__proto__ = undefined;
      this.keys = new Array();
      this.values = new Array();
   }
   function containsKey(key)
   {
      return this.map[key] != undefined;
   }
   function containsValue(value)
   {
      var _loc2_ = this.keys.length;
      while((_loc2_ = _loc2_ - 1) - -1)
      {
         if(this.values[_loc2_] == value)
         {
            return true;
         }
      }
      return false;
   }
   function getKeys(Void)
   {
      return this.keys.concat();
   }
   function getValues(Void)
   {
      return this.values.concat();
   }
   function §get§(key)
   {
      return this.map[key];
   }
   function put(key, value)
   {
      var _loc5_;
      var _loc2_ = this.indexMap[key];
      if(_loc2_ == undefined)
      {
         this.indexMap[key] = this.keys.push(key) - 1;
         this.values.push(value);
      }
      else
      {
         _loc5_ = this.values[_loc2_];
         this.values[_loc2_] = value;
      }
      this.map[key] = value;
      return _loc5_;
   }
   function clear(Void)
   {
      this.map = new Object();
      this.indexMap = new Object();
      this.indexMap.__proto__ = undefined;
      this.keys = new Array();
      this.values = new Array();
   }
   function putAll(map)
   {
      var _loc4_ = map.getValues();
      var _loc3_ = map.getKeys();
      var _loc5_ = _loc3_.length;
      var _loc2_ = 0;
      while(_loc2_ < _loc5_)
      {
         this.put(_loc3_[_loc2_],_loc4_[_loc2_]);
         _loc2_ -= -1;
      }
   }
   function remove(key)
   {
      var _loc4_;
      var _loc2_ = this.indexMap[key];
      if(_loc2_ != undefined)
      {
         _loc4_ = this.values[_loc2_];
         this.map[key] = undefined;
         this.indexMap[key] = undefined;
         this.keys.splice(_loc2_,1);
         this.values.splice(_loc2_,1);
         this.removeIndex(_loc2_);
      }
      return _loc4_;
   }
   function removeIndex(index)
   {
      for(var _loc3_ in this.indexMap)
      {
         if(this.indexMap[_loc3_] > index)
         {
            this.indexMap[_loc3_]--;
         }
      }
   }
   function iterator(Void)
   {
      return new org.as2lib.data.holder.map.MapIterator(this);
   }
   function size(Void)
   {
      return this.keys.length;
   }
   function isEmpty(Void)
   {
      return this.size() < 1;
   }
   function toString(Void)
   {
      return org.as2lib.data.holder.HolderConfig.getMapStringifier().execute(this);
   }
}
