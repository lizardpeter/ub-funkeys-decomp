class org.as2lib.env.out.level.WarningLevel extends org.as2lib.env.out.level.ErrorLevel
{
   function WarningLevel()
   {
      super();
   }
   function warning(m, b, s)
   {
      var _loc1_ = new org.as2lib.env.out.OutInfo(m,org.as2lib.env.out.Out.WARNING);
      b.dispatch(_loc1_);
      s.dispatch(_loc1_);
   }
}
