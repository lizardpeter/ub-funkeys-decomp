class org.as2lib.env.reflect.PropertyInfo extends org.as2lib.core.BasicClass implements org.as2lib.env.reflect.TypeMemberInfo
{
   var declaringType;
   var getter;
   var name;
   var setter;
   var staticFlag;
   function PropertyInfo(name, setter, getter, declaringType, staticFlag)
   {
      super();
      this.name = name;
      this.declaringType = declaringType;
      this.staticFlag = staticFlag;
      this.setSetter(setter);
      this.setGetter(getter);
   }
   function setSetter(concreteSetter)
   {
      if(concreteSetter)
      {
         this.setter = new org.as2lib.env.reflect.MethodInfo("__set__" + this.getName(),concreteSetter,this.getDeclaringType(),this.isStatic());
      }
   }
   function setGetter(concreteGetter)
   {
      if(concreteGetter)
      {
         this.getter = new org.as2lib.env.reflect.MethodInfo("__get__" + this.getName(),concreteGetter,this.getDeclaringType(),this.isStatic());
      }
   }
   function getName(Void)
   {
      return this.name;
   }
   function getSetter(Void)
   {
      return this.setter;
   }
   function getGetter(Void)
   {
      return this.getter;
   }
   function getDeclaringType(Void)
   {
      return this.declaringType;
   }
   function isWritable(Void)
   {
      return this.setter != null;
   }
   function isReadable(Void)
   {
      return this.getter != null;
   }
   function isStatic(Void)
   {
      return this.staticFlag;
   }
   function toString(Void)
   {
      return org.as2lib.env.reflect.ReflectConfig.getPropertyInfoStringifier().execute(this);
   }
}
