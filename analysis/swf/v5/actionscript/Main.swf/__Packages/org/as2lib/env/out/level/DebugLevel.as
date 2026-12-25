class org.as2lib.env.out.level.DebugLevel extends org.as2lib.env.out.level.InfoLevel
{
   function DebugLevel()
   {
      super();
   }
   function debug(m, b, s)
   {
      var _loc1_ = new org.as2lib.env.out.OutInfo(m,org.as2lib.env.out.Out.DEBUG);
      b.dispatch(_loc1_);
      s.dispatch(_loc1_);
   }
}
