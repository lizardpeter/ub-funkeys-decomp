class org.as2lib.env.except.Exception extends org.as2lib.env.except.AbstractThrowable implements org.as2lib.env.except.Throwable
{
   function Exception(message, thrower, args)
   {
      super(message,thrower,args);
   }
   function toString(Void)
   {
      if(!arguments.caller)
      {
         org.as2lib.env.except.ExceptConfig.getOut().error(this);
         return "";
      }
      return org.as2lib.env.except.ExceptConfig.getThrowableStringifier().execute(this);
   }
}
