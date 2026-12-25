class org.as2lib.env.reflect.algorithm.ClassAlgorithm extends org.as2lib.core.BasicClass
{
   var c;
   var r;
   function ClassAlgorithm(Void)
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
   function execute(d)
   {
      if(d == null)
      {
         return null;
      }
      this.r = this.getCache().getClass(d);
      if(this.r)
      {
         return this.r;
      }
      var _loc3_ = this.c.getRoot();
      var _loc5_ = _loc3_.getPackage();
      _global.ASSetPropFlags(_loc5_,null,0,true);
      this.findAndStore(_loc3_,d);
      return this.r;
   }
   function findAndStore(a, d)
   {
      var _loc7_ = a.getPackage();
      var _loc4_;
      var _loc2_;
      var _loc3_;
      for(_loc4_ in _loc7_)
      {
         _loc2_ = _loc7_[_loc4_];
         if(typeof _loc2_ == "function")
         {
            if(typeof d == "function" && d._prototype === _loc2_._prototype || d.__proto__ === _loc2_._prototype)
            {
               this.r = new org.as2lib.env.reflect.ClassInfo(_loc4_,_loc2_,a);
               this.c.addClass(this.r);
               return true;
            }
         }
         else if(typeof _loc2_ == "object")
         {
            _loc3_ = this.c.getPackage(_loc2_);
            if(!_loc3_)
            {
               _loc3_ = this.c.addPackage(new org.as2lib.env.reflect.PackageInfo(_loc4_,_loc2_,a));
            }
            if(!_loc3_.isParentPackage(a))
            {
               if(this.findAndStore(_loc3_,d))
               {
                  return true;
               }
            }
         }
      }
      return false;
   }
}
