class org.as2lib.env.out.level.FatalLevel extends org.as2lib.env.out.level.NoneLevel
{
   function FatalLevel()
   {
      super();
   }
   function fatal(m, b, s)
   {
      var _loc1_ = new org.as2lib.env.out.OutInfo(m,org.as2lib.env.out.Out.FATAL);
      b.dispatch(_loc1_);
      s.dispatch(_loc1_);
   }
}
