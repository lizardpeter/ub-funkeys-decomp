class org.as2lib.env.except.ExceptConfig extends org.as2lib.core.BasicClass
{
   static var out;
   static var stackTraceElementFactory;
   static var stackTraceElementStringifier;
   static var stackTraceStringifier;
   static var throwableStringifier;
   function ExceptConfig(Void)
   {
      super();
   }
   static function setOut(newOut)
   {
      out = newOut;
   }
   static function getOut(Void)
   {
      if(!out)
      {
         return org.as2lib.env.EnvConfig.getOut();
      }
      return out;
   }
   static function setThrowableStringifier(newStringifier)
   {
      throwableStringifier = newStringifier;
   }
   static function getThrowableStringifier(Void)
   {
      if(!throwableStringifier)
      {
         throwableStringifier = new org.as2lib.env.except.ThrowableStringifier();
      }
      return throwableStringifier;
   }
   static function setStackTraceElementStringifier(newStringifier)
   {
      stackTraceElementStringifier = newStringifier;
   }
   static function getStackTraceElementStringifier(Void)
   {
      if(!stackTraceElementStringifier)
      {
         stackTraceElementStringifier = new org.as2lib.env.except.StackTraceElementStringifier();
      }
      return stackTraceElementStringifier;
   }
   static function setStackTraceStringifier(newStringifier)
   {
      stackTraceStringifier = newStringifier;
   }
   static function getStackTraceStringifier(Void)
   {
      if(!stackTraceStringifier)
      {
         stackTraceStringifier = new org.as2lib.env.except.StackTraceStringifier();
      }
      return stackTraceStringifier;
   }
   static function setStackTraceElementFactory(factory)
   {
      stackTraceElementFactory = factory;
   }
   static function getStackTraceElementFactory(Void)
   {
      if(!stackTraceElementFactory)
      {
         stackTraceElementFactory = new org.as2lib.env.except.SimpleStackTraceElementFactory();
      }
      return stackTraceElementFactory;
   }
}
