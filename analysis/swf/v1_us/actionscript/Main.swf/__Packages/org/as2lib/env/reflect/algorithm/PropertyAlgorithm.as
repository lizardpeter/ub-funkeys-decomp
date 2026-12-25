class org.as2lib.env.reflect.algorithm.PropertyAlgorithm extends org.as2lib.core.BasicClass
{
   var a;
   var c;
   var g;
   var r;
   var s;
   function PropertyAlgorithm(Void)
   {
      super();
   }
   function execute(c)
   {
      if(c == null)
      {
         return null;
      }
      var _loc4_ = c.getType();
      if(!_loc4_)
      {
         return null;
      }
      this.c = c;
      this.r = new Array();
      this.g = new Object();
      this.s = new Object();
      this.a = true;
      this.search(_loc4_);
      this.a = false;
      var _loc3_ = _loc4_.prototype;
      _global.ASSetPropFlags(_loc3_,null,0,true);
      _global.ASSetPropFlags(_loc3_,["__proto__","constructor","__constructor__"],7,true);
      this.search(_loc3_);
      _global.ASSetPropFlags(_loc3_,null,1,true);
      return this.r;
   }
   function search(t)
   {
      var _loc3_;
      var _loc2_;
      for(_loc3_ in t)
      {
         if(typeof t[_loc3_] == "function")
         {
            _loc2_ = _loc3_.substring(7);
            if(_loc3_.indexOf("__get__") == 0)
            {
               this.g[_loc2_] = true;
               if(!this.s[_loc2_])
               {
                  this.r[this.r.length] = new org.as2lib.env.reflect.PropertyInfo(_loc2_,t["__set__" + _loc2_],t[_loc3_],this.c,this.a);
               }
            }
            else if(_loc3_.indexOf("__set__") == 0)
            {
               this.s[_loc2_] = true;
               if(!this.g[_loc2_])
               {
                  this.r[this.r.length] = new org.as2lib.env.reflect.PropertyInfo(_loc2_,t[_loc3_],t["__get__" + _loc2_],this.c,this.a);
               }
            }
         }
      }
   }
}
