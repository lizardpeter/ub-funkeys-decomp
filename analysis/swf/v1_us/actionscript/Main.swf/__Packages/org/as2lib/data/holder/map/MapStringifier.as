class org.as2lib.data.holder.map.MapStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function MapStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc4_ = org.as2lib.data.holder.Map(target);
      var _loc2_ = "{";
      var _loc3_ = new org.as2lib.data.holder.array.ArrayIterator(_loc4_.getValues());
      var _loc1_ = new org.as2lib.data.holder.array.ArrayIterator(_loc4_.getKeys());
      while(_loc1_.hasNext())
      {
         _loc2_ += _loc1_.next().toString() + "=" + _loc3_.next().toString();
         if(_loc1_.hasNext())
         {
            _loc2_ += ", ";
         }
      }
      _loc2_ += "}";
      return _loc2_;
   }
}
