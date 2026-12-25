class org.as2lib.core.ObjectStringifier extends org.as2lib.core.BasicClass implements org.as2lib.util.Stringifier
{
   function ObjectStringifier()
   {
      super();
   }
   function execute(target)
   {
      return "[type " + org.as2lib.env.reflect.ClassInfo.forObject(target).getFullName() + "]";
   }
}
