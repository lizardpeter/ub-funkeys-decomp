class org.as2lib.env.except.ThrowableStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function ThrowableStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc1_ = org.as2lib.env.except.Throwable(target);
      var _loc2_ = org.as2lib.env.reflect.ClassInfo.forInstance(_loc1_);
      return _loc2_.getFullName() + ": " + _loc1_.getMessage() + "\n" + org.as2lib.env.except.ExceptConfig.getStackTraceStringifier().execute(_loc1_.getStackTrace());
   }
}
