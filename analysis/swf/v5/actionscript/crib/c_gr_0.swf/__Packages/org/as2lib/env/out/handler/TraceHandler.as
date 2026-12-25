class org.as2lib.env.out.handler.TraceHandler extends org.as2lib.core.BasicClass implements org.as2lib.env.out.OutHandler
{
   function TraceHandler()
   {
      super();
   }
   function write(info)
   {
      trace(info);
   }
}
