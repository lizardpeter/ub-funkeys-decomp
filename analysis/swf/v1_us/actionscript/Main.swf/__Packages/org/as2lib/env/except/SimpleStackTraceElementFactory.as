class org.as2lib.env.except.SimpleStackTraceElementFactory extends org.as2lib.core.BasicClass implements org.as2lib.env.except.StackTraceElementFactory
{
   function SimpleStackTraceElementFactory()
   {
      super();
   }
   function getStackTraceElement(thrower, method, args)
   {
      return new org.as2lib.env.except.SimpleStackTraceElement(thrower,method,args);
   }
}
