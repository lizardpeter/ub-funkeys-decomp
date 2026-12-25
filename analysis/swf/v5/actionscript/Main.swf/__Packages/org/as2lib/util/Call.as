class org.as2lib.util.Call extends org.as2lib.core.BasicClass
{
   var func;
   var object;
   function Call(object, func)
   {
      super();
      if(object == null)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("Required parameter \'object\' is not available",this,arguments);
      }
      if(func == null)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("Required parameter \'func\' is not available",this,arguments);
      }
      this.object = object;
      this.func = func;
   }
   function execute(args)
   {
      return this.func.apply(this.object,args);
   }
   function toString(Void)
   {
      var _loc2_ = "";
      _loc2_ += "[type " + org.as2lib.env.reflect.ClassInfo.forInstance(this).getName() + " -> ";
      org.as2lib.util.ObjectUtil.setAccessPermission(this.object,null,org.as2lib.util.ObjectUtil.ACCESS_ALL_ALLOWED);
      var _loc3_;
      if(org.as2lib.util.ObjectUtil.isEmpty(this.object))
      {
         _loc2_ += this.object.toString() + "." + org.as2lib.util.ObjectUtil.getChildName(this.object,this.func);
      }
      else
      {
         _loc3_ = org.as2lib.env.reflect.ClassInfo.forObject(this.object);
         if(_loc3_)
         {
            _loc2_ += _loc3_.getFullName();
            _loc2_ += "." + _loc3_.getMethodByMethod(this.func).getName();
         }
         else
         {
            _loc2_ += this.object.toString() + "." + org.as2lib.util.ObjectUtil.getChildName(this.object,this.func);
         }
      }
      _loc2_ += "() ]";
      return _loc2_;
   }
}
