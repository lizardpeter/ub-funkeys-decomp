class org.as2lib.env.reflect.string.PropertyInfoStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function PropertyInfoStringifier()
   {
      super();
   }
   function execute(target)
   {
      var _loc2_ = org.as2lib.env.reflect.PropertyInfo(target);
      var _loc1_ = "";
      if(_loc2_.isStatic())
      {
         _loc1_ += "static ";
      }
      _loc1_ += _loc2_.getDeclaringType().getFullName();
      _loc1_ += "." + _loc2_.getName();
      return _loc1_;
   }
}
