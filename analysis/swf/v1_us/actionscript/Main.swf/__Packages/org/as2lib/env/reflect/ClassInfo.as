class org.as2lib.env.reflect.ClassInfo extends org.as2lib.core.BasicClass implements org.as2lib.env.reflect.TypeInfo
{
   var classAlgorithm;
   var classConstructor;
   var clazz;
   var fullName;
   var methodAlgorithm;
   var methods;
   var name;
   var parent;
   var properties;
   var propertyAlgorithm;
   var superClass;
   function ClassInfo(name, clazz, parent)
   {
      super();
      this.name = name;
      this.clazz = clazz;
      this.parent = parent;
   }
   static function forName(className)
   {
      if(!className)
      {
         return null;
      }
      var c = eval("_global." + className);
      if(c)
      {
         if(typeof c == "function")
         {
            return forClass(c);
         }
      }
      return null;
   }
   static function forObject(object)
   {
      if(object == null)
      {
         return null;
      }
      var _loc1_ = org.as2lib.env.reflect.ReflectConfig.getCache().getClass(object);
      if(!_loc1_)
      {
         _loc1_ = org.as2lib.env.reflect.ReflectConfig.getClassAlgorithm().execute(object);
      }
      return _loc1_;
   }
   static function forInstance(instance)
   {
      if(instance == null)
      {
         return null;
      }
      return forObject(instance);
   }
   static function forClass(clazz)
   {
      if(!clazz)
      {
         return null;
      }
      return forObject(clazz);
   }
   function setClassAlgorithm(classAlgorithm)
   {
      this.classAlgorithm = classAlgorithm;
   }
   function getClassAlgorithm(Void)
   {
      if(!this.classAlgorithm)
      {
         this.classAlgorithm = org.as2lib.env.reflect.ReflectConfig.getClassAlgorithm();
      }
      return this.classAlgorithm;
   }
   function setMethodAlgorithm(methodAlgorithm)
   {
      this.methodAlgorithm = methodAlgorithm;
   }
   function getMethodAlgorithm(Void)
   {
      if(!this.methodAlgorithm)
      {
         this.methodAlgorithm = org.as2lib.env.reflect.ReflectConfig.getMethodAlgorithm();
      }
      return this.methodAlgorithm;
   }
   function setPropertyAlgorithm(propertyAlgorithm)
   {
      this.propertyAlgorithm = propertyAlgorithm;
   }
   function getPropertyAlgorithm(Void)
   {
      if(!this.propertyAlgorithm)
      {
         this.propertyAlgorithm = org.as2lib.env.reflect.ReflectConfig.getPropertyAlgorithm();
      }
      return this.propertyAlgorithm;
   }
   function getName(Void)
   {
      return this.name;
   }
   function getFullName(Void)
   {
      if(this.fullName === undefined)
      {
         if(this.getParent().isRoot() || !this.getParent())
         {
            return this.fullName = this.getName();
         }
         this.fullName = this.getParent().getFullName() + "." + this.getName();
      }
      return this.fullName;
   }
   function getType(Void)
   {
      return this.clazz;
   }
   function getConstructor(Void)
   {
      if(this.classConstructor === undefined)
      {
         if(this.getType())
         {
            this.classConstructor = new org.as2lib.env.reflect.ConstructorInfo(this.getType(),this);
         }
         else
         {
            this.classConstructor = null;
         }
      }
      return this.classConstructor;
   }
   function getSuperType(Void)
   {
      if(this.superClass === undefined)
      {
         if(this.clazz.prototype.__proto__)
         {
            this.superClass = org.as2lib.env.reflect.ClassInfo(this.getClassAlgorithm().execute(this.clazz.prototype));
         }
         else
         {
            this.superClass = null;
         }
      }
      return this.superClass;
   }
   function newInstance(args)
   {
      if(!this.clazz)
      {
         return null;
      }
      var _loc2_ = new Object();
      _loc2_.__proto__ = this.clazz.prototype;
      this.clazz.apply(_loc2_,args);
      return _loc2_;
   }
   function getParent(Void)
   {
      return this.parent;
   }
   function getMethods(Void)
   {
      if(!this.getType())
      {
         return null;
      }
      if(this.methods === undefined)
      {
         this.methods = this.getMethodAlgorithm().execute(this);
         if(this.getSuperType() != null)
         {
            this.methods = this.methods.concat(this.getSuperType().getMethods());
         }
      }
      return this.methods;
   }
   function getMethod(method)
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getMethodByName);
      _loc3_.addHandler([Function],this.getMethodByMethod);
      return _loc3_.forward(arguments);
   }
   function getMethodByName(methodName)
   {
      if(methodName == null)
      {
         return null;
      }
      if(!this.getMethods())
      {
         return null;
      }
      var _loc4_ = this.getMethods().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.getMethods()[_loc2_];
         if(_loc3_.getName() == methodName)
         {
            return _loc3_;
         }
         _loc2_ -= -1;
      }
      return null;
   }
   function getMethodByMethod(concreteMethod)
   {
      if(!concreteMethod)
      {
         return null;
      }
      if(!this.getMethods())
      {
         return null;
      }
      var _loc4_ = this.getMethods().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.getMethods()[_loc2_];
         if(_loc3_.getMethod() == concreteMethod)
         {
            return _loc3_;
         }
         _loc2_ -= -1;
      }
      return null;
   }
   function getProperties(Void)
   {
      if(!this.getType())
      {
         return null;
      }
      if(!this.properties)
      {
         this.properties = this.getPropertyAlgorithm().execute(this);
         if(this.getSuperType() != null)
         {
            this.properties = this.properties.concat(org.as2lib.env.reflect.ClassInfo(this.getSuperType()).getProperties());
         }
      }
      return this.properties;
   }
   function getProperty(property)
   {
      var _loc3_ = new org.as2lib.env.overload.Overload(this);
      _loc3_.addHandler([String],this.getPropertyByName);
      _loc3_.addHandler([Function],this.getPropertyByProperty);
      return _loc3_.forward(arguments);
   }
   function getPropertyByName(propertyName)
   {
      if(propertyName == null)
      {
         return null;
      }
      if(!this.getProperties())
      {
         return null;
      }
      var _loc4_ = this.getProperties().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc4_)
      {
         _loc3_ = this.getProperties()[_loc2_];
         if(_loc3_.getName() == propertyName)
         {
            return _loc3_;
         }
         _loc2_ -= -1;
      }
      return null;
   }
   function getPropertyByProperty(concreteProperty)
   {
      if(concreteProperty == null)
      {
         return null;
      }
      if(!this.getProperties())
      {
         return null;
      }
      var _loc5_ = this.getProperties().length;
      var _loc2_ = 0;
      var _loc3_;
      while(_loc2_ < _loc5_)
      {
         _loc3_ = this.getProperties()[_loc2_];
         if(_loc3_.getGetter() == concreteProperty || _loc3_.getSetter() == concreteProperty)
         {
            return _loc3_;
         }
         _loc2_ -= -1;
      }
      return null;
   }
}
