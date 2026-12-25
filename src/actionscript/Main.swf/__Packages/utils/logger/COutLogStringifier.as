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
            break;
         case org.as2lib.env.out.Out.ERROR:
            return "ERROR";
            break;
         case org.as2lib.env.out.Out.WARNING:
            return "WARN";
            break;
         case org.as2lib.env.out.Out.INFO:
            return "INFO";
            break;
         case org.as2lib.env.out.Out.DEBUG:
            return "DEBUG";
            break;
         case org.as2lib.env.out.Out.ALL:
         case org.as2lib.env.out.Out.NONE:
         default:
            return "TRACE";
            break;
      }
      return "";
   }
}
