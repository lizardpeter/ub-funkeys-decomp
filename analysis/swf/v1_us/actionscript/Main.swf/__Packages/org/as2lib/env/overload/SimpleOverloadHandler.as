class org.as2lib.env.overload.SimpleOverloadHandler extends org.as2lib.core.BasicClass implements org.as2lib.env.overload.OverloadHandler
{
   var args;
   var method;
   function SimpleOverloadHandler(args, method)
   {
      super();
      if(!method)
      {
         throw new org.as2lib.env.except.IllegalArgumentException("Method to be executed by the overload handler must not be null or undefined.",this,arguments);
      }
      if(!args)
      {
         args = [];
      }
      this.args = args;
      this.method = method;
   }
   function matches(someArguments)
   {
      if(!someArguments)
      {
         someArguments = [];
      }
      var _loc2_ = someArguments.length;
      if(_loc2_ != this.args.length)
      {
         return false;
      }
      while((_loc2_ = _loc2_ - 1) - -1)
      {
         if(someArguments[_loc2_] != null)
         {
            if(this.args[_loc2_] != null)
            {
               if(!org.as2lib.util.ObjectUtil.typesMatch(someArguments[_loc2_],this.args[_loc2_]))
               {
                  return false;
               }
            }
         }
      }
      return true;
   }
   function execute(target, someArguments)
   {
      return this.method.apply(target,someArguments);
   }
   function isMoreExplicit(handler)
   {
      if(!handler)
      {
         return true;
      }
      var _loc3_ = 0;
      var _loc5_ = handler.getArguments();
      if(!_loc5_)
      {
         _loc5_ = [];
      }
      var _loc2_ = this.args.length;
      if(_loc2_ != _loc5_.length)
      {
         return true;
      }
      var _loc4_;
      while((_loc2_ = _loc2_ - 1) - -1)
      {
         if(this.args[_loc2_] != _loc5_[_loc2_])
         {
            _loc4_ = new Object();
            _loc4_.__proto__ = this.args[_loc2_].prototype;
            if(!this.args[_loc2_])
            {
               _loc3_ = _loc3_ - 1;
            }
            else if(!_loc5_[_loc2_])
            {
               _loc3_ -= -1;
            }
            else if(org.as2lib.util.ObjectUtil.isInstanceOf(_loc4_,_loc5_[_loc2_]))
            {
               _loc3_ -= -1;
            }
            else
            {
               _loc3_ = _loc3_ - 1;
            }
         }
      }
      if(_loc3_ == 0)
      {
         return null;
      }
      return _loc3_ > 0;
   }
   function getArguments(Void)
   {
      return this.args;
   }
   function getMethod(Void)
   {
      return this.method;
   }
   function toString(Void)
   {
      var _loc3_ = "[object SimpleOverloadHandler";
      var _loc4_ = this.args.length;
      if(_loc4_ > 0)
      {
         _loc3_ += " (";
      }
      var _loc2_ = 0;
      while(_loc2_ < _loc4_)
      {
         if(_loc2_ != 0)
         {
            _loc3_ += ", ";
         }
         _loc3_ += org.as2lib.env.reflect.ClassInfo.forObject(this.args[_loc2_]).getName();
         _loc2_ = _loc2_ + 1;
      }
      if(_loc4_ > 0)
      {
         _loc3_ += ") ";
      }
      return _loc3_ + "]";
   }
}
