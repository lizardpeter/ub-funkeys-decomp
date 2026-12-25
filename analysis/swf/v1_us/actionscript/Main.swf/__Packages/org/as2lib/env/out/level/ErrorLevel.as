class org.as2lib.env.out.level.ErrorLevel extends org.as2lib.env.out.level.FatalLevel
{
   function ErrorLevel()
   {
      super();
   }
   function error(m, b, s)
   {
      var _loc1_ = new org.as2lib.env.out.OutInfo(m,org.as2lib.env.out.Out.ERROR);
      b.dispatch(_loc1_);
      s.dispatch(_loc1_);
   }
}
