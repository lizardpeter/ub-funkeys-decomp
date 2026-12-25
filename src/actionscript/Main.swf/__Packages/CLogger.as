class CLogger extends org.as2lib.core.BasicClass
{
   static var OUT_LEVEL = org.as2lib.env.out.Out.ALL;
   function CLogger()
   {
      super();
   }
   static function init(Void)
   {
      return;
      if(CLogger.out == null)
      {
         org.as2lib.env.out.OutConfig.setInfoStringifier(new utils.logger.COutLogStringifier());
         CLogger.out = new org.as2lib.env.out.Out();
         CLogger.out.setLevel(CLogger.OUT_LEVEL);
         CLogger.out.addHandler(new org.as2lib.env.out.handler.TraceHandler());
         CLogger.out.addHandler(new utils.logger.outhandlers.CLocalConnectionOutHandler());
         CLogger.out.addHandler(new utils.logger.outhandlers.CFlashoutOutHandler());
      }
   }
   static function trace(message)
   {
      CLogger.init();
      CLogger.out.log(message);
   }
   static function debug(message)
   {
      CLogger.init();
      CLogger.out.debug(message);
   }
   static function info(message)
   {
      CLogger.init();
      CLogger.out.info(message);
   }
   static function warning(message)
   {
      CLogger.init();
      CLogger.out.warning(message);
   }
   static function error(message)
   {
      CLogger.init();
      CLogger.out.error(message);
   }
   static function fatal(message)
   {
      CLogger.init();
      CLogger.out.fatal(message);
   }
   static function decorateClass(classTarget)
   {
      if(classTarget == null || classTarget.prototype == null)
      {
         return false;
      }
      classTarget.prototype.trace = CLogger.trace;
      classTarget.prototype.debug = CLogger.debug;
      classTarget.prototype.info = CLogger.info;
      classTarget.prototype.warning = CLogger.warning;
      classTarget.prototype.error = CLogger.error;
      classTarget.prototype.fatal = CLogger.fatal;
      return true;
   }
}
