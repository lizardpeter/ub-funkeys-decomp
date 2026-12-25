class org.as2lib.env.out.level.InfoLevel extends org.as2lib.env.out.level.WarningLevel
{
   function InfoLevel()
   {
      super();
   }
   function info(m, b, s)
   {
      var _loc1_ = new org.as2lib.env.out.OutInfo(m,org.as2lib.env.out.Out.INFO);
      b.dispatch(_loc1_);
      s.dispatch(_loc1_);
   }
}
