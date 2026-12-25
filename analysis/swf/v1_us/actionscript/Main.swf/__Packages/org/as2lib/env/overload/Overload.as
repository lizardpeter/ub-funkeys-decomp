class org.as2lib.env.overload.Overload extends org.as2lib.core.BasicClass
{
   var handlers;
   var target;
   function Overload(target)
   {
      super();
      this.handlers = new Array();
      this.target = target;
   }
   function addHandler()
   {
      var _loc4_ = arguments.length;
      var _loc6_;
      if(_loc4_ == 1)
      {
         _loc6_ = org.as2lib.env.overload.OverloadHandler(arguments[0]);
         if(_loc6_ != null)
         {
            this.addHandlerByHandler(_loc6_);
            return undefined;
         }
      }
      var _loc3_;
      var _loc5_;
      if(_loc4_ == 2)
      {
         _loc3_ = arguments[0];
         _loc5_ = Function(arguments[1]);
         if(_loc3_ != null && _loc5_ != null)
         {
            return this.addHandlerByValue(_loc3_,_loc5_);
         }
      }
      throw new org.as2lib.env.except.IllegalArgumentException("The types of the passed arguments [" + arguments + "] must match one of the available choices.",this,arguments);
   }
   function addHandlerByHandler(handler)
   {
      this.handlers.push(handler);
   }
   function addHandlerByValue(args, method)
   {
      var _loc2_ = new org.as2lib.env.overload.SimpleOverloadHandler(args,method);
      this.handlers.push(_loc2_);
      return _loc2_;
   }
   function removeHandler(handler)
   {
      org.as2lib.util.ArrayUtil.removeElement(this.handlers,handler);
   }
   function forward(args)
   {
      return this.doGetMatchingHandler(arguments.caller,args).getMethod().apply(this.target,args);
   }
   function getMatchingHandler(args)
   {
      return this.doGetMatchingHandler(arguments.caller,args);
   }
   function doGetMatchingHandler(overloadedMethod, overloadArguments)
   {
      if(!overloadArguments)
      {
         overloadArguments = [];
      }
      var _loc5_ = this.getMatchingHandlers(overloadArguments);
      var _loc3_ = _loc5_.length;
      if(_loc3_ == 0)
      {
         throw new org.as2lib.env.overload.UnknownOverloadHandlerException("No appropriate OverloadHandler found.",this,arguments,this.target,overloadedMethod,overloadArguments,this.handlers);
      }
      var _loc6_ = _loc5_[_loc3_ = _loc3_ - 1];
      var _loc4_;
      while((_loc3_ = _loc3_ - 1) - -1)
      {
         _loc4_ = _loc6_.isMoreExplicit(_loc5_[_loc3_]);
         if(_loc4_ == null)
         {
            throw new org.as2lib.env.overload.SameTypeSignatureException("Two OverloadHandlers have the same type signature.",this,arguments,this.target,overloadedMethod,overloadArguments,[_loc6_,_loc5_[_loc3_]]);
         }
         if(!_loc4_)
         {
            _loc6_ = _loc5_[_loc3_];
         }
      }
      return _loc6_;
   }
   function getMatchingHandlers(args)
   {
      var _loc4_ = new Array();
      var _loc3_ = this.handlers.length;
      var _loc2_;
      while((_loc3_ = _loc3_ - 1) - -1)
      {
         _loc2_ = this.handlers[_loc3_];
         if(_loc2_.matches(args))
         {
            _loc4_.push(_loc2_);
         }
      }
      return _loc4_;
   }
}
