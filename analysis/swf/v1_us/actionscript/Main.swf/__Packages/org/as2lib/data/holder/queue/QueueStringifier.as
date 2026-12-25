class org.as2lib.data.holder.queue.QueueStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function QueueStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc3_ = org.as2lib.data.holder.Queue(target);
      var _loc2_ = "[";
      var _loc1_ = _loc3_.iterator();
      while(_loc1_.hasNext())
      {
         _loc2_ += _loc1_.next().toString();
         if(_loc1_.hasNext())
         {
            _loc2_ += ", ";
         }
      }
      _loc2_ += "]";
      return _loc2_;
   }
}
