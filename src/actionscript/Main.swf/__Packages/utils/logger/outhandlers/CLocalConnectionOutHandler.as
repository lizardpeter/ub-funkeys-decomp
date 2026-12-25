class utils.logger.outhandlers.CLocalConnectionOutHandler extends org.as2lib.core.BasicClass implements org.as2lib.env.out.OutHandler
{
   function CLocalConnectionOutHandler(Void)
   {
      super();
      this.lcLogger = new LocalConnection();
   }
   function write(info)
   {
      this.lcLogger.send("_FlashLogger", "writeLog", info.toString());
   }
}
