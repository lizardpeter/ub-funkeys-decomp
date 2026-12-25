class org.as2lib.env.except.FatalException extends org.as2lib.env.except.AbstractThrowable implements org.as2lib.env.except.Throwable
{
   function FatalException(message, thrower, args)
   {
      super(message,thrower,args);
   }
   function toString(Void)
   {
      if(!arguments.caller)
      {
         org.as2lib.env.except.ExceptConfig.getOut().fatal(this);
         return "";
      }
      return org.as2lib.env.except.ExceptConfig.getThrowableStringifier().execute(this);
   }
}
