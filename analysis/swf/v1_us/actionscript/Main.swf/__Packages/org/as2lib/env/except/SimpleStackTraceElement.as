class org.as2lib.env.except.SimpleStackTraceElement extends org.as2lib.core.BasicClass implements org.as2lib.env.except.StackTraceElement
{
   var args;
   var concreteMethod;
   var concreteThrower;
   var method;
   var thrower;
   function SimpleStackTraceElement(thrower, method, args)
   {
      super();
      this.concreteThrower = thrower;
      this.concreteMethod = method;
      this.args = args;
   }
   function getThrower(Void)
   {
      if(!this.thrower)
      {
         this.thrower = org.as2lib.env.reflect.ClassInfo.forObject(this.concreteThrower);
      }
      return this.thrower;
   }
   function getMethod(Void)
   {
      var _loc2_;
      var _loc5_;
      var _loc6_;
      var _loc3_;
      var _loc4_;
      if(org.as2lib.util.ObjectUtil.isEmpty(this.method))
      {
         if(!org.as2lib.util.ObjectUtil.isEmpty(this.getThrower()))
         {
         }
         _loc2_ = this.getThrower().getConstructor();
         if(_loc2_.getMethod() == this.concreteMethod)
         {
            return this.method = _loc2_;
         }
         _loc2_ = this.getThrower().getMethod(this.concreteMethod);
         if(_loc2_.getMethod() == this.concreteMethod)
         {
            return this.method = _loc2_;
         }
         _loc5_ = this.getThrower().getProperties();
         _loc6_ = _loc5_.length;
         _loc3_ = 0;
         while(_loc3_ < _loc6_)
         {
            _loc4_ = _loc5_[_loc3_];
            _loc2_ = _loc4_.getGetter();
            if(_loc2_.getMethod() == this.concreteMethod)
            {
               return this.method = _loc2_;
            }
            _loc2_ = _loc4_.getSetter();
            if(_loc2_.getMethod() == this.concreteMethod)
            {
               return this.method = _loc2_;
            }
            _loc3_ -= -1;
         }
      }
      return this.method;
   }
   function getArguments(Void)
   {
      return this.args;
   }
   function toString(Void)
   {
      return org.as2lib.env.except.ExceptConfig.getStackTraceElementStringifier().execute(this);
   }
}
