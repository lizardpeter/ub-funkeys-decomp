class org.as2lib.env.overload.SameTypeSignatureException extends org.as2lib.env.overload.OverloadException
{
   var asString;
   var message;
   var overloadArguments;
   var overloadHandlers;
   var overloadTarget;
   var overloadedMethod;
   function SameTypeSignatureException(message, thrower, args, overloadTarget, overloadedMethod, overloadArguments, overloadHandlers)
   {
      super(message,thrower,args);
      this.overloadTarget = overloadTarget;
      this.overloadedMethod = overloadedMethod;
      this.overloadArguments = overloadArguments;
      this.overloadHandlers = overloadHandlers;
   }
   function toString()
   {
      var _loc3_;
      var _loc2_;
      if(!this.asString)
      {
         this.asString = this.message;
         try
         {
            _loc3_ = org.as2lib.env.reflect.ClassInfo.forObject(this.overloadTarget);
            this.asString += "\n  Overloaded Method: " + _loc3_.getMethodByMethod(this.overloadedMethod);
         }
         catch(e)
         {
            if(_loc3_.getConstructor().getMethod() == this.overloadedMethod)
            {
               this.asString += "\n  Overloaded Method: " + _loc3_.getConstructor();
            }
         }
         this.asString += "\n  Used Arguments[" + this.overloadArguments.length + "]: ";
         _loc2_ = 0;
         while(_loc2_ < this.overloadArguments.length)
         {
            if(_loc2_ != 0)
            {
               this.asString += ", ";
            }
            this.asString += this.overloadArguments[_loc2_];
            _loc2_ = _loc2_ + 1;
         }
         this.asString += "\n  Used Handlers: ";
         _loc2_ = 0;
         while(_loc2_ < this.overloadHandlers.length)
         {
            this.asString += "\n    " + this.overloadHandlers[_loc2_].toString();
            _loc2_ = _loc2_ + 1;
         }
      }
      return this.asString;
   }
}
