class org.as2lib.env.reflect.SimpleCache extends org.as2lib.core.BasicClass implements org.as2lib.env.reflect.Cache
{
   var cache;
   var hashCodeCounter;
   var root;
   function SimpleCache(root)
   {
      super();
      this.root = root;
      this.releaseAll();
   }
   function releaseAll(Void)
   {
      this.cache = new Array();
      this.hashCodeCounter = 0;
      this.addPackage(this.root);
   }
   function getClass(object)
   {
      if(object == null)
      {
         return null;
      }
      var _loc3_;
      var _loc2_;
      if(typeof object == "function")
      {
         _loc3_ = object._prototype;
         _loc2_ = _loc3_.__as2lib__hashCode;
         if(_loc2_ == undefined)
         {
            return null;
         }
         if(_loc2_ == _loc3_.__proto__.__as2lib__hashCode)
         {
            return null;
         }
         return this.cache[_loc2_];
      }
      _loc3_ = object.__proto__;
      _loc2_ = _loc3_.__as2lib__hashCode;
      if(_loc2_ == undefined)
      {
         return null;
      }
      if(_loc2_ == _loc3_.__proto__.__as2lib__hashCode)
      {
         return null;
      }
      return this.cache[_loc2_];
   }
   function addClass(info)
   {
      if(!info)
      {
         return null;
      }
      var _loc4_ = info.getType().prototype;
      this.cache[_loc4_.__as2lib__hashCode = this.hashCodeCounter++] = info;
      _global.ASSetPropFlags(_loc4_,"__as2lib__hashCode",1,true);
      return info;
   }
   function getPackage(package)
   {
      if(!package)
      {
         return null;
      }
      return this.cache[package.__as2lib__hashCode];
   }
   function addPackage(info)
   {
      if(!info)
      {
         return null;
      }
      var _loc4_ = info.getPackage();
      this.cache[_loc4_.__as2lib__hashCode = this.hashCodeCounter++] = info;
      _global.ASSetPropFlags(_loc4_,"__as2lib__hashCode",1,true);
      return info;
   }
   function getRoot(Void)
   {
      return this.root;
   }
}
