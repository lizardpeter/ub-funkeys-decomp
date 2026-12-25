class org.as2lib.data.holder.list.ListStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function ListStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc3_ = org.as2lib.data.holder.List(target);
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
