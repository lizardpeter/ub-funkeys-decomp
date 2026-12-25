class org.as2lib.env.reflect.MethodInfo extends org.as2lib.core.BasicClass implements org.as2lib.env.reflect.TypeMemberInfo
{
   var declaringType;
   var method;
   var name;
   var staticFlag;
   function MethodInfo(name, method, declaringType, staticFlag)
   {
      super();
      this.name = name;
      this.method = method;
      this.declaringType = declaringType;
      this.staticFlag = staticFlag;
   }
   function getName(Void)
   {
      return this.name;
   }
   function getMethod(Void)
   {
      return this.method;
   }
   function getDeclaringType(Void)
   {
      return this.declaringType;
   }
   function applyTo(scope, args)
   {
      return this.method.apply(scope,args);
   }
   function isStatic(Void)
   {
      return this.staticFlag;
   }
   function toString(Void)
   {
      return org.as2lib.env.reflect.ReflectConfig.getMethodInfoStringifier().execute(this);
   }
}
