class org.as2lib.env.reflect.ConstructorInfo extends org.as2lib.env.reflect.MethodInfo
{
   function ConstructorInfo(constructor, declaringClass)
   {
      super("new",constructor,declaringClass,false);
   }
}
