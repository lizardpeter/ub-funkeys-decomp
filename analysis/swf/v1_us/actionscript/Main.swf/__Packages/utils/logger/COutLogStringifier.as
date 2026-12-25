class utils.logger.COutLogStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function COutLogStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc2_ = target;
      return "[" + this.getLevelName(_loc2_.getLevel()) + "] " + _loc2_.getMessage();
   }
   function getLevelName(level)
   {
      switch(level)
      {
         case org.as2lib.env.out.Out.FATAL:
            return "FATAL";
         case org.as2lib.env.out.Out.ERROR:
            return "ERROR";
         case org.as2lib.env.out.Out.WARNING:
            return "WARN";
         case org.as2lib.env.out.Out.INFO:
            return "INFO";
         case org.as2lib.env.out.Out.DEBUG:
            return "DEBUG";
         case org.as2lib.env.out.Out.ALL:
         case org.as2lib.env.out.Out.NONE:
         default:
            return "TRACE";
      }
   }
}
