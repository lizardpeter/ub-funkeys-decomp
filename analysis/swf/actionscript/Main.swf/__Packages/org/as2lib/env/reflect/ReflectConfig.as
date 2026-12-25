class org.as2lib.env.reflect.ReflectConfig extends org.as2lib.core.BasicClass
{
   static var cache;
   static var childAlgorithm;
   static var classAlgorithm;
   static var methodAlgorithm;
   static var methodInfoStringifier;
   static var packageAlgorithm;
   static var propertyAlgorithm;
   static var propertyInfoStringifier;
   static var rootPackage;
   function ReflectConfig(Void)
   {
      super();
   }
   static function setClassAlgorithm(algorithm)
   {
      classAlgorithm = algorithm;
   }
   static function getClassAlgorithm(Void)
   {
      if(!classAlgorithm)
      {
         classAlgorithm = new org.as2lib.env.reflect.algorithm.ClassAlgorithm();
      }
      return classAlgorithm;
   }
   static function setPackageAlgorithm(algorithm)
   {
      packageAlgorithm = algorithm;
   }
   static function getPackageAlgorithm(Void)
   {
      if(!packageAlgorithm)
      {
         packageAlgorithm = new org.as2lib.env.reflect.algorithm.PackageAlgorithm();
      }
      return packageAlgorithm;
   }
   static function setMethodAlgorithm(algorithm)
   {
      methodAlgorithm = algorithm;
   }
   static function getMethodAlgorithm(Void)
   {
      if(!methodAlgorithm)
      {
         methodAlgorithm = new org.as2lib.env.reflect.algorithm.MethodAlgorithm();
      }
      return methodAlgorithm;
   }
   static function setPropertyAlgorithm(algorithm)
   {
      propertyAlgorithm = algorithm;
   }
   static function getPropertyAlgorithm(Void)
   {
      if(!propertyAlgorithm)
      {
         propertyAlgorithm = new org.as2lib.env.reflect.algorithm.PropertyAlgorithm();
      }
      return propertyAlgorithm;
   }
   static function setChildAlgorithm(algorithm)
   {
      childAlgorithm = algorithm;
   }
   static function getChildAlgorithm(Void)
   {
      if(!childAlgorithm)
      {
         childAlgorithm = new org.as2lib.env.reflect.algorithm.ChildAlgorithm();
      }
      return childAlgorithm;
   }
   static function getCache(Void)
   {
      if(!cache)
      {
         cache = new org.as2lib.env.reflect.SimpleCache(getRootPackage());
      }
      return cache;
   }
   static function setCache(newCache)
   {
      cache = newCache;
   }
   static function getRootPackage(Void)
   {
      if(!rootPackage)
      {
         rootPackage = new org.as2lib.env.reflect.PackageInfo("root",_global,null);
      }
      return rootPackage;
   }
   static function setRootPackage(newRootPackage)
   {
      rootPackage = newRootPackage;
   }
   static function setMethodInfoStringifier(stringifier)
   {
      methodInfoStringifier = stringifier;
   }
   static function getMethodInfoStringifier(Void)
   {
      if(!methodInfoStringifier)
      {
         methodInfoStringifier = new org.as2lib.env.reflect.string.MethodInfoStringifier();
      }
      return methodInfoStringifier;
   }
   static function setPropertyInfoStringifier(stringifier)
   {
      propertyInfoStringifier = stringifier;
   }
   static function getPropertyInfoStringifier(Void)
   {
      if(!propertyInfoStringifier)
      {
         propertyInfoStringifier = new org.as2lib.env.reflect.string.PropertyInfoStringifier();
      }
      return propertyInfoStringifier;
   }
}
