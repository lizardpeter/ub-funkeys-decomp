class org.as2lib.env.reflect.algorithm.MethodAlgorithm extends org.as2lib.core.BasicClass
{
   var i;
   var r;
   var s;
   function MethodAlgorithm(Void)
   {
      super();
   }
   function execute(i)
   {
      if(i == null)
      {
         return null;
      }
      var _loc3_ = i.getType();
      if(!_loc3_)
      {
         return null;
      }
      this.i = i;
      this.r = new Array();
      this.s = true;
      _global.ASSetPropFlags(_loc3_,null,0,true);
      _global.ASSetPropFlags(_loc3_,["__proto__","constructor","prototype"],7,true);
      this.search(_loc3_);
      this.s = false;
      var _loc4_ = _loc3_.prototype;
      _global.ASSetPropFlags(_loc4_,null,0,true);
      _global.ASSetPropFlags(_loc4_,["__proto__","constructor","__constructor__"],7,true);
      this.search(_loc4_);
      _global.ASSetPropFlags(_loc3_,null,1,true);
      _global.ASSetPropFlags(_loc4_,null,1,true);
      return this.r;
   }
   function search(t)
   {
      var _loc2_;
      for(_loc2_ in t)
      {
         if(t[_loc2_] instanceof Function && _loc2_.indexOf("__get__") < 0 && _loc2_.indexOf("__set__") < 0)
         {
            this.r[this.r.length] = new org.as2lib.env.reflect.MethodInfo(_loc2_,t[_loc2_],this.i,this.s);
         }
      }
   }
}
