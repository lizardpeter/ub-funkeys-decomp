class org.as2lib.util.ClassUtil extends org.as2lib.core.BasicClass
{
   function ClassUtil()
   {
      super();
   }
   static function isSubClassOf(subClass, superClass)
   {
      var _loc1_ = subClass.prototype;
      while(_loc1_ !== undefined)
      {
         _loc1_ = _loc1_.__proto__;
         if(_loc1_ === superClass.prototype)
         {
            return true;
         }
      }
      return false;
   }
   static function isImplementationOf(clazz, interfaceObject)
   {
      var _loc3_ = clazz.prototype;
      if(isSubClassOf(clazz,interfaceObject))
      {
         return false;
      }
      return createCleanInstance(clazz) instanceof interfaceObject;
   }
   static function createCleanInstance(clazz)
   {
      var _loc1_ = new Object();
      _loc1_.__proto__ = clazz.prototype;
      return _loc1_;
   }
}
