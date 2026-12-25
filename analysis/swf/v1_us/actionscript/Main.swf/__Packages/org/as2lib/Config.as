class org.as2lib.Config extends org.as2lib.core.BasicClass
{
   static var eventBroadcasterFactory;
   static var objectStringifier;
   static var out;
   function Config(Void)
   {
      super();
   }
   static function setOut(to)
   {
      out = to;
   }
   static function getOut(Void)
   {
      if(!out)
      {
         out = new org.as2lib.env.out.Out();
         org.as2lib.env.out.Out(out).addHandler(new org.as2lib.env.out.handler.TraceHandler());
      }
      return out;
   }
   static function setEventBroadcasterFactory(to)
   {
      eventBroadcasterFactory = to;
   }
   static function getEventBroadcasterFactory(Void)
   {
      if(!eventBroadcasterFactory)
      {
         eventBroadcasterFactory = new org.as2lib.env.event.SimpleEventBroadcasterFactory();
      }
      return eventBroadcasterFactory;
   }
   static function setObjectStringifier(stringifier)
   {
      objectStringifier = stringifier;
   }
   static function getObjectStringifier(Void)
   {
      if(!objectStringifier)
      {
         objectStringifier = new org.as2lib.core.ObjectStringifier();
      }
      return objectStringifier;
   }
}
