class org.as2lib.env.out.OutConfig extends org.as2lib.core.BasicClass
{
   static var eventBroadcasterFactory;
   static var infoStringifier;
   function OutConfig(Void)
   {
      super();
   }
   static function setInfoStringifier(newStringifier)
   {
      infoStringifier = newStringifier;
   }
   static function getInfoStringifier(Void)
   {
      if(!infoStringifier)
      {
         infoStringifier = new org.as2lib.env.out.OutInfoStringifier();
      }
      return infoStringifier;
   }
   static function getEventBroadcasterFactory(Void)
   {
      if(!eventBroadcasterFactory)
      {
         return org.as2lib.Config.getEventBroadcasterFactory();
      }
      return eventBroadcasterFactory;
   }
   static function setEventBroadcasterFactory(to)
   {
      eventBroadcasterFactory = to;
   }
}
