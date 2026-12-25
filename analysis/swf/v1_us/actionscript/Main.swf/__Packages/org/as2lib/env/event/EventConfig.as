class org.as2lib.env.event.EventConfig extends org.as2lib.core.BasicClass
{
   static var out;
   function EventConfig(Void)
   {
      super();
   }
   static function setOut(newOut)
   {
      out = newOut;
   }
   static function getOut(Void)
   {
      if(org.as2lib.util.ObjectUtil.isEmpty(out))
      {
         return org.as2lib.env.EnvConfig.getOut();
      }
      return out;
   }
}
