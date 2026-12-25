class org.as2lib.env.event.dispatcher.LogEventDispatcher extends org.as2lib.core.BasicClass implements org.as2lib.env.event.EventDispatcher
{
   function LogEventDispatcher()
   {
      super();
   }
   function dispatch(event, listeners)
   {
      var _loc2_ = event.getName();
      var _loc3_ = listeners.length;
      var _loc4_ = org.as2lib.env.event.EventConfig.getOut();
      var _loc1_ = 0;
      while(_loc1_ < _loc3_)
      {
         _loc4_.log("Forwarding event #" + _loc1_ + " with name " + _loc2_);
         listeners[_loc1_][_loc2_](event);
         _loc1_ = _loc1_ + 1;
      }
   }
   function dispatchConsumable(event, listeners)
   {
      var _loc2_ = event.getName();
      var _loc4_ = listeners.length;
      var _loc5_ = org.as2lib.env.event.EventConfig.getOut();
      var _loc1_ = 0;
      while(_loc1_ < _loc4_)
      {
         _loc5_.log("Forwarding event #" + _loc1_ + " with name " + _loc2_);
         listeners[_loc1_][_loc2_](event);
         if(org.as2lib.env.event.Consumable(event).isConsumed())
         {
            return undefined;
         }
         _loc1_ = _loc1_ + 1;
      }
   }
}
