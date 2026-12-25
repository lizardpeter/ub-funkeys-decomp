class org.as2lib.env.reflect.algorithm.PackageAlgorithm extends org.as2lib.core.BasicClass
{
   var c;
   var p;
   function PackageAlgorithm(Void)
   {
      super();
   }
   function setCache(cache)
   {
      this.c = cache;
   }
   function getCache(Void)
   {
      if(!this.c)
      {
         this.c = org.as2lib.env.reflect.ReflectConfig.getCache();
      }
      return this.c;
   }
   function execute(o)
   {
      if(o == null)
      {
         return null;
      }
      this.p = this.getCache().getPackage(o);
      if(this.p)
      {
         return this.p;
      }
      this.findAndStore(this.c.getRoot(),o);
      return this.p;
   }
   function findAndStore(a, o)
   {
      var _loc5_ = a.getPackage();
      var _loc4_;
      var _loc2_;
      var _loc3_;
      for(_loc4_ in _loc5_)
      {
         _loc2_ = _loc5_[_loc4_];
         if(typeof _loc2_ == "object")
         {
            _loc3_ = this.c.addPackage(new org.as2lib.env.reflect.PackageInfo(_loc4_,_loc2_,a));
            if(_loc2_ == o)
            {
               this.p = _loc3_;
               return true;
            }
            if(!_loc3_.isParentPackage(a))
            {
               if(this.findAndStore(_loc3_,o))
               {
                  return true;
               }
            }
         }
      }
      return false;
   }
}
