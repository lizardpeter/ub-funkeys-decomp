class org.as2lib.env.out.OutInfoStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function OutInfoStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc2_ = target;
      return "** " + this.getLevelName(_loc2_.getLevel()) + " ** \n" + _loc2_.getMessage();
   }
   function getLevelName(level)
   {
      return org.as2lib.env.reflect.ClassInfo.forInstance(level).getName();
   }
}
