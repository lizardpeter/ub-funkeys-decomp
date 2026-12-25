class org.as2lib.env.event.SimpleEventBroadcasterFactory extends org.as2lib.core.BasicClass implements org.as2lib.env.event.EventBroadcasterFactory
{
   function SimpleEventBroadcasterFactory()
   {
      super();
   }
   function createEventBroadcaster(Void)
   {
      return new org.as2lib.env.event.SimpleEventBroadcaster();
   }
}
