class CLogger extends org.as2lib.core.BasicClass
{
   static var out;
   static var OUT_LEVEL = org.as2lib.env.out.Out.ALL;
   function CLogger()
   {
      super();
   }
   static function init(Void)
   {
      if(out == null)
      {
         org.as2lib.env.out.OutConfig.setInfoStringifier(new utils.logger.COutLogStringifier());
         out = new org.as2lib.env.out.Out();
         out.setLevel(OUT_LEVEL);
         out.addHandler(new org.as2lib.env.out.handler.TraceHandler());
         out.addHandler(new utils.logger.outhandlers.CLocalConnectionOutHandler());
         out.addHandler(new utils.logger.outhandlers.CFlashoutOutHandler());
      }
   }
   static function trace(message)
   {
      init();
      out.log(message);
   }
   static function debug(message)
   {
      init();
      out.debug(message);
   }
   static function info(message)
   {
      init();
      out.info(message);
   }
   static function warning(message)
   {
      init();
      out.warning(message);
   }
   static function error(message)
   {
      init();
      out.error(message);
   }
   static function fatal(message)
   {
      init();
      out.fatal(message);
   }
   static function decorateClass(classTarget)
   {
      if(classTarget == null || classTarget.prototype == null)
      {
         return false;
      }
      classTarget.prototype.trace = trace;
      classTarget.prototype.debug = debug;
      classTarget.prototype.info = info;
      classTarget.prototype.warning = warning;
      classTarget.prototype.error = error;
      classTarget.prototype.fatal = fatal;
      return true;
   }
}
