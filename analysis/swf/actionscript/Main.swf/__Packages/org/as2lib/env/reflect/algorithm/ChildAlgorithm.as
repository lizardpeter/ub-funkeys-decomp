class org.as2lib.env.reflect.algorithm.ChildAlgorithm extends org.as2lib.core.BasicClass
{
   var c;
   function ChildAlgorithm(Void)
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
   function execute(p)
   {
      if(p == null)
      {
         return null;
      }
      var _loc3_ = p.getPackage();
      if(!_loc3_)
      {
         return null;
      }
      this.getCache();
      var _loc6_ = new Array();
      var _loc2_;
      var _loc4_;
      var _loc5_;
      for(_loc2_ in _loc3_)
      {
         if(typeof _loc3_[_loc2_] == "function")
         {
            _loc4_ = this.c.getClass(_loc3_[_loc2_]);
            if(!_loc4_)
            {
               _loc4_ = this.c.addClass(new org.as2lib.env.reflect.ClassInfo(_loc2_,_loc3_[_loc2_],p));
            }
            _loc6_[_loc6_.length] = _loc4_;
         }
         else if(typeof _loc3_[_loc2_] == "object")
         {
            _loc5_ = this.c.getPackage(_loc3_[_loc2_]);
            if(!_loc5_)
            {
               _loc5_ = this.c.addPackage(new org.as2lib.env.reflect.PackageInfo(_loc2_,_loc3_[_loc2_],p));
            }
            _loc6_[_loc6_.length] = _loc5_;
         }
      }
      return _loc6_;
   }
}
