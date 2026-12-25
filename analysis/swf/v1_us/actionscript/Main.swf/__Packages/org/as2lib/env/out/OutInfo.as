class org.as2lib.env.out.OutInfo extends org.as2lib.core.BasicClass implements org.as2lib.env.event.EventInfo
{
   var level;
   var message;
   function OutInfo(message, level)
   {
      super();
      this.message = message;
      this.level = level;
   }
   function getLevel(Void)
   {
      return this.level;
   }
   function getMessage(Void)
   {
      return this.message;
   }
   function getName(Void)
   {
      return "write";
   }
   function toString(Void)
   {
      return org.as2lib.env.out.OutConfig.getInfoStringifier().execute(this);
   }
}
