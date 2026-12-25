class org.as2lib.env.except.AbstractThrowable extends Error
{
   var cause;
   var stackTrace;
   function AbstractThrowable(message, thrower, args)
   {
      super();
      this.stackTrace = new org.as2lib.data.holder.stack.SimpleStack();
      this.message = message;
      this.addStackTraceElement(thrower,args.callee,args);
   }
   function addStackTraceElement(thrower, method, args)
   {
      var _loc2_ = org.as2lib.env.except.ExceptConfig.getStackTraceElementFactory().getStackTraceElement(thrower,method,args);
      this.stackTrace.push(_loc2_);
   }
   function getStackTrace(Void)
   {
      return this.stackTrace;
   }
   function getCause(Void)
   {
      return this.cause;
   }
   function initCause(newCause)
   {
      if(!newCause)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("Cause must not be null or undefined.",this,arguments);
      }
      if(this.cause)
      {
         throw new org.as2lib.env.except.IllegalStateException("The cause [" + this.cause + "] has already been initialized.",this,arguments);
      }
      this.cause = newCause;
      return org.as2lib.env.except.Throwable(this);
   }
   function getMessage(Void)
   {
      return this.message;
   }
   function getClass(Void)
   {
      return org.as2lib.env.reflect.ClassInfo.forInstance(this);
   }
}
