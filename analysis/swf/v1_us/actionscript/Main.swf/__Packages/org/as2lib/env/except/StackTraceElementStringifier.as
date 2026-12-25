class org.as2lib.env.except.StackTraceElementStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function StackTraceElementStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc1_ = "";
      var _loc3_ = org.as2lib.env.except.StackTraceElement(target);
      var _loc4_ = _loc3_.getThrower().getName();
      if(_loc4_ == undefined)
      {
         _loc4_ = "[not evaluateable]";
      }
      var _loc5_;
      var _loc2_;
      try
      {
         _loc5_ = _loc3_.getMethod();
         _loc2_ = _loc5_.getName();
         if(_loc2_ == undefined)
         {
            _loc2_ = "[not evaluateable]";
         }
         _loc1_ += !_loc5_.isStatic() ? "" : "[static] ";
      }
      catch(e:eval("org.as2lib.env.except.IllegalArgumentException"))
      {
         _loc2_ = "[" + _loc5_ + "]";
      }
      _loc1_ += _loc4_;
      _loc1_ += "." + _loc2_;
      _loc1_ += "(" + _loc3_.getArguments() + ")";
      return _loc1_;
   }
}
