class utils.logger.outhandlers.CFlashoutOutHandler extends org.as2lib.core.BasicClass implements org.as2lib.env.out.OutHandler
{
   function CFlashoutOutHandler(Void)
   {
      super();
   }
   function write(info)
   {
      switch(info.getLevel())
      {
         case org.as2lib.env.out.Out.FATAL:
            com.potapenko.Flashout.error(info.getMessage());
            return;
         case org.as2lib.env.out.Out.ERROR:
            com.potapenko.Flashout.error(info.getMessage());
            return;
         case org.as2lib.env.out.Out.WARNING:
            com.potapenko.Flashout.warning(info.getMessage());
            return;
         case org.as2lib.env.out.Out.INFO:
            com.potapenko.Flashout.info(info.getMessage());
            return;
         case org.as2lib.env.out.Out.DEBUG:
            com.potapenko.Flashout.debug(info.getMessage());
            return;
         case org.as2lib.env.out.Out.ALL:
         case org.as2lib.env.out.Out.NONE:
         default:
            com.potapenko.Flashout.log(info.getMessage());
            return;
      }
   }
}
