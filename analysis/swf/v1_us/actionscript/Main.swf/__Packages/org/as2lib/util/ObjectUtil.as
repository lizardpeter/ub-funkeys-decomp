class org.as2lib.util.ObjectUtil extends org.as2lib.core.BasicClass
{
   static var ACCESS_ALL_ALLOWED = 0;
   static var ACCESS_IS_HIDDEN = 1;
   static var ACCESS_PROTECT_DELETE = 2;
   static var ACCESS_PROTECT_OVERWRITE = 4;
   static var ACCESS_NOTHING_ALLOWED = 7;
   static var TYPE_STRING = "string";
   static var TYPE_NUMBER = "number";
   static var TYPE_OBJECT = "object";
   static var TYPE_BOOLEAN = "boolean";
   static var TYPE_MOVIECLIP = "movieclip";
   static var TYPE_FUNCTION = "function";
   static var TYPE_UNDEFINED = "undefined";
   static var TYPE_NULL = "null";
   function ObjectUtil(Void)
   {
      super();
   }
   static function stringify(object)
   {
      return org.as2lib.Config.getObjectStringifier().execute(object);
   }
   static function getChildName(inObject, object)
   {
      for(var _loc3_ in inObject)
      {
         try
         {
            if(inObject[_loc3_] == object)
            {
               return _loc3_;
            }
         }
         catch(e)
         {
         }
      }
      return null;
   }
   static function setAccessPermission(target, objects, access)
   {
      _global.ASSetPropFlags(target,objects,access,true);
   }
   static function getAccessPermission(target, object)
   {
      var _loc1_ = 0;
      if(!isEnumerable(target,object))
      {
         _loc1_ |= ACCESS_IS_HIDDEN;
      }
      if(!isOverwritable(target,object))
      {
         _loc1_ |= ACCESS_PROTECT_OVERWRITE;
      }
      if(!isDeletable(target,object))
      {
         _loc1_ |= ACCESS_PROTECT_DELETE;
      }
      return _loc1_;
   }
   static function isEnumerable(target, object)
   {
      for(var _loc3_ in target)
      {
         if(_loc3_ == object)
         {
            return true;
         }
      }
      return false;
   }
   static function isOverwritable(target, object)
   {
      var _loc4_ = target[object];
      var _loc3_ = _loc4_ != 0 ? 0 : 1;
      target[object] = _loc3_;
      if(target[object] == _loc3_)
      {
         target[object] = _loc4_;
         return true;
      }
      return false;
   }
   static function isDeletable(target, object)
   {
      var _loc4_ = target[object];
      if(_loc4_ === undefined)
      {
         return false;
      }
      var _loc5_ = target.isEnumerable(object);
      delete target[object];
      if(target[object] === undefined)
      {
         target[object] = _loc4_;
         _global.ASSetPropFlags(target,object,!_loc5_,1);
         return true;
      }
      return false;
   }
   static function typesMatch(anObject, aType)
   {
      if(aType === Object)
      {
         return true;
      }
      var _loc2_;
      if(isPrimitiveType(anObject))
      {
         _loc2_ = typeof anObject;
         if((aType === String || org.as2lib.util.ClassUtil.isSubClassOf(aType,String)) && _loc2_ == TYPE_STRING)
         {
            return true;
         }
         if((aType === Boolean || org.as2lib.util.ClassUtil.isSubClassOf(aType,Boolean)) && _loc2_ == TYPE_BOOLEAN)
         {
            return true;
         }
         if((aType === Number || org.as2lib.util.ClassUtil.isSubClassOf(aType,Number)) && _loc2_ == TYPE_NUMBER)
         {
            return true;
         }
         return false;
      }
      return isInstanceOf(anObject,aType);
   }
   static function compareTypeOf(firstObject, secondObject)
   {
      return typeof firstObject == typeof secondObject;
   }
   static function isPrimitiveType(anObject)
   {
      var _loc1_ = typeof anObject;
      return _loc1_ == TYPE_STRING || _loc1_ == TYPE_NUMBER || _loc1_ == TYPE_BOOLEAN;
   }
   static function isTypeOf(object, expression)
   {
      return typeof object == expression;
   }
   static function isInstanceOf(anObject, aClass)
   {
      if(aClass === Object)
      {
         return true;
      }
      return anObject instanceof aClass;
   }
   static function isExplicitInstanceOf(object, clazz)
   {
      if(clazz == String)
      {
         return typeof object == TYPE_STRING;
      }
      if(clazz == Number)
      {
         return typeof object == TYPE_NUMBER;
      }
      if(clazz == Boolean)
      {
         return typeof object == TYPE_BOOLEAN;
      }
      return object instanceof clazz && !(object.__proto__ instanceof clazz);
   }
   static function isEmpty(object)
   {
      return object == undefined;
   }
   static function isAvailable(object)
   {
      return object != undefined;
   }
   static function forEach(object, call)
   {
      var _loc1_;
      for(_loc1_ in object)
      {
         call.execute([object[_loc1_],_loc1_]);
      }
   }
}
