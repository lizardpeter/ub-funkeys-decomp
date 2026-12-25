class org.as2lib.core.BasicClass implements org.as2lib.core.BasicInterface
{
   function BasicClass()
   {
   }
   function getClass(Void)
   {
      return org.as2lib.env.reflect.ClassInfo.forInstance(this);
   }
   function toString(Void)
   {
      return org.as2lib.util.ObjectUtil.stringify(this);
   }
}
