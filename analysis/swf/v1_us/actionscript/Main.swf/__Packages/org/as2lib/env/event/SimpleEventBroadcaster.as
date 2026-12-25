class org.as2lib.env.event.SimpleEventBroadcaster extends org.as2lib.core.BasicClass implements org.as2lib.env.event.DelegatingEventBroadcaster
{
   var dispatcher;
   var listeners;
   static var NORMAL_DISPATCHER = new org.as2lib.env.event.dispatcher.NormalEventDispatcher();
   static var LOG_DISPATCHER = new org.as2lib.env.event.dispatcher.LogEventDispatcher();
   function SimpleEventBroadcaster(Void)
   {
      super();
      this.dispatcher = NORMAL_DISPATCHER;
      this.listeners = new Array();
   }
   function setDispatcher(newDispatcher)
   {
      if(newDispatcher)
      {
         this.dispatcher = newDispatcher;
      }
   }
   function addListener(listener)
   {
      if(listener)
      {
         this.listeners.push(listener);
      }
   }
   function addAllListener(listeners)
   {
      if(listeners)
      {
         this.listeners = this.listeners.concat(listeners);
      }
   }
   function removeListener(listener)
   {
      if(listener)
      {
         org.as2lib.util.ArrayUtil.removeElement(this.listeners,listener);
      }
   }
   function removeAllListener(Void)
   {
      this.listeners = new Array();
   }
   function getAllListener(Void)
   {
      return this.listeners.concat();
   }
   function dispatch(event)
   {
      if(event instanceof org.as2lib.env.event.Consumable)
      {
         this.dispatcher.dispatchConsumable(event,this.listeners);
      }
      else
      {
         this.dispatcher.dispatch(event,this.listeners);
      }
   }
}
