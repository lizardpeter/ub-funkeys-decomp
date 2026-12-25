class org.as2lib.env.except.StackTraceStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function StackTraceStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc4_ = org.as2lib.data.holder.Stack(target);
      var _loc2_ = "";
      var _loc1_ = _loc4_.iterator();
      var _loc3_;
      while(_loc1_.hasNext())
      {
         _loc3_ = org.as2lib.env.except.StackTraceElement(_loc1_.next());
         _loc2_ += "  at " + _loc3_.toString();
         if(_loc1_.hasNext())
         {
            _loc2_ += "\n";
         }
      }
      return _loc2_;
   }
}
