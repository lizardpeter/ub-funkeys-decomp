class org.as2lib.env.event.dispatcher.NormalEventDispatcher extends org.as2lib.core.BasicClass implements org.as2lib.env.event.EventDispatcher
{
   function NormalEventDispatcher()
   {
      super();
   }
   function dispatch(event, listeners)
   {
      var _loc2_ = event.getName();
      var _loc3_ = listeners.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc3_)
      {
         listeners[_loc1_][_loc2_](event);
         _loc1_ = _loc1_ + 1;
      }
   }
   function dispatchConsumable(event, listeners)
   {
      var _loc3_ = event.getName();
      var _loc4_ = listeners.length;
      var _loc1_ = 0;
      while(_loc1_ < _loc4_)
      {
         listeners[_loc1_][_loc3_](event);
         if(org.as2lib.env.event.Consumable(event).isConsumed())
         {
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
